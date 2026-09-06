From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cairomm*: add explicit version suffix to attr, enable structuredAttrs and strictDeps
Date: Sun, 06 Sep 2026 15:39:58 +0000
Message-ID: <557479.c5560301931@nixpkgs.nixlore.dev>
In-Reply-To: <557479@nixpkgs.nixlore.dev>
References: <557479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557479#issuecomment-5560301931
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 94aa2762715b736cea911d96d6a2f3b448f0b296 → fb9cd261b273a269a9aa5ed377e25047c74ee407

Expand this for a reproducible command.
```sh
npb --base 94aa2762715b736cea911d96d6a2f3b448f0b296 --head fb9cd261b273a269a9aa5ed377e25047c74ee407 -s x86_64-linux -s aarch64-linux -s aarch64-dan
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 1 package
- `cairomm`

❌ → ❌ · 4 packages
- `brlcad`
- `cadabra2`
- `clevis.tests.clevisLuksAskpassFallbackSystemdStage1`
- `snes9x-gtk`

✅ → ✅ · 139 packages (138 unique)
- `abaddon`
- `adapta-gtk-theme`
- `adaptagrams`
- `adriconf`
- `arc-theme`
- `ardour_8`
- `ardour`
- `art`
- `arx-libertatis`
- `asciidoc-full-with-plugins`
- `asciidoc-full`
- `astroid`
- `breeze-hacked-cursor-theme`
- `cairomm_1_16`
- `capitaine-cursors`
- `catppuccin-cursors`
- `cherrytree`
- `cinnamon-screensaver`
- `clevis.tests.clevisBcachefsFallback`
- `clevis.tests.clevisBcachefs`
- `clevis.tests.clevisLuksAskpassSystemdStage1`
- `clevis.tests.clevisLuksFallbackSystemdStage1`
- `clevis.tests.clevisLuksFallback`
- `clevis.tests.clevisLuksSystemdStage1`
- `clevis.tests.clevisLuks`
- `clevis.tests.clevisZfsFallbackSystemdStage1`
- `clevis.tests.clevisZfsFallback`
- `clevis.tests.clevisZfsSystemdStage1`
- `clevis.tests.clevisZfs`
- `clevis`
- `convertx`
- `cpu-x`
- `dablin`
- `dblatexFull`
- `deadbeefPlugins.lyricbar`
- `diagrams-as-code.tests.simple`
- `diagrams-as-code`
- `disorderfs`
- `dune3d`
- `eiciel`
- `fim`
- `find-billy`
- `fontforge-gtk`
- `gigedit`
- `gimagereader-qt`
- `gimagereader`
- `gmetronome`
- `gnome-system-monitor`
- `gnote`
- `gobby`
- `goocanvasmm2`
- `gparted-full`
- `gparted`
- `gsmartcontrol`
- `gtkmm3`
- `gtkmm4`
- `gtksourceviewmm4`
- `gtksourceviewmm`
- `gtkspellmm`
- `guitarix`
- `hackneyed`
- `hikounomizu`
- `horizon-eda`
- `hypr`
- `infamousplugins`
- `inkscape-extensions.textext`
- `inkscape-with-extensions`
- `inkscape.tests.ps2pdf-plugin`
- `inkscape`
- `iptsd`
- `iso-flags-png-320x240`
- `iso-flags`
- `jstest-gtk`
- `k40-whisperer`
- `lifeograph`
- `litebrowser`
- `litemdview`
- `luksmeta`
- `lyra-cursors`
- `mate-panel-with-applets`
- `mate-system-monitor`
- `mate-utils`
- `material-cursors`
- `mysql-workbench`
- `nemiver`
- `numix-cursor-theme`
- `nwg-launchers`
- `open-vm-tools`
- `openav-artyfx`
- `pangomm_2_42`
- `pangomm_2_48`
- `pangomm`
- `paprefs`
- `pavucontrol`
- `pdfchain`
- `pdftowrite`
- `photoprism.tests.photoprism`
- `photoprism.tests.version`
- `photoprism`
- `powermode-indicator`
- `progress-tracker`
- `pulseeffects-legacy`
- `python313Packages.diagrams`
- `python313Packages.graph-tool`
- `python313Packages.horizon-eda`
- `python313Packages.osc-diagram`
- `python314Packages.diagrams`
- `python314Packages.graph-tool`
- `python314Packages.horizon-eda`
- `python314Packages.osc-diagram`
- `rawtherapee`
- `rep` = `kakounePlugins.rep`
- `solvespace`
- `sorcer`
- `subtitleeditor`
- `synfigstudio`
- `syshud`
- `sysmenu`
- `syspower`
- `tang.tests.tang`
- `tang.tests.version`
- `tang`
- `transmission_4-gtk`
- `trillian-im`
- `twemoji-color-font-src`
- `uhhyou-plugins`
- `usbkvm`
- `vimix-cursors`
- `volantes-cursors`
- `waybar`
- `wayfire-with-plugins.tests.mate`
- `wayfire-with-plugins`
- `wayfirePlugins.wayfire-plugins-extra`
- `wayfirePlugins.wcm`
- `wayfirePlugins.wf-shell`
- `workrave`
- `wpa_supplicant_gui`
- `wsysmon`

➖ → ✅ · 1 package
- `cairomm_1_0`

### `aarch64-linux`

✅ → ➖ · 1 package
- `cairomm`

❌ → ❌ · 3 packages
- `brlcad`
- `cadabra2`
- `snes9x-gtk`

✅ → ✅ · 121 packages (120 unique)
- `abaddon`
- `adapta-gtk-theme`
- `adaptagrams`
- `adriconf`
- `arc-theme`
- `ardour_8`
- `ardour`
- `art`
- `arx-libertatis`
- `asciidoc-full-with-plugins`
- `asciidoc-full`
- `astroid`
- `breeze-hacked-cursor-theme`
- `cairomm_1_16`
- `capitaine-cursors`
- `catppuccin-cursors`
- `cherrytree`
- `cinnamon-screensaver`
- `clevis`
- `convertx`
- `dablin`
- `dblatexFull`
- `diagrams-as-code.tests.simple`
- `diagrams-as-code`
- `disorderfs`
- `dune3d`
- `eiciel`
- `fim`
- `find-billy`
- `fontforge-gtk`
- `gimagereader-qt`
- `gimagereader`
- `gmetronome`
- `gnome-system-monitor`
- `gnote`
- `gobby`
- `goocanvasmm2`
- `gparted-full`
- `gparted`
- `gsmartcontrol`
- `gtkmm3`
- `gtkmm4`
- `gtksourceviewmm4`
- `gtksourceviewmm`
- `gtkspellmm`
- `guitarix`
- `hackneyed`
- `hikounomizu`
- `horizon-eda`
- `hypr`
- `infamousplugins`
- `inkscape-extensions.textext`
- `inkscape-with-extensions`
- `inkscape.tests.ps2pdf-plugin`
- `inkscape`
- `iptsd`
- `iso-flags-png-320x240`
- `iso-flags`
- `jstest-gtk`
- `k40-whisperer`
- `lifeograph`
- `litebrowser`
- `litemdview`
- `luksmeta`
- `lyra-cursors`
- `mate-panel-with-applets`
- `mate-system-monitor`
- `mate-utils`
- `material-cursors`
- `mysql-workbench`
- `nemiver`
- `numix-cursor-theme`
- `nwg-launchers`
- `open-vm-tools`
- `pangomm_2_48`
- `pangomm`
- `paprefs`
- `pavucontrol`
- `pdfchain`
- `pdftowrite`
- `photoprism.tests.photoprism`
- `photoprism.tests.version`
- `photoprism`
- `powermode-indicator`
- `progress-tracker`
- `pulseeffects-legacy`
- `python313Packages.diagrams`
- `python313Packages.graph-tool`
- `python313Packages.horizon-eda`
- `python313Packages.osc-diagram`
- `python314Packages.diagrams`
- `python314Packages.graph-tool`
- `python314Packages.horizon-eda`
- `python314Packages.osc-diagram`
- `rawtherapee`
- `rep` = `kakounePlugins.rep`
- `solvespace`
- `subtitleeditor`
- `synfigstudio`
- `syshud`
- `sysmenu`
- `syspower`
- `tang.tests.tang`
- `tang.tests.version`
- `tang`
- `transmission_4-gtk`
- `twemoji-color-font-src`
- `uhhyou-plugins`
- `usbkvm`
- `vimix-cursors`
- `volantes-cursors`
- `waybar`
- `wayfire-with-plugins.tests.mate`
- `wayfire-with-plugins`
- `wayfirePlugins.wayfire-plugins-extra`
- `wayfirePlugins.wcm`
- `wayfirePlugins.wf-shell`
- `workrave`
- `wpa_supplicant_gui`
- `wsysmon`

➖ → ✅ · 1 package
- `cairomm_1_0`

❔ → ❔ · 1 package
- `gigedit`

### `aarch64-darwin`

✅ → ➖ · 1 package
- `cairomm`

❌ → ❌ · 4 packages
- `diagrams-as-code.tests.simple`
- `python313Packages.graph-tool`
- `python314Packages.graph-tool`
- `twemoji-color-font-src`

✅ → ✅ · 34 packages (33 unique)
- `adaptagrams`
- `ardour`
- `asciidoc-full-with-plugins`
- `asciidoc-full`
- `cairomm_1_16`
- `cherrytree`
- `dblatexFull`
- `diagrams-as-code`
- `dune3d`
- `fontforge-gtk`
- `goocanvasmm2`
- `gtkmm3`
- `gtkmm4`
- `gtksourceviewmm`
- `hackneyed`
- `hikounomizu`
- `hypr`
- `inkscape-extensions.textext`
- `inkscape-with-extensions`
- `inkscape.tests.ps2pdf-plugin`
- `inkscape`
- `k40-whisperer`
- `lyra-cursors`
- `numix-cursor-theme`
- `pangomm_2_48`
- `pangomm`
- `pdfchain`
- `python313Packages.diagrams`
- `python313Packages.osc-diagram`
- `python314Packages.diagrams`
- `python314Packages.osc-diagram`
- `rep` = `kakounePlugins.rep`
- `synfigstudio`

➖ → ✅ · 1 package
- `cairomm_1_0`
