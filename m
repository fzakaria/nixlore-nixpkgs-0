From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lgi: support Lua 5.4 and 5.5
Date: Tue, 06 Oct 2026 23:35:23 +0000
Message-ID: <571064.c6027417952@nixpkgs.nixlore.dev>
In-Reply-To: <571064@nixpkgs.nixlore.dev>
References: <571064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571064#issuecomment-6027417952
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571064`
Commit: `628d5b4125c410ceb5ad7a3f3106393d078f6a99`

---
### `x86_64-linux`

  ⏩ 7 packages marked as broken and skipped:

- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen

  ❌ 1 package failed to build:

- televido

  ✅ 39 packages built:

- awesome
- boatswain
- budgie-analogue-clock-applet
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-control-center
- budgie-systemmonitor-applet
- budgie-gsettings-overrides
- calls
- budgie-user-indicator-redux
- clapper-enhancers
- clapper-unwrapped
- clapper
- convey
- gimp (gimpPlugins.gimp)
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimp-with-plugins
- gnome-manuals
- ironbar
- libfoundry
- libpeas2
- liferea
- lua51Packages.lgi
- luaPackages.lgi (lua52Packages.lgi)
- lua53Packages.lgi
- lua54Packages.lgi
- lua55Packages.lgi
- luajitPackages.lgi
- newsflash
- pantheon.elementary-code
- pipeline
- tuba
- gnome-builder
- vala-language-server
- vscode-extensions.prince781.vala
- xapp-thumbnailers
- valent

---
### `aarch64-linux`

  ⏩ 7 packages marked as broken and skipped:

- gimpPlugins.bimp
- gimpPlugins.farbfeld
- gimpPlugins.fourier
- gimpPlugins.gimplensfun
- gimpPlugins.lqrPlugin
- gimpPlugins.texturize
- gimpPlugins.waveletSharpen

  ❌ 1 package failed to build:

- televido

  ✅ 39 packages built:

- awesome
- boatswain
- budgie-analogue-clock-applet
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- budgie-control-center
- calls
- clapper-enhancers
- clapper-unwrapped
- clapper
- convey
- gimp (gimpPlugins.gimp)
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimp-with-plugins
- gnome-manuals
- ironbar
- libfoundry
- libpeas2
- gnome-builder
- lua51Packages.lgi
- luaPackages.lgi (lua52Packages.lgi)
- lua53Packages.lgi
- lua54Packages.lgi
- liferea
- lua55Packages.lgi
- luajitPackages.lgi
- newsflash
- pipeline
- tuba
- vala-language-server
- pantheon.elementary-code
- vscode-extensions.prince781.vala
- valent
- xapp-thumbnailers

---

televido
<pre>Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: televido
Project version: 0.5.0
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.98.1 &quot;1.98.1&quot;)
Rust linker for the host machine:  ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Program msgfmt found: YES (/nix/store/gfkkr23q11kvyz6xxyxz3qbsp1msxdcv-gettext-1.0/bin/msgfmt)
Program desktop-file-validate found: YES (/nix/store/dn1lyb843g1qgwcg8md1ydipq1arhijz-desktop-file-utils-0.28/bin/desktop-file-validate)
Program msgfmt found: YES (/nix/store/gfkkr23q11kvyz6xxyxz3qbsp1msxdcv-gettext-1.0/bin/msgfmt)
Program appstreamcli found: NO
Found pkg-config: YES (/nix/store/b9izmrfjp0qnnyahdwwrzdwi87s1h179-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gio-2.0 found: YES 2.88.3
Program /nix/store/jipb8y1xzhxjga5iccw8jmas0bc0px47-glib-2.88.3-dev/bin/glib-compile-schemas found: YES (/nix/store/jipb8y1xzhxjga5iccw8jmas0bc0px47-glib-2.88.3-dev/bin/glib-compile-schemas)

data/meson.build:57:6: ERROR: File /build/source/data does not exist.

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

---

televido
<pre>Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: televido
Project version: 0.5.0
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.98.1 &quot;1.98.1&quot;)
Rust linker for the host machine:  ld.bfd 2.46
Host machine cpu family: aarch64
Host machine cpu: aarch64
Program msgfmt found: YES (/nix/store/8aimx510wyy0rzy7mllcjad5299jd17a-gettext-1.0/bin/msgfmt)
Program desktop-file-validate found: YES (/nix/store/fczgr1cxz09ckj702iwnil5fr7rfvvx4-desktop-file-utils-0.28/bin/desktop-file-validate)
Program msgfmt found: YES (/nix/store/8aimx510wyy0rzy7mllcjad5299jd17a-gettext-1.0/bin/msgfmt)
Program appstreamcli found: NO
Found pkg-config: YES (/nix/store/h82n3d0wdrgskdc3yvmz5l3c50h2snvp-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gio-2.0 found: YES 2.88.3
Program /nix/store/k7dhicbxwpb574vmg3an70ay62pphnr8-glib-2.88.3-dev/bin/glib-compile-schemas found: YES (/nix/store/k7dhicbxwpb574vmg3an70ay62pphnr8-glib-2.88.3-dev/bin/glib-compile-schemas)

data/meson.build:57:6: ERROR: File /build/source/data does not exist.

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
