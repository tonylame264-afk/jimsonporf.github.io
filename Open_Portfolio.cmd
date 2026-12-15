@echo off
cd /d "%~dp0"
echo Open http://127.0.0.1:4173/ in Chrome.
where py >nul 2>nul
if errorlevel 1 (
  python -m http.server 4173 --bind 127.0.0.1 --directory site
) else (
  py -3 -m http.server 4173 --bind 127.0.0.1 --directory site
)
pause
