From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-naming-utils: enable strictDeps
Date: Sun, 17 May 2026 20:55:08 +0000
Message-ID: <509531.c4472479506@nixpkgs.nixlore.dev>
In-Reply-To: <509531@nixpkgs.nixlore.dev>
References: <509531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509531#issuecomment-4472479506
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509531`
Commit: [`a6e5ff5e50da8f152f520a2e2003a95b64e65a52`](https://github.com/NixOS/nixpkgs/commit/a6e5ff5e50da8f152f520a2e2003a95b64e65a52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6e5ff5e50da8f152f520a2e2003a95b64e65a52..pull/509531/head))
Merge: [`260131ea5b57f7243c253884731ec0fbc256f1f3`](https://github.com/NixOS/nixpkgs/commit/260131ea5b57f7243c253884731ec0fbc256f1f3)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26001733421

---
### `x86_64-linux`

  :x: 1 package failed to build:

- iconpack-jade

  :white_check_mark: 37 packages built:

- arc-icon-theme
- beauty-line-icon-theme
- canta-theme
- elementary-xfce-icon-theme
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- faba-icon-theme
- faba-mono-icons
- flat-remix-icon-theme
- gnome-icon-theme
- gruvbox-dark-icons-gtk
- gruvbox-plus-icons
- iconnamingutils
- iconpack-obsidian
- la-capitaine-icon-theme
- mate-icon-theme
- mate-icon-theme-faenza
- mate-themes
- mint-l-icons
- mint-x-icons
- mint-y-icons
- moka-icon-theme
- numix-icon-theme
- numix-icon-theme-circle
- numix-icon-theme-square
- paper-icon-theme
- papirus-maia-icon-theme
- reversal-icon-theme
- tango-icon-theme
- ubuntu-themes
- xfce4-icon-theme
- zafiro-icons

---

Error logs: `x86_64-linux`

iconpack-jade
<pre>ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/48/aptdaemon-upgrade.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/update-manager.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/64/aptdaemon-download.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/system-software-installer.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/64/aptdaemon-update-cache.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/software-properties.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/64/aptdaemon-upgrade.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/update-manager.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/96/aptdaemon-download.svg points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/96/system-software-installer.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/96/aptdaemon-update-cache.svg points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/96/software-properties.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/status/96/aptdaemon-upgrade.svg points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/apps/96/update-manager.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/32/avatar-default.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/32/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/32/stock_person-panel.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/32/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/32/stock_person.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/32/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/48/avatar-default.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/48/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/48/stock_person-panel.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/48/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/48/stock_person.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/48/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/64/avatar-default.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/64/stock_person-panel.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/64/stock_person.png points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/96/avatar-default.svg points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/96/avatar-default.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/96/stock_person-panel.svg points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/96/stock_person.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade-Light/stock/96/stock_person.svg points to a missing target: /nix/store/pkh7dsp4k2br0biykpqs9xv0nxclf5kc-iconpack-jade-1.25/share/icons/Jade/stock/96/stock_person.svg
ERROR: noBrokenSymlinks: found 115 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- iconpack-jade

  :white_check_mark: 37 packages built:

- arc-icon-theme
- beauty-line-icon-theme
- canta-theme
- elementary-xfce-icon-theme
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- faba-icon-theme
- faba-mono-icons
- flat-remix-icon-theme
- gnome-icon-theme
- gruvbox-dark-icons-gtk
- gruvbox-plus-icons
- iconnamingutils
- iconpack-obsidian
- la-capitaine-icon-theme
- mate-icon-theme
- mate-icon-theme-faenza
- mate-themes
- mint-l-icons
- mint-x-icons
- mint-y-icons
- moka-icon-theme
- numix-icon-theme
- numix-icon-theme-circle
- numix-icon-theme-square
- paper-icon-theme
- papirus-maia-icon-theme
- reversal-icon-theme
- tango-icon-theme
- ubuntu-themes
- xfce4-icon-theme
- zafiro-icons

---

Error logs: `aarch64-linux`

iconpack-jade
<pre>ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/48/aptdaemon-upgrade.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/update-manager.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/64/aptdaemon-download.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/system-software-installer.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/64/aptdaemon-update-cache.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/software-properties.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/64/aptdaemon-upgrade.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/48/update-manager.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/96/aptdaemon-download.svg points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/96/system-software-installer.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/96/aptdaemon-update-cache.svg points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/96/software-properties.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/status/96/aptdaemon-upgrade.svg points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/apps/96/update-manager.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/32/avatar-default.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/32/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/32/stock_person-panel.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/32/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/32/stock_person.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/32/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/48/avatar-default.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/48/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/48/stock_person-panel.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/48/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/48/stock_person.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/48/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/64/avatar-default.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/64/stock_person-panel.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/64/stock_person.png points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/96/avatar-default.svg points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/96/avatar-default.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/96/stock_person-panel.svg points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/96/stock_person.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade-Light/stock/96/stock_person.svg points to a missing target: /nix/store/x0p9gqfv2ahba8y7nngxikf1a7fdl1bq-iconpack-jade-1.25/share/icons/Jade/stock/96/stock_person.svg
ERROR: noBrokenSymlinks: found 115 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- iconnamingutils
