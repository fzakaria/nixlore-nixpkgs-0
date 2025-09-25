From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix build with gcc15
Date: Thu, 25 Sep 2025 12:57:35 +0000
Message-ID: <445987.c3333820464@nixpkgs.nixlore.dev>
In-Reply-To: <445987@nixpkgs.nixlore.dev>
References: <445987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445987#issuecomment-3333820464
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445987`
Commit: [`6aae2245d2d657f8cf024c461c0ba56acfd0efcd`](https://github.com/NixOS/nixpkgs/commit/6aae2245d2d657f8cf024c461c0ba56acfd0efcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6aae2245d2d657f8cf024c461c0ba56acfd0efcd..pull/445987/head))
Merge: [`f5a858b76b683397f7ed21dad6c5d26bb41de17e`](https://github.com/NixOS/nixpkgs/commit/f5a858b76b683397f7ed21dad6c5d26bb41de17e)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/18003700609

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :white_check_mark: 76 packages built:

- android-translation-layer
- art-standalone
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- bionic-translation
- mesa_i686 (driversi686Linux.mesa)
- mesa_i686.cross_tools (driversi686Linux.mesa.cross_tools)
- mesa_i686.debug (driversi686Linux.mesa.debug)
- mesa_i686.opencl (driversi686Linux.mesa.opencl)
- mesa_i686.spirv2dxil (driversi686Linux.mesa.spirv2dxil)
- grayjay
- isle-portable
- isle-portable.lib
- libayatana-common
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- lomiri.teleports
- magic-vlsi
- mesa
- mesa.cross_tools
- mesa.debug
- mesa.opencl
- mesa.spirv2dxil
- mir
- mir.dev
- miracle-wm
- miriway
- openscad-unstable
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 12 packages failed to build:

- ayatana-indicator-session
- lomiri.lomiri
- lomiri.lomiri-calendar-app
- lomiri.lomiri-indicator-network
- lomiri.lomiri-indicator-network.dev
- lomiri.lomiri-indicator-network.doc
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-system-settings-unwrapped.dev
- lomiri.teleports

  :white_check_mark: 56 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-sound
- bionic-translation
- isle-portable
- isle-portable.lib
- libayatana-common
- lomiri.lomiri-calculator-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-content-hub.dev
- lomiri.lomiri-content-hub.doc
- lomiri.lomiri-content-hub.examples
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-ui-toolkit.dev
- lomiri.lomiri-ui-toolkit.doc
- lomiri.lomiri-url-dispatcher
- lomiri.lomiri-url-dispatcher.dev
- lomiri.lomiri-url-dispatcher.lib
- lomiri.qtmir
- lomiri.qtmir.dev
- magic-vlsi
- mesa
- mesa.cross_tools
- mesa.debug
- mesa.opencl
- mesa.spirv2dxil
- mir
- mir.dev
- miracle-wm
- miriway
- openscad-unstable
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist

---

Error logs: `aarch64-linux`

ayatana-indicator-session
<pre>** (process:1532): WARNING **: 10:54:23.208: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.login1: The connection is closed

** (process:1532): WARNING **: 10:54:23.208: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.Accounts: The connection is closed

** (process:1532): WARNING **: 10:54:23.208: /build/source/src/backend-dbus/utils.c:50 on_proxy_ready_impl: Error calling StartServiceByName for org.freedesktop.DisplayManager: The connection is closed

** (process:1532): ERROR **: 10:54:28.179: /build/source/tests/gtest-dbus-fixture.h:104: timed out waiting for signal &#x27;&#x27;
cleaning up pid 1545

    Start 4: test-users
4/4 Test #4: test-users .......................   Passed    0.41 sec

75% tests passed, 1 tests failed out of 4

Total Test time (real) =  31.31 sec

The following tests FAILED:
	  3 - test-guest (SIGTRAP)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

lomiri.lomiri-indicator-network
<pre>
 2 FAILED TESTS

    Start 2: unit-tests
2/2 Test #2: unit-tests .......................   Passed    5.30 sec

50% tests passed, 1 tests failed out of 2

Total Test time (real) =  82.76 sec

The following tests FAILED:
	  1 - integration-tests (Failed)
Errors while running CTest
make[3]: *** [CMakeFiles/check.dir/build.make:70: CMakeFiles/check] Error 8
make[3]: Leaving directory &#x27;/build/source/build&#x27;
make[2]: *** [CMakeFiles/Makefile2:697: CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory &#x27;/build/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:704: CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory &#x27;/build/source/build&#x27;
make: *** [Makefile:179: check] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
