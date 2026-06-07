From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {lomiri,lomiri-qt6}.lomiri-ui-toolkit: 1.3.5905 -> 1.3.5906
Date: Sun, 07 Jun 2026 16:27:58 +0000
Message-ID: <527706.c4643254049@nixpkgs.nixlore.dev>
In-Reply-To: <527706@nixpkgs.nixlore.dev>
References: <527706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527706#issuecomment-4643254049
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still can't enter a review shell due to https://github.com/Mic92/nixpkgs-review/issues/181, so here goes:

---

  Normal nixpkgs-review run
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527706`
Commit: `0cc2cc60b9f2ed73548930fd73dcc036bb2703ba`

---
### `x86_64-linux`

  :white_check_mark: 36 packages built:

- ayatana-indicator-bluetooth
- ayatana-indicator-datetime
- ayatana-indicator-display
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- libayatana-common
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-music-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports

---

  nixpkgs-review running all .passthru.tests
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527706 --package ayatana-indicator-display.passthru.tests --package lomiri.lomiri-indicator-datetime.passthru.tests --package lomiri-qt6.lomiri-url-dispatcher.passthru.tests --package lomiri.lomiri-terminal-app.passthru.tests --package ayatana-indicator-sound.passthru.tests --package lomiri.lomiri-music-app.passthru.tests --package lomiri.lomiri-content-hub.passthru.tests --package lomiri.lomiri-filemanager-app.passthru.tests --package lomiri.lomiri.passthru.tests --package lomiri.qtmir.passthru.tests --package lomiri.lomiri-url-dispatcher.passthru.tests --package ayatana-indicator-session.passthru.tests --package lomiri.lomiri-system-settings.passthru.tests --package lomiri.lomiri-clock-app.passthru.tests --package lomiri.lomiri-indicator-network.passthru.tests --package lomiri.lomiri-gallery-app.passthru.tests --package ayatana-indicator-bluetooth.passthru.tests --package lomiri.lomiri-mediaplayer-app.passthru.tests --package lomiri-qt6.lomiri-ui-toolkit.passthru.tests --package lomiri.teleports.passthru.tests --package lomiri.lomiri-calendar-app.passthru.tests --package libayatana-common.passthru.tests --package ayatana-indicator-power.passthru.tests --package lomiri.lomiri-ui-toolkit.passthru.tests --package lomiri.lomiri-camera-app.passthru.tests --package ayatana-indicator-datetime.passthru.tests --package lomiri.lomiri-calculator-app.passthru.tests --package lomiri.lomiri-telephony-service.passthru.tests --package lomiri-qt6.lomiri-content-hub.passthru.tests --package lomiri-qt6.morph-browser.passthru.tests --package lomiri.lomiri-docviewer-app.passthru.tests`
Commit: `0cc2cc60b9f2ed73548930fd73dcc036bb2703ba`

---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

- ayatana-indicator-bluetooth.passthru.tests.lomiri
- ayatana-indicator-display.passthru.tests.lomiri
- ayatana-indicator-power.passthru.tests.lomiri
- ayatana-indicator-power.passthru.tests.startup
- ayatana-indicator-session.passthru.tests.lomiri
- ayatana-indicator-sound.passthru.tests.lomiri
- libayatana-common.passthru.tests.pkg-config
- lomiri-qt6.lomiri-content-hub.passthru.tests.pkg-config
- lomiri-qt6.lomiri-ui-toolkit.passthru.tests.pkg-config
- lomiri-qt6.lomiri-url-dispatcher.passthru.tests.pkg-config
- lomiri-qt6.morph-browser.passthru.tests.standalone
- lomiri.lomiri-calculator-app.passthru.tests.vm
- lomiri.lomiri-calendar-app.passthru.tests.vm
- lomiri.lomiri-camera-app.passthru.tests.basic
- lomiri.lomiri-camera-app.passthru.tests.v4l2-photo
- lomiri.lomiri-camera-app.passthru.tests.v4l2-qr
- lomiri.lomiri-clock-app.passthru.tests.vm
- lomiri.lomiri-content-hub.passthru.tests.pkg-config
- lomiri.lomiri-content-hub.passthru.tests.vm
- lomiri.lomiri-docviewer-app.passthru.tests.vm
- lomiri.lomiri-filemanager-app.passthru.tests.vm
- lomiri.lomiri-gallery-app.passthru.tests.basic
- lomiri.lomiri-gallery-app.passthru.tests.format-bmp
- lomiri.lomiri-gallery-app.passthru.tests.format-gif
- lomiri.lomiri-gallery-app.passthru.tests.format-jpg
- lomiri.lomiri-gallery-app.passthru.tests.format-mp4
- lomiri.lomiri-gallery-app.passthru.tests.format-png
- lomiri.lomiri-indicator-datetime.passthru.tests.lomiri
- lomiri.lomiri-indicator-network.passthru.tests.lomiri
- lomiri.lomiri-indicator-network.passthru.tests.pkg-config
- lomiri.lomiri-mediaplayer-app.passthru.tests.vm
- lomiri.lomiri-music-app.passthru.tests.vm
- lomiri.lomiri-system-settings.passthru.tests.standalone
- lomiri.lomiri-ui-toolkit.passthru.tests.pkg-config
- lomiri.lomiri-url-dispatcher.passthru.tests.pkg-config
- lomiri.qtmir.passthru.tests.desktop-basics
- lomiri.qtmir.passthru.tests.greeter
- lomiri.qtmir.passthru.tests.keymap
- lomiri.qtmir.passthru.tests.pkg-config
- lomiri.teleports.passthru.tests.vm
