From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] flatpak: 1.16.2 -> 1.16.3
Date: Tue, 10 Mar 2026 03:08:03 +0000
Message-ID: <498210.c4028302260@nixpkgs.nixlore.dev>
In-Reply-To: <498210@nixpkgs.nixlore.dev>
References: <498210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498210#issuecomment-4028302260
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498210 --additional-package flatpak.passthru.tests`
Commit: `4b993a36f3e4c264a7cf6917899eaefa0001a5da`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- flatpak.passthru.tests.cross-aarch64
- flatpak.passthru.tests.cross-aarch64.debug
- flatpak.passthru.tests.cross-aarch64.dev
- flatpak.passthru.tests.cross-aarch64.doc
- flatpak.passthru.tests.cross-aarch64.man

  :white_check_mark: 56 packages built:

- autenticacao-gov-pt-bin
- bazaar
- cosmic-store
- eloquent
- field-monitor
- flatpak
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- flatpak.debug
- flatpak.dev
- flatpak.devdoc
- flatpak.doc
- flatpak.man
- flatpak.passthru.tests.pkg-config
- flatpak.passthru.tests.validate-icon
- flatpak.passthru.tests.version
- fractal
- gnome-builder
- gnome-builder.devdoc
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- streamcontroller
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse
- wemeet
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests

---
### `aarch64-linux`

  :white_check_mark: 56 packages built:

- autenticacao-gov-pt-bin
- bazaar
- cosmic-store
- eloquent
- field-monitor
- flatpak (flatpak.passthru.tests.cross-aarch64)
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- flatpak.debug (flatpak.passthru.tests.cross-aarch64.debug)
- flatpak.dev (flatpak.passthru.tests.cross-aarch64.dev)
- flatpak.devdoc (flatpak.passthru.tests.cross-aarch64.devdoc)
- flatpak.doc (flatpak.passthru.tests.cross-aarch64.doc)
- flatpak.man (flatpak.passthru.tests.cross-aarch64.man)
- flatpak.passthru.tests.pkg-config
- flatpak.passthru.tests.validate-icon
- flatpak.passthru.tests.version
- fractal
- gnome-builder
- gnome-builder.devdoc
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- streamcontroller
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse
- wemeet
- xdg-desktop-portal
- xdg-desktop-portal-gnome
- xdg-desktop-portal-gtk
- xdg-desktop-portal-luminous
- xdg-desktop-portal-phosh
- xdg-desktop-portal-shana
- xdg-desktop-portal-termfilechooser
- xdg-desktop-portal-xapp
- xdg-desktop-portal.installedTests
