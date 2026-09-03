From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.pyqt5
Date: Thu, 03 Sep 2026 09:09:29 +0000
Message-ID: <559458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559458
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build -A python314Packages.pyqt5`/`nix build --file . python314Packages.pyqt5`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344246064

### Relevant log output

```console
Project ERROR: Unknown module(s) in QT: webkitwidgets
Checking to see if the QtWebSockets bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake QtWebSockets.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest_QtWebSockets/.qmake.stash
Project ERROR: Unknown module(s) in QT: websockets
Checking to see if the QtWinExtras bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake QtWinExtras.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest_QtWinExtras/.qmake.stash
Project ERROR: Unknown module(s) in QT: winextras
Checking to see if the QtX11Extras bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake QtX11Extras.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest_QtX11Extras/.qmake.stash
Project ERROR: Unknown module(s) in QT: x11extras
Checking to see if the QtXml bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake QtXml.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest_QtXml/.qmake.stash
make
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -c -pipe -stdlib=libc++ -O2  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -Wall -Wextra -fPIC -DQT_NO_DEBUG -DQT_XML_LIB -DQT_CORE_LIB -I. -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtXml -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/mkspecs/macx-clang -o cfgtest_QtXml.o cfgtest_QtXml.cpp
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -stdlib=libc++ -headerpad_max_install_names  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -o QtXml.app/Contents/MacOS/QtXml cfgtest_QtXml.o   /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Xml.dylib /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Core.dylib   
Checking to see if the QtXmlPatterns bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake QtXmlPatterns.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest_QtXmlPatterns/.qmake.stash
Project ERROR: Unknown module(s) in QT: xmlpatterns
Checking to see if the _QOpenGLFunctions_2_0 bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake _QOpenGLFunctions_2_0.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest__QOpenGLFunctions_2_0/.qmake.stash
make
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -c -pipe -stdlib=libc++ -O2  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -Wall -Wextra -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtGui -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/mkspecs/macx-clang -o cfgtest__QOpenGLFunctions_2_0.o cfgtest__QOpenGLFunctions_2_0.cpp
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -stdlib=libc++ -headerpad_max_install_names  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -o _QOpenGLFunctions_2_0.app/Contents/MacOS/_QOpenGLFunctions_2_0 cfgtest__QOpenGLFunctions_2_0.o   /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Gui.dylib /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Core.dylib -framework OpenGL -framework AGL   
Checking to see if the _QOpenGLFunctions_2_1 bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake _QOpenGLFunctions_2_1.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest__QOpenGLFunctions_2_1/.qmake.stash
make
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -c -pipe -stdlib=libc++ -O2  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -Wall -Wextra -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtGui -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/mkspecs/macx-clang -o cfgtest__QOpenGLFunctions_2_1.o cfgtest__QOpenGLFunctions_2_1.cpp
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -stdlib=libc++ -headerpad_max_install_names  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -o _QOpenGLFunctions_2_1.app/Contents/MacOS/_QOpenGLFunctions_2_1 cfgtest__QOpenGLFunctions_2_1.o   /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Gui.dylib /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Core.dylib -framework OpenGL -framework AGL   
Checking to see if the _QOpenGLFunctions_4_1_Core bindings can be built...
/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/bin/qmake _QOpenGLFunctions_4_1_Core.pro
Info: creating stash file /nix/var/nix/builds/nix-47021-1796847917/tmpl_g9y_37/cfgtest__QOpenGLFunctions_4_1_Core/.qmake.stash
make
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -c -pipe -stdlib=libc++ -O2  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -Wall -Wextra -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtGui -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/OpenGL.framework/Headers -I/nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk/System/Library/Frameworks/AGL.framework/Headers -I/nix/store/a65dwqcjjwk3nmckg9f734pkd3b8ivl1-qtbase-5.15.19-dev/mkspecs/macx-clang -o cfgtest__QOpenGLFunctions_4_1_Core.o cfgtest__QOpenGLFunctions_4_1_Core.cpp
/nix/store/zb4dn54dd83q4vch99hy18kg0n8p9nwb-clang-wrapper-21.1.8/bin/clang++ -stdlib=libc++ -headerpad_max_install_names  -arch arm64 -isysroot /nix/store/52kwxj456mb1ygjn9nkgm93a17si3ks4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=14.0 -o _QOpenGLFunctions_4_1_Core.app/Contents/MacOS/_QOpenGLFunctions_4_1_Core cfgtest__QOpenGLFunctions_4_1_Core.o   /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Gui.dylib /nix/store/42lq0p6y78cgk62kp5vi73m3k7jhwdas-qtbase-5.15.19/lib/libQt5Core.dylib -framework OpenGL -framework AGL   
Checking to see if the dbus-python support should be built...
pkg-config --cflags-only-I --libs dbus-1 dbus-python
These bindings will be built: QtCore, QtNetwork, QtGui, QtWidgets, QtQml, QtDBus, QtOpenGL, QtPrintSupport, QtQuick, QtQuickWidgets, QtSql, QtSvg, QtTest, QtWebChannel, QtXml, Qt, _QOpenGLFunctions_2_0, _QOpenGLFunctions_2_1, _QOpenGLFunctions_4_1_Core, pylupdate, pyrcc.
Generating the QtCore bindings...
_in_process.py: ABI v12 is being targeted but the PyQt5.QtCore module doesn't support it

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

`jj bisect run --range 26.05..master -- bash -c 'nix-build -A python314Packages.pyqt5'` points at https://github.com/NixOS/nixpkgs/pull/558075 as the cause

### System metadata

```
fetching path input 'path:/nix/store/3ym565qsx3x29f0crw1ic2lhaxz59m08-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/3ym565qsx3x29f0crw1ic2lhaxz59m08-source`
```

### Notify maintainers

N/A(?)

https://github.com/NixOS/nixpkgs/blob/a3116115851d68b8952a2a4221cc25a84e56b532/pkgs/development/python-modules/pyqt/5.x.nix#L196-L201

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559458
