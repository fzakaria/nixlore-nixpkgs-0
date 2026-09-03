From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tinygo
Date: Thu, 03 Sep 2026 10:49:59 +0000
Message-ID: <559488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559488
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Simply try to build the package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/344266678

### Relevant log output

```console
[...]
[ 34%] Building CXX object CMakeFiles/binaryen.dir/src/passes/EncloseWorld.cpp.o
_in_process.py: ABI v12 is being targeted but the PyQt5.QtCore module doesn't support it

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel
error: Cannot build '/nix/store/y4nqz5dkdsl42swkpchv08i2d2i962c5-python3.14-pyqt5-5.15.10.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/694ykyphcjr3pzsv9m46qlmd7ryr05d3-python3.14-pyqt5-5.15.10-dist
         /nix/store/dbjc88pyd7aavykrf2pka47dn6m00kcm-python3.14-pyqt5-5.15.10
         /nix/store/gsx5nx3pxysqrbdl50r08w1n7zi6yic0-python3.14-pyqt5-5.15.10-dev
       Last 25 log lines:
       > /nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/bin/qmake _QOpenGLFunctions_2_0.pro
       > Info: creating stash file /build/tmpbkijgrey/cfgtest__QOpenGLFunctions_2_0/.qmake.stash
       > make
       > g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtGui -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/knyasnbdxksxz6ilfygnrwa08m9n35m7-libglvnd-1.7.0-dev/include -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/mkspecs/linux-g++ -o cfgtest__QOpenGLFunctions_2_0.o cfgtest__QOpenGLFunctions_2_0.cpp
       > g++ -Wl,-O1 -Wl,-rpath,/nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib -o _QOpenGLFunctions_2_0 cfgtest__QOpenGLFunctions_2_0.o   -L/nix/store/rarvfpm927fcbd6b9p0crg09w9r3ywb3-libglvnd-1.7.0/lib /nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib/libQt5Gui.so /nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib/libQt5Core.so -lGL -pthread
       > Checking to see if the _QOpenGLFunctions_2_1 bindings can be built...
       > /nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/bin/qmake _QOpenGLFunctions_2_1.pro
       > Info: creating stash file /build/tmpbkijgrey/cfgtest__QOpenGLFunctions_2_1/.qmake.stash
       > make
       > g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtGui -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/knyasnbdxksxz6ilfygnrwa08m9n35m7-libglvnd-1.7.0-dev/include -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/mkspecs/linux-g++ -o cfgtest__QOpenGLFunctions_2_1.o cfgtest__QOpenGLFunctions_2_1.cpp
       > g++ -Wl,-O1 -Wl,-rpath,/nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib -o _QOpenGLFunctions_2_1 cfgtest__QOpenGLFunctions_2_1.o   -L/nix/store/rarvfpm927fcbd6b9p0crg09w9r3ywb3-libglvnd-1.7.0/lib /nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib/libQt5Gui.so /nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib/libQt5Core.so -lGL -pthread
       > Checking to see if the _QOpenGLFunctions_4_1_Core bindings can be built...
       > /nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/bin/qmake _QOpenGLFunctions_4_1_Core.pro
       > Info: creating stash file /build/tmpbkijgrey/cfgtest__QOpenGLFunctions_4_1_Core/.qmake.stash
       > make
       > g++ -c -pipe -O2 -Wall -Wextra -D_REENTRANT -fPIC -DQT_NO_DEBUG -DQT_GUI_LIB -DQT_CORE_LIB -I. -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtGui -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/include/QtCore -I. -I/nix/store/knyasnbdxksxz6ilfygnrwa08m9n35m7-libglvnd-1.7.0-dev/include -I/nix/store/j56y1r9p8v8iin082d27fda0m54qqzj3-qtbase-5.15.19-dev/mkspecs/linux-g++ -o cfgtest__QOpenGLFunctions_4_1_Core.o cfgtest__QOpenGLFunctions_4_1_Core.cpp
       > g++ -Wl,-O1 -Wl,-rpath,/nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib -o _QOpenGLFunctions_4_1_Core cfgtest__QOpenGLFunctions_4_1_Core.o   -L/nix/store/rarvfpm927fcbd6b9p0crg09w9r3ywb3-libglvnd-1.7.0/lib /nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib/libQt5Gui.so /nix/store/kx8392586mzsyzg1lfp5gcji4bidbscj-qtbase-5.15.19/lib/libQt5Core.so -lGL -pthread
       > Checking to see if the dbus-python support should be built...
       > pkg-config --cflags-only-I --libs dbus-1 dbus-python
       > These bindings will be built: QtCore, QtNetwork, QtGui, QtWidgets, QtQml, QtDBus, QtOpenGL, QtPrintSupport, QtQuick, QtQuickWidgets, QtSql, QtSvg, QtTest, QtWebChannel, QtXml, Qt, _QOpenGLFunctions_2_0, _QOpenGLFunctions_2_1, _QOpenGLFunctions_4_1_Core, pylupdate, pyrcc.
       > Generating the QtCore bindings...
       > _in_process.py: ABI v12 is being targeted but the PyQt5.QtCore module doesn't support it
       >
       > TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix-store -l /nix/store/y4nqz5dkdsl42swkpchv08i2d2i962c5-python3.14-pyqt5-5.15.10.drv
error: Cannot build '/nix/store/vd4rwy94dqxrnjl7pnwyn0xhsb3cqnmm-python3-3.14.7-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/sb3ccmqkaxwzz2mdfigpcmcqm6c71ng7-python3-3.14.7-env
error: Cannot build '/nix/store/qpcfgv8kswk5hbphyvd4sr4invvin81h-asymptote-3.09.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/41x0ah72a8605vcfs3bnmwwdcjcjv46r-asymptote-3.09-man
         /nix/store/dlzydr8jhxmw3jqwjzrk2v9cwpfri1df-asymptote-3.09-info
         /nix/store/mgipkqrm1agl7jmcyq80az7vzchz6n8x-asymptote-3.09-doc
         /nix/store/x8vqy5bz0gs4xdg4jy73hvipl268zs3p-asymptote-3.09
         /nix/store/z99bn3b2v1xpih06nmj89a5w2mq7nwva-asymptote-3.09-tex
error: Cannot build '/nix/store/rnhzdk36nsaxfk2sw8h7aa1kislipdrj-asymptote-3.09.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qdwzp64kk7hflx9nzma8k8z8apc91qm5-asymptote-3.09
error: Cannot build '/nix/store/q8sf1i8vhy7m62c0slsd7hws6pir1b4d-texlive-2025-r78234-final-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7ysh7nmpy0y5b9p61h3j5dlqfxjj069r-texlive-2025-r78234-final-env-info
         /nix/store/sjvj8chv0p6f262z3bkg823s0v3nbdfk-texlive-2025-r78234-final-env
         /nix/store/vrkchg988y3lqxzpna4blyk4k7xwqyvp-texlive-2025-r78234-final-env-man
error: Cannot build '/nix/store/rp9lfssr4m5dk5yaw62xd3r3bqsi2g79-avrdude-8.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h4gyzbz7sf0sklbfpa1qjl343djyfcf5-avrdude-8.2
error: Cannot build '/nix/store/38b6ym0v08gbyhqg5hbmdbhi94sziwg6-tinygo-0.41.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/776rp1gaab1xjmah4sx6yngkkhzjdbp8-tinygo-0.41.1
```

### Additional context

_No response_

### System metadata

This is using master.

### Notify maintainers

cc @muscaln @NixOS/golang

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559488
