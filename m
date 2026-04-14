From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-naming-utils: enable strictDeps
Date: Tue, 14 Apr 2026 18:51:43 +0000
Message-ID: <509531.c4246356814@nixpkgs.nixlore.dev>
In-Reply-To: <509531@nixpkgs.nixlore.dev>
References: <509531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509531#issuecomment-4246356814
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509531`
Commit: `a6e5ff5e50da8f152f520a2e2003a95b64e65a52`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- elementary-xfce-icon-theme
- iconpack-jade

  :white_check_mark: 36 packages built:

- arc-icon-theme
- beauty-line-icon-theme
- canta-theme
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
<pre>ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/search.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Faenza/actions/22/system-search.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/view-list-details.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/view-list-details-symbolic.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/view-list-icons.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/view-list-icons-symbolic.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/stock_about.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Faenza/actions/22/help-about.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/22/help-contents.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Faenza/actions/22/help-contents.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/actions/64/search.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/actions/64/system-search.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/96/stock_person.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/96/stock_person.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/96/avatar-default.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/96/avatar-default.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/96/stock_person-panel.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/96/stock_person.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/32/stock_person.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/32/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/32/stock_person-panel.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/32/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/32/avatar-default.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/32/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/64/stock_person-panel.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/64/avatar-default.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/64/stock_person.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/64/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/48/avatar-default.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/48/avatar-default.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/48/stock_person.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/48/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/stock/48/stock_person-panel.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/stock/48/stock_person.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade-Dark/status/scalable points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/status/scalable
ERROR: noBrokenSymlinks: found 115 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
