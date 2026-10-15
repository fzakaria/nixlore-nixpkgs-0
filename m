From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri-qt6.lomiri-ui-toolkit: 1.3.5908 -> 1.3.5909
Date: Thu, 15 Oct 2026 15:26:02 +0000
Message-ID: <573200.r5535617073@nixpkgs.nixlore.dev>
In-Reply-To: <573200@nixpkgs.nixlore.dev>
References: <573200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573200#pullrequestreview-5535617073
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573200`
Commit: `8beccfd8459963679be6df93d06fcfcac3c4f869`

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

(results from custom passthru.tests runner below)

  84 passthru.tests entries built (38 unique):

- ayatana-indicator-bluetooth.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-datetime.passthru.tests.startup (vm-test-run-ayatana-indicators)
- ayatana-indicator-display.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-power.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-session.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- startup (vm-test-run-ayatana-indicators)

- ayatana-indicator-sound.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- startup (vm-test-run-ayatana-indicators)

- libayatana-common.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-libayatana-common-0.9.13)
- lomiri-qt6.lomiri-content-hub.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-content-hub-2.2.3)
- lomiri-qt6.lomiri-ui-toolkit.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-ui-toolkit-1.3.5909)
- lomiri-qt6.lomiri-url-dispatcher.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-url-dispatcher-0.1.5)
- lomiri-qt6.morph-browser.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- standalone (vm-test-run-morph-browser-qt6-standalone)

- lomiri.lomiri.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)

- lomiri.lomiri-calculator-app.passthru.tests.vm (vm-test-run-lomiri-calculator-app-standalone)
- lomiri.lomiri-calendar-app.passthru.tests.vm (vm-test-run-lomiri-calendar-app-standalone)
- lomiri.lomiri-camera-app.passthru.tests

- basic (vm-test-run-lomiri-camera-app-basic)
- v4l2-photo (vm-test-run-lomiri-camera-app-v4l2-photo)
- v4l2-qr (vm-test-run-lomiri-camera-app-v4l2-qr)

- lomiri.lomiri-clock-app.passthru.tests.vm (vm-test-run-lomiri-clock-app-standalone)
- lomiri.lomiri-content-hub.passthru.tests

- pkg-config (check-meta-pkg-config-modules-for-lomiri-content-hub-2.2.3)
- vm (vm-test-run-lomiri-desktop-appinteractions)

- lomiri.lomiri-docviewer-app.passthru.tests.vm (vm-test-run-lomiri-docviewer-app-standalone)
- lomiri.lomiri-filemanager-app.passthru.tests.vm (vm-test-run-lomiri-filemanager-app-standalone)
- lomiri.lomiri-gallery-app.passthru.tests

- basic (vm-test-run-lomiri-gallery-app-standalone-basic)
- format-bmp (vm-test-run-lomiri-gallery-app-standalone-format-BMP)
- format-gif (vm-test-run-lomiri-gallery-app-standalone-format-GIF)
- format-jpg (vm-test-run-lomiri-gallery-app-standalone-format-JPG)
- format-mp4 (vm-test-run-lomiri-gallery-app-standalone-format-MP4)
- format-png (vm-test-run-lomiri-gallery-app-standalone-format-PNG)

- lomiri.lomiri-indicator-datetime.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- startup (vm-test-run-ayatana-indicators)

- lomiri.lomiri-indicator-network.passthru.tests

- lomiri (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-indicator-network-1.2.0)
- startup (vm-test-run-ayatana-indicators)

- lomiri.lomiri-mediaplayer-app.passthru.tests.vm (vm-test-run-lomiri-mediaplayer-app-standalone)
- lomiri.lomiri-music-app.passthru.tests.vm (vm-test-run-lomiri-music-app-standalone)
- lomiri.lomiri-session.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)

- lomiri.lomiri-system-settings.passthru.tests

- pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.4.0)
- standalone (vm-test-run-lomiri-system-settings-standalone)

- lomiri.lomiri-system-settings-unwrapped.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.4.0)
- lomiri.lomiri-telephony-service.passthru.tests.vm (vm-test-run-ayatana-indicators)
- lomiri.lomiri-terminal-app.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-basics (vm-test-run-lomiri-desktop-basics)

- lomiri.lomiri-ui-toolkit.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-ui-toolkit-1.3.5909)
- lomiri.lomiri-url-dispatcher.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-url-dispatcher-0.1.5)
- lomiri.qtmir.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-ayatana-indicator-bluetooth (vm-test-run-lomiri-desktop-ayatana-indicator-bluetooth)
- desktop-ayatana-indicator-datetime (vm-test-run-lomiri-desktop-ayatana-indicator-datetime)
- desktop-ayatana-indicator-display (vm-test-run-lomiri-desktop-ayatana-indicator-display)
- desktop-ayatana-indicator-network (vm-test-run-lomiri-desktop-ayatana-indicator-network)
- desktop-ayatana-indicator-power (vm-test-run-lomiri-desktop-ayatana-indicator-power)
- desktop-ayatana-indicator-session (vm-test-run-lomiri-desktop-ayatana-indicator-session)
- desktop-ayatana-indicator-sound (vm-test-run-lomiri-desktop-ayatana-indicator-sound)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
- greeter (vm-test-run-lomiri-greeter)
- keymap (vm-test-run-lomiri-keymap)
- pkg-config (check-meta-pkg-config-modules-for-qtmir-debian-upstream-0.8.0-unstable-2026-03-11)

- lomiri.teleports.passthru.tests.vm (vm-test-run-teleports-standalone)

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
