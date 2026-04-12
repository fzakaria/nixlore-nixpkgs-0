From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] flatpak: 1.16.2 -> 1.16.6
Date: Sun, 12 Apr 2026 08:43:11 +0000
Message-ID: <507860.c4231136934@nixpkgs.nixlore.dev>
In-Reply-To: <507860@nixpkgs.nixlore.dev>
References: <507860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507860#issuecomment-4231136934
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507860`
Commit: [`c21ac045c15c09fc4ceb94984e96f446195830f8`](https://github.com/NixOS/nixpkgs/commit/c21ac045c15c09fc4ceb94984e96f446195830f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c21ac045c15c09fc4ceb94984e96f446195830f8..pull/507860/head))
Merge: [`f80c127f99802c718c556097e6cfb1ae8ab53e37`](https://github.com/NixOS/nixpkgs/commit/f80c127f99802c718c556097e6cfb1ae8ab53e37)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/24302149051

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- eloquent
- field-monitor
- fractal
- streamcontroller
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

  :white_check_mark: 39 packages built:

- autenticacao-gov-pt-bin
- bazaar
- cosmic-store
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
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse

---

Error logs: `x86_64-linux`

xdg-desktop-portal
<pre>[26-27/27] 🌓 xdg-desktop-portal:integration / integration/settings                        35s
[26-27/27] 🌔 xdg-desktop-portal:integration / integration/usb                             30s
[26-27/27] 🌕 xdg-desktop-portal:integration / integration/settings                        37s
[26-27/27] 🌖 xdg-desktop-portal:integration / integration/usb                             32s
26/27 xdg-desktop-portal:integration / integration/usb                      OK             32.97s
[27/27] 🌗 xdg-desktop-portal:integration / integration/settings                           39s
[27/27] 🌘 xdg-desktop-portal:integration / integration/settings                           39s
[27/27] 🌑 xdg-desktop-portal:integration / integration/settings                           40s
27/27 xdg-desktop-portal:integration / integration/settings                 OK             41.61s

Summary of Failures:

10/27 xdg-desktop-portal:integration / integration/dynamiclauncher  FAIL            5.34s   exit status 1
19/27 xdg-desktop-portal:integration / integration/notification     FAIL           33.88s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- eloquent
- field-monitor
- fractal
- streamcontroller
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

  :white_check_mark: 39 packages built:

- autenticacao-gov-pt-bin
- bazaar
- cosmic-store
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
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse

---

Error logs: `aarch64-linux`

xdg-desktop-portal
<pre>[26-27/27] 🌔 xdg-desktop-portal:integration / integration/settings                        22s
[26-27/27] 🌕 xdg-desktop-portal:integration / integration/usb                             16s
[26-27/27] 🌖 xdg-desktop-portal:integration / integration/settings                        24s
26/27 xdg-desktop-portal:integration / integration/settings                 OK             25.60s
[27/27] 🌗 xdg-desktop-portal:integration / integration/usb                                17s
[27/27] 🌘 xdg-desktop-portal:integration / integration/usb                                18s
[27/27] 🌑 xdg-desktop-portal:integration / integration/usb                                19s
[27/27] 🌒 xdg-desktop-portal:integration / integration/usb                                20s
27/27 xdg-desktop-portal:integration / integration/usb                      OK             20.47s

Summary of Failures:

10/27 xdg-desktop-portal:integration / integration/dynamiclauncher  FAIL            3.89s   exit status 1
19/27 xdg-desktop-portal:integration / integration/notification     FAIL           22.05s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
