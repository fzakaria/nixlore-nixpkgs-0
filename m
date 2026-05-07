From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] packagekit: 1.3.3 -> 1.3.5
Date: Thu, 07 May 2026 09:47:19 +0000
Message-ID: <512895.r4242868516@nixpkgs.nixlore.dev>
In-Reply-To: <512895@nixpkgs.nixlore.dev>
References: <512895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512895#pullrequestreview-4242868516
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512895`
Commit: `191cff12403c72d9f252ff6638d01611ae064d13`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- kdePackages.itinerary
- kdePackages.itinerary.debug
- kdePackages.itinerary.dev
- kdePackages.itinerary.devtools

  :x: 1 package failed to build:

- kdePackages.sierra-breeze-enhanced (qt6Packages.sierra-breeze-enhanced)

  :white_check_mark: 116 packages built:

- easyeffects
- easyeffects.debug
- gnome-packagekit
- gnome-software
- gnomeExtensions.easyeffects-preset-selector
- haruna
- kde-rounded-corners
- kdePackages.breeze
- kdePackages.breeze-gtk
- kdePackages.breeze-gtk.debug
- kdePackages.breeze-gtk.dev
- kdePackages.breeze-gtk.devtools
- kdePackages.breeze.debug
- kdePackages.breeze.dev
- kdePackages.breeze.qt5
- kdePackages.dolphin
- kdePackages.dolphin-plugins
- kdePackages.dolphin-plugins.debug
- kdePackages.dolphin-plugins.dev
- kdePackages.dolphin-plugins.devtools
- kdePackages.dolphin.debug
- kdePackages.dolphin.dev
- kdePackages.dolphin.devtools
- kdePackages.dynamic-workspaces
- kdePackages.frameworkintegration
- kdePackages.frameworkintegration.debug
- kdePackages.frameworkintegration.dev
- kdePackages.frameworkintegration.devtools
- kdePackages.karousel
- kdePackages.kdenetwork-filesharing
- kdePackages.kdenetwork-filesharing.debug
- kdePackages.kdenetwork-filesharing.dev
- kdePackages.kdenetwork-filesharing.devtools
- kdePackages.kdeplasma-addons
- kdePackages.kdeplasma-addons.debug
- kdePackages.kdeplasma-addons.dev
- kdePackages.kdeplasma-addons.devtools
- kdePackages.kinfocenter
- kdePackages.kinfocenter.debug
- kdePackages.kinfocenter.dev
- kdePackages.kinfocenter.devtools
- kdePackages.koi
- kdePackages.krohnkite
- kdePackages.kwin
- kdePackages.kwin-x11
- kdePackages.kwin-x11.debug
- kdePackages.kwin-x11.dev
- kdePackages.kwin-x11.devtools
- kdePackages.kwin.debug
- kdePackages.kwin.dev
- kdePackages.kwin.devtools
- kdePackages.kzones
- kdePackages.oxygen
- kdePackages.oxygen.debug
- kdePackages.oxygen.dev
- kdePackages.oxygen.qt5
- kdePackages.packagekit-qt (qt6Packages.packagekit-qt)
- kdePackages.plasma-browser-integration
- kdePackages.plasma-browser-integration.debug
- kdePackages.plasma-browser-integration.dev
- kdePackages.plasma-browser-integration.devtools
- kdePackages.plasma-desktop
- kdePackages.plasma-desktop.debug
- kdePackages.plasma-desktop.dev
- kdePackages.plasma-desktop.devtools
- kdePackages.plasma-integration
- kdePackages.plasma-integration.debug
- kdePackages.plasma-integration.dev
- kdePackages.plasma-integration.qt5
- kdePackages.plasma-mobile
- kdePackages.plasma-mobile.debug
- kdePackages.plasma-mobile.dev
- kdePackages.plasma-mobile.devtools
- kdePackages.plasma-pa
- kdePackages.plasma-pa.debug
- kdePackages.plasma-pa.dev
- kdePackages.plasma-pa.devtools
- kdePackages.plasma-welcome
- kdePackages.plasma-welcome.debug
- kdePackages.plasma-welcome.dev
- kdePackages.plasma-welcome.devtools
- kdePackages.plasma-workspace
- kdePackages.plasma-workspace.debug
- kdePackages.plasma-workspace.dev
- kdePackages.plasma-workspace.devtools
- kdePackages.powerdevil
- kdePackages.powerdevil.debug
- kdePackages.powerdevil.dev
- kdePackages.powerdevil.devtools
- kdePackages.xdg-desktop-portal-kde
- kdePackages.xdg-desktop-portal-kde.debug
- kdePackages.xdg-desktop-portal-kde.dev
- kdePackages.xdg-desktop-portal-kde.devtools
- nordic
- nordic.sddm
- packagekit
- packagekit.dev
- packagekit.devdoc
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

---

Error logs: `x86_64-linux`

kdePackages.sierra-breeze-enhanced
<pre>  Target &quot;kcm_sierrabreezeenhanceddecoration&quot; links to:

    Qt6::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
