From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa.llvmpipeHook: do not set LIBGL_DRIVERS_PATH
Date: Tue, 16 Sep 2025 01:19:25 +0000
Message-ID: <443285.c3294504922@nixpkgs.nixlore.dev>
In-Reply-To: <443285@nixpkgs.nixlore.dev>
References: <443285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443285#issuecomment-3294504922
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443285`
Commit: [`31294dc1d82dafd9a9a29bab780cbf2cbaf53720`](https://github.com/NixOS/nixpkgs/commit/31294dc1d82dafd9a9a29bab780cbf2cbaf53720) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31294dc1d82dafd9a9a29bab780cbf2cbaf53720..pull/443285/head))
Merge: [`748cfd04f1ac454cb74f47ec6eb71307004c57d8`](https://github.com/NixOS/nixpkgs/commit/748cfd04f1ac454cb74f47ec6eb71307004c57d8)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/17749555292

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :x: 4 packages failed to build:

- mir
- mir.dev
- miracle-wm
- miriway

  :white_check_mark: 55 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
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

Error logs: `x86_64-linux`

mir
<pre>      Start 81: mir_unit_tests_atomic-kms
78/84 Test #81: mir_unit_tests_atomic-kms ........................................................................................................   Passed    2.64 sec
      Start 82: mir_unit_tests_eglstream-kms
79/84 Test #82: mir_unit_tests_eglstream-kms .....................................................................................................   Passed    1.19 sec
      Start 83: mir_unit_tests_x11
80/84 Test #83: mir_unit_tests_x11 ...............................................................................................................   Passed    3.10 sec
      Start 84: mir_unit_tests_virtual
81/84 Test #84: mir_unit_tests_virtual ...........................................................................................................   Passed    2.78 sec
82/84 Test #80: mir_unit_tests_gbm-kms ...........................................................................................................   Passed   57.60 sec
83/84 Test #77: mir_unit_tests ...................................................................................................................   Passed  319.85 sec
84/84 Test  #4: wlcs .............................................................................................................................   Passed  474.73 sec

99% tests passed, 1 tests failed out of 84

Total Test time (real) = 474.78 sec

The following tests FAILED:
	 74 - miral-test-internal (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- deltatouch
- lomiri.morph-browser
- lomiri.morph-browser.doc

  :white_check_mark: 59 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
