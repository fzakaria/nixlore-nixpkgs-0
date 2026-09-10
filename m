From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pangomm*: add explicit version suffix to attr, enable structuredAttrs and strictDeps, move to pkgs/by-name
Date: Thu, 10 Sep 2026 23:44:44 +0000
Message-ID: <560130.c5627017528@nixpkgs.nixlore.dev>
In-Reply-To: <560130@nixpkgs.nixlore.dev>
References: <560130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560130#issuecomment-5627017528
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 13c506d59279c837fc6d60fe54a39d1eaa94f431 → 4365298b0fbad3ad5e5d147b4830e21723b80914

Expand this for a reproducible command.
```sh
npb --base 13c506d59279c837fc6d60fe54a39d1eaa94f431 --head dff6994123e257ec9901c271bc2b52e64d7c8f05 --patch dff6994123e257ec9901c271bc2b52e64d7c8fn
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 2 packages
- `pangomm_2_42`
- `pangomm`

❌ → ❌ · 3 packages
- `cadabra2`
- `clevis.tests.clevisLuksAskpassFallbackSystemdStage1`
- `snes9x-gtk`

✅ → ✅ · 129 packages (128 unique)
- `abaddon`
- `adapta-gtk-theme`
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
- `dcpomatic`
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
- `inkscape-extensions.textext`
- `inkscape-with-extensions`
- `inkscape.tests.ps2pdf-plugin`
- `inkscape`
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
- `numix-cursor-theme`
- `nwg-launchers`
- `open-vm-tools`
- `pangomm_2_48`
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
- `python313Packages.horizon-eda`
- `python313Packages.osc-diagram`
- `python314Packages.diagrams`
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
- `pangomm_1_4`

### `aarch64-linux`

✅ → ➖ · 1 package
- `pangomm`

❌ → ❌ · 2 packages
- `cadabra2`
- `snes9x-gtk`

✅ → ✅ · 114 packages (113 unique)
- `abaddon`
- `adapta-gtk-theme`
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
- `capitaine-cursors`
- `catppuccin-cursors`
- `cherrytree`
- `cinnamon-screensaver`
- `clevis`
- `convertx`
- `dablin`
- `dblatexFull`
- `dcpomatic`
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
- `inkscape-extensions.textext`
- `inkscape-with-extensions`
- `inkscape.tests.ps2pdf-plugin`
- `inkscape`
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
- `numix-cursor-theme`
- `nwg-launchers`
- `open-vm-tools`
- `pangomm_2_48`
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
- `python313Packages.horizon-eda`
- `python313Packages.osc-diagram`
- `python314Packages.diagrams`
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

⏩ → ➖ · 1 package
- `pangomm_2_42`

➖ → ✅ · 1 package
- `pangomm_1_4`

❔ → ❔ · 1 package
- `gigedit`

### `aarch64-darwin`

✅ → ➖ · 1 package
- `pangomm`

❌ → ❌ · 2 packages
- `diagrams-as-code.tests.simple`
- `twemoji-color-font-src`

✅ → ✅ · 31 packages (30 unique)
- `ardour`
- `asciidoc-full-with-plugins`
- `asciidoc-full`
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
- `pdfchain`
- `python313Packages.diagrams`
- `python313Packages.osc-diagram`
- `python314Packages.diagrams`
- `python314Packages.osc-diagram`
- `rep` = `kakounePlugins.rep`
- `synfigstudio`

⏩ → ➖ · 1 package
- `pangomm_2_42`

➖ → ✅ · 1 package
- `pangomm_1_4`
