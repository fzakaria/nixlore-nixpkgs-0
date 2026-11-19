From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-cpp: 3.1.0 -> 3.1.1
Date: Thu, 19 Nov 2026 18:10:29 +0000
Message-ID: <590517.c7017780677@nixpkgs.nixlore.dev>
In-Reply-To: <590517@nixpkgs.nixlore.dev>
References: <590517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590517#issuecomment-7017780677
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590517`
Commit: `8719ff9df63cde6e154f36d9965e70366358fa4a`

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- dbus-cpp
- lomiri-qt6.biometryd
- lomiri-qt6.mediascanner2
- lomiri.biometryd
- lomiri.lomiri
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-music-app
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.mediascanner2
- lomiri.qtmir
- lomiri.trust-store
- net-cpp
- process-cpp

(results from custom passthru.tests runner below)

  49 passthru.tests entries built (22 unique):

- dbus-cpp.passthru.tests.pkg-config (check-pkg-config-dbus-cpp)
- lomiri-qt6.biometryd.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-biometryd-0.4.1)
- lomiri-qt6.mediascanner2.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-mediascanner2-0.201)
- lomiri.biometryd.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-biometryd-0.4.1)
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

- lomiri.lomiri-filemanager-app.passthru.tests.vm (vm-test-run-lomiri-filemanager-app-standalone)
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

- integration (vm-test-run-lomiri-desktop-appinteractions)
- pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.5.0)
- standalone (vm-test-run-lomiri-system-settings-standalone)

- lomiri.lomiri-system-settings-unwrapped.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-lomiri-system-settings-unwrapped-1.5.0)
- lomiri.mediascanner2.passthru.tests

- music-app (vm-test-run-lomiri-music-app-standalone)
- pkg-config (check-meta-pkg-config-modules-for-mediascanner2-0.201)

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

- lomiri.trust-store.passthru.tests.pkg-config (check-meta-pkg-config-modules-for-trust-store-2.0.2)
- net-cpp.passthru.tests.pkg-config (check-pkg-config-net-cpp)
- process-cpp.passthru.tests.pkg-config (check-pkg-config-process-cpp)
