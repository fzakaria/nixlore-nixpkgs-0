From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: 2025.2 -> 2025.7
Date: Fri, 30 Jan 2026 23:45:40 +0000
Message-ID: <483410.c3826494110@nixpkgs.nixlore.dev>
In-Reply-To: <483410@nixpkgs.nixlore.dev>
References: <483410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483410#issuecomment-3826494110
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483410`
Commit: `8c892bf83e9db988ad7746263d9d4e8c952a3bc0`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man

  :white_check_mark: 71 packages built:

- autenticacao-gov-pt-bin
- bazaar
- bootc
- cosmic-store
- debos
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
- fractal
- gnome-builder
- gnome-builder.devdoc
- gnome-software
- haskellPackages.gi-ostree
- haskellPackages.gi-ostree.doc
- haskellPackages.ostree-pin
- haskellPackages.ostree-pin.doc
- kdePackages.discover
- kdePackages.discover.debug
- kdePackages.discover.dev
- kdePackages.discover.devtools
- kdePackages.flatpak-kcm
- kdePackages.flatpak-kcm.debug
- kdePackages.flatpak-kcm.dev
- kdePackages.flatpak-kcm.devtools
- linyaps
- malcontent-ui
- malcontent-ui.dev
- malcontent-ui.lib
- ostree
- ostree-full
- ostree-full.dev
- ostree-full.installedTests
- ostree-full.man
- ostree-rs-ext
- ostree.dev
- ostree.installedTests
- ostree.man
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
- xdg-desktop-portal.debug
- xdg-desktop-portal.installedTests

---

Error logs: `x86_64-linux`

rpm-ostree
<pre>    Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
    to tell CMake that the project requires at least &lt;min&gt; but has been updated
    to work with policies introduced by &lt;max&gt; or earlier.

    Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

  thread &#x27;main&#x27; (20291) panicked at /build/rpm-ostree-2024.8/vendor/cmake/src/lib.rs:1098:5:

  command did not execute successfully, got: exit status: 1

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
make[2]: *** [Makefile:4736: cargo-build] Error 101
make[2]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make[1]: *** [Makefile:3728: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/rpm-ostree-2024.8&#x27;
make: *** [Makefile:1636: all] Error 2</pre>
