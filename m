From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icon-naming-utils: enable strictDeps
Date: Thu, 16 Apr 2026 11:38:52 +0000
Message-ID: <509531.c4259752533@nixpkgs.nixlore.dev>
In-Reply-To: <509531@nixpkgs.nixlore.dev>
References: <509531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509531#issuecomment-4259752533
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
<pre>ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/32/emblem-desktop.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/places/32/user-desktop.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/22/emblem-desktop.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/places/22/user-desktop.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/16/emblem-desktop.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/places/16/user-desktop.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/24/emblem-desktop.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/places/24/user-desktop.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-multimedia.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/scalable/applications-multimedia.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-marketing.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/scalable/applications-office.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-videos.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/mimetypes/scalable/video-x-generic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-presentation.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/mimetypes/scalable/x-office-presentation.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-art.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/scalable/applications-graphics.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-package.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/mimetypes/scalable/package-x-generic.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-documents.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/mimetypes/scalable/x-office-document.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-mail.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/mimetypes/scalable/message.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-desktop.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/places/scalable/user-desktop.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-sales.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/apps/scalable/wxbanker.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-web.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/scalable/applications-internet.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/emblems/96/emblem-development.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/scalable/applications-development.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/actions/96/lock.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/actions/96/system-lock-screen.svg
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/64/applications-photography.png points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/devices/64/camera-photo.png
ERROR: noBrokenSymlinks: the symlink /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/categories/96/applications-astronomy.svg points to a missing target: /nix/store/0pc3jz3xcnvp1gwqm96r2j1fhclkvrfc-iconpack-jade-1.25/share/icons/Jade/status/scalable/weather-few-clouds-night.svg
ERROR: noBrokenSymlinks: found 115 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
