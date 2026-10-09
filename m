From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lomiri,lomiri-qt6}.lomiri-ui-extras: Fix CUPS test page finding
Date: Fri, 09 Oct 2026 20:09:22 +0000
Message-ID: <567821.c6088432742@nixpkgs.nixlore.dev>
In-Reply-To: <567821@nixpkgs.nixlore.dev>
References: <567821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567821#issuecomment-6088432742
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(with #571096 applied on top to help with OCR)

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567821`
Commit: `1e16674361e169618b0f29e718691b9d804526ba`

---
### `x86_64-linux`

  :fast_forward: 26 packages marked as broken and skipped:

- deadd-notification-center
- haskellPackages.Gifcurry
- haskellPackages.ghcprofview
- haskellPackages.gi-gtk-declarative
- haskellPackages.gi-gtk-declarative-app-simple
- haskellPackages.gi-gtk4-layer-shell
- haskellPackages.gi-gtksheet
- haskellPackages.gi-webkit
- haskellPackages.gi-webkitwebprocessextension
- haskellPackages.helic
- haskellPackages.hsudoku
- haskellPackages.jsaddle-webkitgtk
- haskellPackages.leksah
- haskellPackages.leksah-server
- haskellPackages.ltk
- haskellPackages.movie-monad
- haskellPackages.musicScroll
- haskellPackages.reactive-banana-gi-gtk
- haskellPackages.reflex-gi-gtk
- haskellPackages.screenshot-to-clipboard
- haskellPackages.termonad
- haskellPackages.tianbar
- haskellPackages.vcsgui
- haskellPackages.wild-bind-indicator
- haskellPackages.wild-bind-task-x11
- termonad

  :white_check_mark: 22 packages built:

- haskellPackages.gi-adwaita
- haskellPackages.gi-gdk
- haskellPackages.gi-gdk4
- haskellPackages.gi-gdkx11
- haskellPackages.gi-gdkx114
- haskellPackages.gi-gsk
- haskellPackages.gi-gtk
- haskellPackages.gi-gtk4
- haskellPackages.gi-gtksource
- haskellPackages.gi-gtksource5
- haskellPackages.gi-javascriptcore
- haskellPackages.gi-javascriptcore6
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.morph-browser
- lomiri.lomiri
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-session
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras

---

(results from custom passthru.tests runner below)

  37 passthru.tests entries built (21 unique):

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

- lomiri.lomiri-filemanager-app.passthru.tests.vm (vm-test-run-lomiri-filemanager-app-standalone)
- lomiri.lomiri-gallery-app.passthru.tests

- basic (vm-test-run-lomiri-gallery-app-standalone-basic)
- format-bmp (vm-test-run-lomiri-gallery-app-standalone-format-BMP)
- format-gif (vm-test-run-lomiri-gallery-app-standalone-format-GIF)
- format-jpg (vm-test-run-lomiri-gallery-app-standalone-format-JPG)
- format-mp4 (vm-test-run-lomiri-gallery-app-standalone-format-MP4)
- format-png (vm-test-run-lomiri-gallery-app-standalone-format-PNG)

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
- lomiri.lomiri-terminal-app.passthru.tests

- desktop-appinteractions (vm-test-run-lomiri-desktop-appinteractions)
- desktop-basics (vm-test-run-lomiri-desktop-basics)
