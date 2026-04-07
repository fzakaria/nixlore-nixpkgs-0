From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.16.3 -> 1.16.4
Date: Tue, 07 Apr 2026 23:41:58 +0000
Message-ID: <507753.c4202845670@nixpkgs.nixlore.dev>
In-Reply-To: <507753@nixpkgs.nixlore.dev>
References: <507753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507753#issuecomment-4202845670
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#507753](https://github.com/NixOS/nixpkgs/pull/507753)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507753`
Commit: [`d8b310de38db43696a48c32d069aa15bbd2bf335`](https://github.com/NixOS/nixpkgs/commit/d8b310de38db43696a48c32d069aa15bbd2bf335) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8b310de38db43696a48c32d069aa15bbd2bf335..pull/507753/head))
Merge: [`e41c9dcd5d86a01c19413e0a68ff44e9c1f2a59d`](https://github.com/NixOS/nixpkgs/commit/e41c9dcd5d86a01c19413e0a68ff44e9c1f2a59d)

Logs: https://github.com/bartoostveen/nixpkgs-review-gha/actions/runs/24108146681

---
### `x86_64-linux`

  :x: 25 packages failed to build:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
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
- xdg-desktop-portal.debug
- xdg-desktop-portal.installedTests

  :white_check_mark: 44 packages built:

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
- gnome-manuals
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- libfoundry
- libfoundry.dev
- libfoundry.devdoc
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-parental-controls
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse

---

Error logs: `x86_64-linux`

xdg-desktop-portal
<pre>[26-27/27] 🌓 integration - xdg-desktop-portal:integration/settings                        37s
[26-27/27] 🌔 integration - xdg-desktop-portal:integration/usb                             27s
[26-27/27] 🌕 integration - xdg-desktop-portal:integration/settings                        39s
[26-27/27] 🌖 integration - xdg-desktop-portal:integration/usb                             29s
26/27 integration - xdg-desktop-portal:integration/usb                      OK             30.08s
[27/27] 🌗 integration - xdg-desktop-portal:integration/settings                           40s
[27/27] 🌘 integration - xdg-desktop-portal:integration/settings                           41s
[27/27] 🌑 integration - xdg-desktop-portal:integration/settings                           42s
27/27 integration - xdg-desktop-portal:integration/settings                 OK             43.04s

Summary of Failures:

10/27 integration - xdg-desktop-portal:integration/dynamiclauncher  FAIL            4.88s   exit status 1
20/27 integration - xdg-desktop-portal:integration/notification     FAIL           25.87s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 25 packages failed to build:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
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
- xdg-desktop-portal.debug
- xdg-desktop-portal.installedTests

  :white_check_mark: 44 packages built:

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
- gnome-manuals
- gnome-software
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- libfoundry
- libfoundry.dev
- libfoundry.devdoc
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- pantheon.appcenter
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-parental-controls
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- vala-language-server
- vscode-extensions.prince781.vala
- warehouse

---

Error logs: `aarch64-linux`

xdg-desktop-portal
<pre>[26-27/27] 🌔 integration - xdg-desktop-portal:integration/settings                        20s
[26-27/27] 🌕 integration - xdg-desktop-portal:integration/usb                             14s
[26-27/27] 🌖 integration - xdg-desktop-portal:integration/settings                        22s
[26-27/27] 🌗 integration - xdg-desktop-portal:integration/usb                             16s
26/27 integration - xdg-desktop-portal:integration/settings                 OK             23.72s
[27/27] 🌘 integration - xdg-desktop-portal:integration/usb                                17s
[27/27] 🌑 integration - xdg-desktop-portal:integration/usb                                17s
[27/27] 🌒 integration - xdg-desktop-portal:integration/usb                                18s
27/27 integration - xdg-desktop-portal:integration/usb                      OK             19.44s

Summary of Failures:

 9/27 integration - xdg-desktop-portal:integration/dynamiclauncher  FAIL            2.11s   exit status 1
19/27 integration - xdg-desktop-portal:integration/notification     FAIL           15.20s   exit status 1

Ok:                23
Fail:              2
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
