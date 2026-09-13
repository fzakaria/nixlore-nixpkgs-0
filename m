From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Sun, 13 Sep 2026 14:23:54 +0000
Message-ID: <562003.c5653854364@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-5653854364
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562003 --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland --additional-package nixosTests.cosmic`
Commit: `880ae08cd92fc6454a808abd7e71c30432b0c7e6`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 52 packages failed to build:

- cosmic-app-library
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
- cosmic-store
- cosmic-term
- cosmic-viewer
- cosmic-wallpapers
- cosmic-workspaces-epoch
- examine
- forecast
- libcosmicAppHook
- miro
- cosmic-icons
- cosmic-ext-tweaks
- cosmic-design-demo
- cosmic-files
- cosmic-ext-applet-mare-player
- cosmic-applets
- cosmic-ext-applet-sysinfo
- quick-webapps
- cosmic-ext-calculator
- oboete
- open-scq30
- cosmic-ext-applet-privacy-indicator
- cosmic-ext-applet-weather
- tasks
- cosmic-ext-applet-caffeine
- android-mic
- cosmic-edit
- cosmic-ext-applett-workspace-icons
- cosmic-ext-applet-external-monitor-brightness
- xdg-desktop-portal-cosmic
- cosmic-bg
- cosmic-ext-applet-minimon
- cosmic-greeter
- cosmic-comp
- nixosTests.cosmic-autologin
- nixosTests.cosmic-noxwayland
- nixosTests.cosmic
- nixosTests.cosmic-autologin-noxwayland

  ✅ 1 package built:

- cosmic-sound-theme

Edit: Whoops was a problem with my remote builder.

Actually rebuild locally and tested ~5 packages manually as well as the nixos test manually.
