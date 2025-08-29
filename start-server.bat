@echo off
echo Starting web server at http://localhost:8000/
echo Press Ctrl+C to stop the server
powershell -Command "$listener = New-Object System.Net.HttpListener; $listener.Prefixes.Add('http://localhost:8000/'); $listener.Start(); Write-Host 'Server started at http://localhost:8000/'; while ($listener.IsListening) { $context = $listener.GetContext(); $requestUrl = $context.Request.Url.LocalPath; $response = $context.Response; $filePath = Join-Path $PWD $requestUrl.TrimStart('/'); if (Test-Path $filePath -PathType Leaf) { $content = [System.IO.File]::ReadAllBytes($filePath); $response.ContentType = 'text/html'; $response.OutputStream.Write($content, 0, $content.Length); } else { $response.StatusCode = 404; } $response.Close(); }"
pause