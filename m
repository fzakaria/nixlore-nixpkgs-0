From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] packagekit: 1.3.5 -> 1.4.0
Date: Sun, 20 Sep 2026 12:52:00 +0000
Message-ID: <565189.r5260605683@nixpkgs.nixlore.dev>
In-Reply-To: <565189@nixpkgs.nixlore.dev>
References: <565189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565189#pullrequestreview-5260605683
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

1.4.0 comes with a few BC: the removal of the DNF backend feels acceptable given the presence of the DNF5 backend. The removal of the broken backend should not really be an issue.

Given the security fixes, the PR seems reasonable to be merged as is.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565189 --tests`
Commit: `c44d864a431fab1b8b89b2341ffb48d4e9b68e32`

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- kdePackages.itinerary

  ✅ 2 tests built:

- packagekit.tests.nixos-test
- gnomeExtensions.easyeffects-preset-selector.tests.gnome-extensions

  ✅ 58 packages built:

- gnome-packagekit
- easyeffects
- gnomeExtensions.easyeffects-preset-selector
- gnome-software
- haruna
- kara
- kde-rounded-corners
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dynamic-workspaces
- kdePackages.frameworkintegration
- kdePackages.karousel
- kdePackages.kdenetwork-filesharing
- kdePackages.kdeplasma-addons
- kdePackages.kinfocenter
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kzones
- kdePackages.oxygen
- kdePackages.packagekit-qt (qt6Packages.packagekit-qt)
- kdePackages.plasma-browser-integration
- kdePackages.plasma-desktop
- kdePackages.plasma-integration
- kdePackages.plasma-login-manager
- kdePackages.plasma-mobile
- kdePackages.plasma-pa
- kdePackages.plasma-setup
- kdePackages.plasma-welcome
- kdePackages.plasma-workspace
- kdePackages.powerdevil
- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)
- kdePackages.xdg-desktop-portal-kde
- klassy
- kwin-script-geometry-change
- nordic
- packagekit
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-settings-daemon
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-with-indicators
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- simple-scan
- system-config-printer
- utterly-nord-plasma

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
