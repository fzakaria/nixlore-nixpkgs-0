From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Fri, 11 Sep 2026 18:51:02 +0000
Message-ID: <562003.c5639207956@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-5639207956
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562003 --extra-nixpkgs-config '{ allowBroken = true; allowUnfree = true; }' --tests`
Commit: `3b9acd8c4f520c461a9ae093d1faff7afffdcc6d`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.switchToByAttr
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake

  ⏩ 39 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.zfsroot

  ✅ 4 tests built:

- cosmic-bg.tests.cosmic-autologin-noxwayland (cosmic-comp.tests.cosmic-autologin-noxwayland, cosmic-launcher.tests.cosmic-autologin-noxwayland, cosmic-applets.tests.cosmic-autologin-noxwayland, cosmic-idle.tests.cosmic-autologin-noxwayland, cosmic-notifications.tests.cosmic-autologin-noxwayland, cosmic-greeter.tests.cosmic-autologin-noxwayland, cosmic-osd.tests.cosmic-autologin-noxwayland, cosmic-initial-setup.tests.cosmic-autologin-noxwayland, cosmic-player.tests.cosmic-autologin-noxwayland, cosmic-monitor.tests.cosmic-autologin-noxwayland, cosmic-randr.tests.cosmic-autologin-noxwayland, cosmic-screenshot.tests.cosmic-autologin-noxwayland, cosmic-panel.tests.cosmic-autologin-noxwayland, cosmic-session.tests.cosmic-autologin-noxwayland, cosmic-settings.tests.cosmic-autologin-noxwayland, cosmic-store.tests.cosmic-autologin-noxwayland, cosmic-workspaces-epoch.tests.cosmic-autologin-noxwayland, cosmic-settings-daemon.tests.cosmic-autologin-noxwayland, cosmic-term.tests.cosmic-autologin-noxwayland, cosmic-sound-theme.tests.cosmic-autologin-noxwayland, xdg-desktop-portal-cosmic.tests.cosmic-autologin-noxwayland)
- cosmic-bg.tests.cosmic (cosmic-edit.tests.cosmic, cosmic-comp.tests.cosmic, cosmic-app-library.tests.cosmic, cosmic-launcher.tests.cosmic, cosmic-applets.tests.cosmic, cosmic-monitor.tests.cosmic, cosmic-files.tests.cosmic, cosmic-greeter.tests.cosmic, cosmic-notifications.tests.cosmic, cosmic-panel.tests.cosmic, cosmic-idle.tests.cosmic, cosmic-initial-setup.tests.cosmic, cosmic-player.tests.cosmic, cosmic-osd.tests.cosmic, cosmic-session.tests.cosmic, cosmic-settings-daemon.tests.cosmic, cosmic-store.tests.cosmic, cosmic-term.tests.cosmic, cosmic-workspaces-epoch.tests.cosmic, cosmic-randr.tests.cosmic, cosmic-screenshot.tests.cosmic, cosmic-sound-theme.tests.cosmic, cosmic-settings.tests.cosmic, xdg-desktop-portal-cosmic.tests.cosmic)
- cosmic-bg.tests.cosmic-noxwayland (cosmic-edit.tests.cosmic-noxwayland, cosmic-notifications.tests.cosmic-noxwayland, cosmic-launcher.tests.cosmic-noxwayland, cosmic-initial-setup.tests.cosmic-noxwayland, cosmic-panel.tests.cosmic-noxwayland, cosmic-player.tests.cosmic-noxwayland, cosmic-monitor.tests.cosmic-noxwayland, cosmic-randr.tests.cosmic-noxwayland, cosmic-osd.tests.cosmic-noxwayland, cosmic-screenshot.tests.cosmic-noxwayland, cosmic-session.tests.cosmic-noxwayland, cosmic-sound-theme.tests.cosmic-noxwayland, cosmic-term.tests.cosmic-noxwayland, cosmic-workspaces-epoch.tests.cosmic-noxwayland, cosmic-settings-daemon.tests.cosmic-noxwayland, cosmic-settings.tests.cosmic-noxwayland, cosmic-store.tests.cosmic-noxwayland, xdg-desktop-portal-cosmic.tests.cosmic-noxwayland)
- cosmic-bg.tests.cosmic-autologin (cosmic-osd.tests.cosmic-autologin, cosmic-monitor.tests.cosmic-autologin, cosmic-workspaces-epoch.tests.cosmic-autologin, cosmic-randr.tests.cosmic-autologin, cosmic-player.tests.cosmic-autologin, cosmic-session.tests.cosmic-autologin, cosmic-settings-daemon.tests.cosmic-autologin, cosmic-screenshot.tests.cosmic-autologin, xdg-desktop-portal-cosmic.tests.cosmic-autologin)

  ✅ 49 packages built:

- cosmic-design-demo
- cosmic-edit
- cosmic-applets
- android-mic
- cosmic-app-library
- cosmic-comp
- cosmic-ext-applet-caffeine
- cosmic-ext-applet-external-monitor-brightness
- cosmic-bg
- cosmic-ext-applet-minimon
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-sysinfo
- cosmic-ext-applet-weather
- cosmic-ext-applett-workspace-icons
- cosmic-ext-calculator
- cosmic-ext-tweaks
- cosmic-files
- cosmic-ext-applet-mare-player
- cosmic-greeter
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
- cosmic-reader
- cosmic-screenshot
- cosmic-session
- cosmic-settings
- cosmic-settings-daemon
- cosmic-sound-theme
- cosmic-store
- cosmic-term
- cosmic-wallpapers
- cosmic-workspaces-epoch
- libcosmicAppHook
- miro
- cosmic-viewer
- examine
- forecast
- quick-webapps
- oboete
- open-scq30
- tasks
- xdg-desktop-portal-cosmic
