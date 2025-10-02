From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjodycode: 4.0.1 -> 4.1, jdupes: 1.29.0 -> 1.31.1
Date: Thu, 02 Oct 2025 01:34:48 +0000
Message-ID: <447825.c3358701463@nixpkgs.nixlore.dev>
In-Reply-To: <447825@nixpkgs.nixlore.dev>
References: <447825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447825#issuecomment-3358701463
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447825`
Commit: `c9c144ddc171c37e1b8c3d5756600a439d23d6b2`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- celestegame
- magic-vlsi
- mir
- mir.dev
- miracle-wm
- miriway

  :white_check_mark: 109 packages built:

- android-translation-layer
- arc-icon-theme
- art-standalone
- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- beauty-line-icon-theme
- bionic-translation
- colloid-gtk-theme
- colloid-icon-theme
- dracula-icon-theme
- driversi686Linux.mesa
- driversi686Linux.mesa.cross_tools
- driversi686Linux.mesa.debug
- driversi686Linux.mesa.opencl
- driversi686Linux.mesa.spirv2dxil
- faba-mono-icons
- fcitx5-fluent
- fcitx5-mellow-themes
- fluent-gtk-theme
- fluent-icon-theme
- graphite-gtk-theme
- grayjay
- isle-portable
- isle-portable.lib
- jasper-gtk-theme
- jdupes
- lavanda-gtk-theme
- libayatana-common
- libjodycode
- libjodycode.dev
- libjodycode.man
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
- magnetic-catppuccin-gtk
- matcha-gtk-theme
- mesa
- mesa.cross_tools
- mesa.debug
- mesa.opencl
- mesa.spirv2dxil
- mojave-gtk-theme
- moka-icon-theme
- nixpkgs-manual
- nordic
- nordic.sddm
- nordzy-icon-theme
- openscad-unstable
- paper-icon-theme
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
- qogir-icon-theme
- qogir-theme
- reversal-icon-theme
- sierra-gtk-theme
- tela-circle-icon-theme
- tela-icon-theme
- theme-obsidian2
- vimix-gtk-themes
- vimix-icon-theme
- whitesur-gtk-theme
- whitesur-icon-theme
- zafiro-icons

---

Error logs: `x86_64-linux`

mir
<pre>[----------] Global test environment tear-down
[==========] 737 tests from 53 test suites ran. (54014 ms total)
[ PASSED ] 735 tests.
[ FAILED ] 2 tests, listed below:
[ FAILED ] TestBounceKeys.irregular_press_periods_are_properly_rejected
[ FAILED ] TestBounceKeys/TestDifferentDelays.subsequent_keys_rejected_if_in_within_delay/0, where GetParam() = 35ms

2 FAILED TESTS

83/84 Test #77: mir_unit_tests ...................................................................................................................   Passed  288.96 sec
84/84 Test  #4: wlcs .............................................................................................................................   Passed  447.96 sec

99% tests passed, 1 tests failed out of 84

Total Test time (real) = 448.00 sec

The following tests FAILED:
	 74 - miral-test-internal (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
