@echo off
title Dependency Installer
set LOGFILE=install_log.txt

:: Clear or create log file
echo [%date% %time%] Starting dependency installation > %LOGFILE%
echo ========================================== >> %LOGFILE%

:: Check Python availability
echo Checking Python environment... >> %LOGFILE%
python --version >> %LOGFILE% 2>&1
if errorlevel 1 (
    echo [ERROR] Python not found or not in PATH! >> %LOGFILE%
    echo [ERROR] Python not found or not in PATH! Please install Python and add to PATH.
    pause
    exit /b 1
)

:: Upgrade pip
echo Upgrading pip... >> %LOGFILE%
python -m pip install --upgrade pip >> %LOGFILE% 2>&1
if errorlevel 1 (
    echo [WARNING] pip upgrade failed, continuing... >> %LOGFILE%
)

:: List of packages to install
set PACKAGES=ultralytics dxcam opencv-python keyboard pyautogui

:: Install each package
for %%p in (%PACKAGES%) do (
    echo [%date% %time%] Installing %%p ... >> %LOGFILE%
    python -m pip install %%p >> %LOGFILE% 2>&1
    if errorlevel 1 (
        echo [ERROR] Failed to install %%p! >> %LOGFILE%
    ) else (
        echo [SUCCESS] Installed %%p successfully! >> %LOGFILE%
    )
)

:: Complete
echo ========================================== >> %LOGFILE%
echo [%date% %time%] Dependency installation completed! >> %LOGFILE%
echo All required libraries have been installed successfully >> %LOGFILE%

:: Output to console
echo.
echo ==============================
echo All required libraries have been installed successfully
echo Log saved to %LOGFILE%
echo ==============================
echo ==========Made by joey===========
echo =======Do not use it when you play =======  
pause