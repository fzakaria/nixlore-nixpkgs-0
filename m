From: "krisreek" <krisreek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RPi-Imager: QQmlApplicationEngine failed to load component
Date: Sat, 15 Aug 2026 14:56:47 +0000
Message-ID: <553002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553002
X-GitHub-Login: krisreek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

[QQmlApplicationEngine failed to load component](https://github.com/raspberrypi/rpi-imager/issues/1697)

### Steps to reproduce

Install RPi-Imager on NixOS stable 26.05 with KDE.

### Expected behaviour

The RPi-imager program should launch.

### Screenshots

_No response_

### Relevant log output

```console
[sudo] password for username: 
Platform: Linux 7.1.8 (x86_64)
Running as root via sudo
Original user: username
Original UID: 1000
Original home directory: /home/username
DISPLAY already set to: :0
XAUTHORITY already set to: /run/user/1000/xauth_PmEiJf
Set HOME to: /home/username
Set XDG_CACHE_HOME to: /home/username/.cache
Set XDG_CONFIG_HOME to: /home/username/.config
Set XDG_DATA_HOME to: /home/username/.local/share
Set XDG_RUNTIME_DIR to: /run/user/1000
Set DBUS_SESSION_BUS_ADDRESS to: unix:path=/run/user/1000/bus
Text scale factor: 1
libcurl initialized globally
CacheManager initialized with background thread
Detected total system memory: 7817 MB on "Linux"
Optimal async queue depth: 64 (available: 3131 MB, budget: 469 MB, block size: 1024 KB, baseline: 64 )
FileOperations log callback installed
Starting background cache operations
Starting background drive list polling
No D-Bus session bus available
QQmlApplicationEngine failed to load component
qrc:/qt/qml/RpiImager/main.qml:107:9: Type WizardContainer unavailable
qrc:/qt/qml/RpiImager/wizard/WizardContainer.qml:674:17: Type ScrollBar unavailable
qrc:/qt/qml/org/kde/breeze/ScrollBar.qml:7:1: module "org.kde.kirigami" is not installed
Stopping network monitoring
Stopping background drive list polling
Cleaning up CacheManager
CacheManager destructor: cleaning up background thread
CacheManager destructor: cleanup complete
```

### Additional context

_No response_

### System metadata

sudo rpi-imager

### Notify maintainers

@anthonyroussel , @agustinmista 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

_No response_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/553002
