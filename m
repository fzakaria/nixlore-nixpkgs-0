From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: patch trigger paths
Date: Sun, 26 Oct 2025 05:50:05 +0000
Message-ID: <453115.c3448039146@nixpkgs.nixlore.dev>
In-Reply-To: <453115@nixpkgs.nixlore.dev>
References: <453115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453115#issuecomment-3448039146
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453115`

Logs: https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/18611058372

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- eloquent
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

  :white_check_mark: 38 packages built:

- autenticacao-gov-pt-bin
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
<pre>[26-27/27] 🌔 xdg-desktop-portal:integration / integration/settings                        35s
[26-27/27] 🌕 xdg-desktop-portal:integration / integration/usb                             25s
[26-27/27] 🌖 xdg-desktop-portal:integration / integration/settings                        37s
26/27 xdg-desktop-portal:integration / integration/settings                 OK             37.88s
[27/27] 🌗 xdg-desktop-portal:integration / integration/usb                                26s
[27/27] 🌘 xdg-desktop-portal:integration / integration/usb                                27s
[27/27] 🌑 xdg-desktop-portal:integration / integration/usb                                28s
[27/27] 🌒 xdg-desktop-portal:integration / integration/usb                                29s
27/27 xdg-desktop-portal:integration / integration/usb                      OK             29.91s

Summary of Failures:

10/27 xdg-desktop-portal:integration / integration/dynamiclauncher  FAIL            5.71s   exit status 1
19/27 xdg-desktop-portal:integration / integration/notification     FAIL           31.94s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- eloquent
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

  :white_check_mark: 38 packages built:

- autenticacao-gov-pt-bin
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
<pre>26/27 xdg-desktop-portal:integration / integration/settings                 OK             22.90s
[27/27] 🌘 xdg-desktop-portal:integration / integration/usb                                14s
[27/27] 🌑 xdg-desktop-portal:integration / integration/usb                                14s
[27/27] 🌒 xdg-desktop-portal:integration / integration/usb                                15s
[27/27] 🌓 xdg-desktop-portal:integration / integration/usb                                16s
[27/27] 🌔 xdg-desktop-portal:integration / integration/usb                                17s
[27/27] 🌕 xdg-desktop-portal:integration / integration/usb                                18s
[27/27] 🌖 xdg-desktop-portal:integration / integration/usb                                19s
27/27 xdg-desktop-portal:integration / integration/usb                      OK             20.68s

Summary of Failures:

10/27 xdg-desktop-portal:integration / integration/dynamiclauncher  FAIL            3.52s   exit status 1
19/27 xdg-desktop-portal:integration / integration/notification     FAIL           18.92s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
