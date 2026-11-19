From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Some unicode 17 -> 18 updates and package adoptions
Date: Thu, 19 Nov 2026 22:46:48 +0000
Message-ID: <587654.c7024354951@nixpkgs.nixlore.dev>
In-Reply-To: <587654@nixpkgs.nixlore.dev>
References: <587654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587654#issuecomment-7024354951
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587654`
Commit: `123260b6028ccaed922e9c037f9e996e434243c5`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- bluefish
- gnome-applets
- gucharmap
- mate-applets
- mate-panel-with-applets
- mate-tweak

  ✅ 118 packages built:

- cinnamon-screensaver
- durdraw
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- ergohaven-entropy
- fastfetch
- fastfetch-unwrapped
- fetch
- budgie-control-center
- adapta-gtk-theme
- gnome-browser-connector
- gnome-control-center
- gnome-flashback
- gnome-panel-with-modules
- gnome-session
- gnome-shell
- gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- ibus
- ibus-engines.anthy
- ibus-engines.cangjie
- ibus-engines.chewing
- ibus-engines.hangul
- ibus-engines.libpinyin
- ibus-engines.libthai
- ibus-engines.m17n
- fontbakery
- ibus-engines.mozc-ut
- ibus-engines.pinyin
- ibus-mozc (ibus-engines.mozc)
- convey
- ibus-engines.table
- ibus-engines.table-others
- ibus-engines.rime
- ibus-engines.typing-booster-unwrapped
- ibus-engines.table-chinese
- ibus-engines.typing-booster
- ibus-with-plugins
- ibus-engines.uniemoji
- gftools
- cinnamon-gsettings-overrides
- last-resort
- marble-shell-theme
- jetbrains-mono
- martian-mono
- mlterm
- openbangla-keyboard
- mlterm-wayland
- kdePackages.kdeplasma-addons
- pantheon-tweaks
- pantheon.elementary-gsettings-schemas
- kdePackages.plasma-desktop
- pantheon.elementary-shortcut-overlay
- pantheon.gala
- pantheon.switchboard-plug-bluetooth
- pantheon.elementary-monitor
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-pantheon-shell
- pantheon.wingpanel
- pantheon.elementary-session-settings
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.elementary-greeter
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- pantheon.wingpanel-quick-settings
- pantheon.wingpanel-indicator-power
- pantheon.switchboard-with-plugs
- plasma-panel-colorizer
- plasma-panel-spacer-extended
- polychromatic
- phosh
- phosh-mobile-settings
- cinnamon
- phrog
- python313Packages.gflanguages
- kdePackages.plasma-setup
- python313Packages.gfsubsets
- python313Packages.youseedee
- python314Packages.diffenator2
- python313Packages.diffenator2
- python314Packages.gflanguages
- python314Packages.gfsubsets
- python314Packages.gftools
- python314Packages.glyphsets
- python314Packages.fontbakery
- python314Packages.youseedee
- python313Packages.glyphsets
- snippetexpanderx
- snippetpixie
- python314Packages.notobuilder
- snippetexpander
- unicode-character-database
- unicode-paracode
- unihan-database
- tokyonight-gtk-theme
- wingpanel-indicator-namarupa
- zoom-us
- python313Packages.fontbakery
- themechanger
- python313Packages.gftools
- python313Packages.notobuilder

---

gucharmap
<pre>[114/169] Generating yelp doc help/uk/help-gucharmap-uk-gmo
[115/169] Generating yelp doc help/vi/help-gucharmap-vi-gmo
[116/169] Generating yelp doc help/zh_CN/help-gucharmap-zh_CN-gmo
[117/169] Generating gucharmap/unicode-data with a custom command
FAILED: [code=25] gucharmap/unicode-blocks.h gucharmap/unicode-categories.h gucharmap/unicode-names.h gucharmap/unicode-nameslist.h gucharmap/unicode-scripts.h gucharmap/unicode-unihan.h gucharmap/unicode-versions.h
/build/source/gucharmap/gen-guch-unicode-tables.pl 17.0.0 /nix/store/jv7h2hvxkacyvmib3m7w723xsbzkjgq4-ucd+unihan/share/unicode gucharmap
processing /nix/store/jv7h2hvxkacyvmib3m7w723xsbzkjgq4-ucd+unihan/share/unicode/UnicodeData.txt... done.
processing /nix/store/jv7h2hvxkacyvmib3m7w723xsbzkjgq4-ucd+unihan/share/unicode/NamesList.txt.../nix/store/jv7h2hvxkacyvmib3m7w723xsbzkjgq4-ucd+unihan/share/unicode contains unicode data for version 18.0.0 but version 17.0.0 is required at /build/source/gucharmap/gen-guch-unicode-tables.pl line 629, &lt;$nameslist&gt; line 2.
[118/169] Generating GObject enum file gucharmap/gucharmap-type-builtins.c (wrapped by meson to capture output)
[119/169] Compiling C object gucharmap/gucharmap.p/meson-generated_.._gucharmap-resources.c.o
[120/169] Generating yelp doc help/bg/help-gucharmap-bg
[121/169] Merging translations for data/gucharmap.metainfo.xml
[122/169] Compiling C object gucharmap/gucharmap.p/gucharmap-print-operation.c.o
[123/169] Compiling C object gucharmap/gucharmap.p/main.c.o
[124/169] Compiling C object gucharmap/gucharmap.p/gucharmap-settings.c.o
[125/169] Compiling C object gucharmap/gucharmap.p/gucharmap-mini-fontsel.c.o
[126/169] Compiling C object gucharmap/gucharmap.p/gucharmap-window.c.o
[127/169] Compiling C object gucharmap/gucharmap.p/gucharmap-search-dialog.c.o
[128/169] Merging translations for data/gucharmap.desktop
ninja: build stopped: subcommand failed.</pre>
