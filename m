From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpp-utilities: 5.36.0 -> 5.37.0
Date: Thu, 01 Oct 2026 14:43:25 +0000
Message-ID: <568701.c5933799964@nixpkgs.nixlore.dev>
In-Reply-To: <568701@nixpkgs.nixlore.dev>
References: <568701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568701#issuecomment-5933799964
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568701`
Commit: `05998c21f589f67f10c9f0aab524ce6a6014a629`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- syncthingtray

  :white_check_mark: 8 packages built:

- cpp-utilities
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- kdePackages.qtutilities (qt6Packages.qtutilities)
- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- syncthingtray-minimal
- tageditor
- tagparser

---
### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- cpp-utilities
- kdePackages.qtforkawesome (qt6Packages.qtforkawesome)
- kdePackages.qtutilities (qt6Packages.qtutilities)
- libsForQt5.qtforkawesome
- libsForQt5.qtutilities
- syncthingtray
- syncthingtray-minimal
- tageditor
- tagparser

---

syncthingtray
<pre>make[2]: *** Waiting for unfinished jobs....
[ 92%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/traywidget.cpp.o
[ 92%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/traymenu.cpp.o
[ 92%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/dirbuttonsitemdelegate.cpp.o
make[1]: *** [CMakeFiles/Makefile2:3387: plasmoid/lib/CMakeFiles/syncthingplasmoid.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 93%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/devbuttonsitemdelegate.cpp.o
[ 94%] Linking CXX executable syncthingwidgets_misc_tests
[ 94%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/downloaditemdelegate.cpp.o
[ 96%] Built target syncthingwidgets_misc_tests
[ 96%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/dirview.cpp.o
[ 96%] Linking CXX executable syncthingwidgets_wizard_tests
[ 97%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/devview.cpp.o
[ 97%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/downloadview.cpp.o
[ 97%] Built target syncthingwidgets_wizard_tests
[ 97%] Building CXX object tray/CMakeFiles/syncthingtray.dir/gui/helper.cpp.o
[ 97%] Building CXX object tray/CMakeFiles/syncthingtray.dir/syncthingtray_autogen/3YJK5W5UP7/qrc_syncthingtrayicons.cpp.o
[ 98%] Linking CXX executable syncthingtray
[100%] Built target syncthingtray
make: *** [Makefile:146: all] Error 2</pre>
