From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Fri, 11 Sep 2026 18:51:16 +0000
Message-ID: <562003.c5639210594@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-5639210594
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562003 --extra-nixpkgs-config '{ allowBroken = true; allowUnfree = true; }' --tests`
Commit: `3b9acd8c4f520c461a9ae093d1faff7afffdcc6d`

---
### `aarch64-linux`

  ⏩ 7 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub

  ❌ 1 package failed to build:

- android-mic

  ✅ 4 tests built:

- cosmic-bg.tests.cosmic (cosmic-files.tests.cosmic, cosmic-edit.tests.cosmic, cosmic-initial-setup.tests.cosmic, cosmic-comp.tests.cosmic, cosmic-launcher.tests.cosmic, cosmic-idle.tests.cosmic, cosmic-greeter.tests.cosmic, cosmic-app-library.tests.cosmic, cosmic-monitor.tests.cosmic, cosmic-osd.tests.cosmic, cosmic-notifications.tests.cosmic, cosmic-panel.tests.cosmic, cosmic-randr.tests.cosmic, cosmic-screenshot.tests.cosmic, cosmic-session.tests.cosmic, cosmic-settings.tests.cosmic, cosmic-sound-theme.tests.cosmic, cosmic-store.tests.cosmic, cosmic-term.tests.cosmic, cosmic-player.tests.cosmic, cosmic-settings-daemon.tests.cosmic, cosmic-workspaces-epoch.tests.cosmic, xdg-desktop-portal-cosmic.tests.cosmic)
- cosmic-bg.tests.cosmic-autologin (cosmic-idle.tests.cosmic-autologin, cosmic-greeter.tests.cosmic-autologin, cosmic-initial-setup.tests.cosmic-autologin, cosmic-launcher.tests.cosmic-autologin, cosmic-osd.tests.cosmic-autologin, cosmic-notifications.tests.cosmic-autologin, cosmic-panel.tests.cosmic-autologin, cosmic-player.tests.cosmic-autologin, cosmic-randr.tests.cosmic-autologin, cosmic-screenshot.tests.cosmic-autologin, cosmic-session.tests.cosmic-autologin, cosmic-settings-daemon.tests.cosmic-autologin, cosmic-settings.tests.cosmic-autologin, cosmic-sound-theme.tests.cosmic-autologin, cosmic-term.tests.cosmic-autologin, cosmic-workspaces-epoch.tests.cosmic-autologin, cosmic-store.tests.cosmic-autologin, xdg-desktop-portal-cosmic.tests.cosmic-autologin)
- cosmic-bg.tests.cosmic-autologin-noxwayland (cosmic-idle.tests.cosmic-autologin-noxwayland, cosmic-player.tests.cosmic-autologin-noxwayland, cosmic-panel.tests.cosmic-autologin-noxwayland, cosmic-comp.tests.cosmic-autologin-noxwayland, cosmic-files.tests.cosmic-autologin-noxwayland, cosmic-randr.tests.cosmic-autologin-noxwayland, cosmic-applets.tests.cosmic-autologin-noxwayland, cosmic-screenshot.tests.cosmic-autologin-noxwayland, cosmic-monitor.tests.cosmic-autologin-noxwayland, cosmic-session.tests.cosmic-autologin-noxwayland, cosmic-greeter.tests.cosmic-autologin-noxwayland, cosmic-osd.tests.cosmic-autologin-noxwayland, cosmic-settings-daemon.tests.cosmic-autologin-noxwayland, cosmic-app-library.tests.cosmic-autologin-noxwayland, cosmic-settings.tests.cosmic-autologin-noxwayland, cosmic-sound-theme.tests.cosmic-autologin-noxwayland, cosmic-store.tests.cosmic-autologin-noxwayland, cosmic-term.tests.cosmic-autologin-noxwayland, xdg-desktop-portal-cosmic.tests.cosmic-autologin-noxwayland, cosmic-workspaces-epoch.tests.cosmic-autologin-noxwayland)
- cosmic-bg.tests.cosmic-noxwayland (cosmic-osd.tests.cosmic-noxwayland, cosmic-initial-setup.tests.cosmic-noxwayland, cosmic-comp.tests.cosmic-noxwayland, xdg-desktop-portal-cosmic.tests.cosmic-noxwayland, cosmic-session.tests.cosmic-noxwayland, cosmic-settings.tests.cosmic-noxwayland, cosmic-sound-theme.tests.cosmic-noxwayland, cosmic-store.tests.cosmic-noxwayland, cosmic-screenshot.tests.cosmic-noxwayland, cosmic-settings-daemon.tests.cosmic-noxwayland, cosmic-term.tests.cosmic-noxwayland, cosmic-randr.tests.cosmic-noxwayland, cosmic-panel.tests.cosmic-noxwayland, cosmic-player.tests.cosmic-noxwayland)

  ✅ 48 packages built:

- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-ext-applet-mare-player
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-applett-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-comp
- cosmic-design-demo
- cosmic-edit
- cosmic-greeter
- cosmic-applets
- cosmic-app-library
- cosmic-bg
- cosmic-icons
- cosmic-idle
- cosmic-initial-setup
- cosmic-launcher
- cosmic-monitor
- cosmic-notifications
- cosmic-osd
- cosmic-panel
- cosmic-player
- cosmic-randr
- cosmic-screenshot
- cosmic-reader
- cosmic-session
- cosmic-settings
- cosmic-settings-daemon
- cosmic-sound-theme
- cosmic-store
- cosmic-term
- cosmic-viewer
- cosmic-wallpapers
- cosmic-workspaces-epoch
- libcosmicAppHook
- examine
- forecast
- miro
- quick-webapps
- xdg-desktop-portal-cosmic
- oboete
- tasks
- open-scq30
