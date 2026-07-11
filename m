From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: add patches for several CVEs
Date: Sat, 11 Jul 2026 19:22:10 +0000
Message-ID: <539576.r4678608253@nixpkgs.nixlore.dev>
In-Reply-To: <539576@nixpkgs.nixlore.dev>
References: <539576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539576#pullrequestreview-4678608253
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine, the errors are unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539576`
Commit: `50001e14af6aa3bd2ab3def894e74ec7123d3b00`

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- datalad (python314Packages.datalad)
- datalad-gooey (python314Packages.datalad-gooey)
- git-sim
- manim (python314Packages.manim)
- manim-slides
- openrussian-cli
- python313Packages.datalad
- python313Packages.datalad-gooey
- python313Packages.datalad-next
- python313Packages.gdsfactory
- python313Packages.heudiconv
- python313Packages.manim
- python313Packages.vmas
- python314Packages.datalad-next
- python314Packages.heudiconv

  :white_check_mark: 85 packages built:

- abcde
- airgeddon
- alpine-make-rootfs
- apt-mirror
- apx
- apx-gui
- argus
- asterisk (asterisk-lts, asterisk_22)
- asterisk-ldap
- asterisk_20 (asterisk-stable)
- asterisk_23
- audiobookshelf
- auto-editor
- bochs
- boxbuddy
- bozohttpd
- bozohttpd-minimal
- cloud-init
- cloud-utils
- dasht
- debootstrap
- dillo-plus
- distrobox
- distrobuilder
- eggnog-mapper
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- fwknop
- giph
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- gtk-pipe-viewer
- hedgedoc-cli
- hyprwhspr-rs
- imagination
- imsprog
- ipfetch
- junest
- justbuild
- kdePackages.kdenlive
- kontainer
- liquidsoap
- midivisualizer
- navi
- nextflow
- nf-test
- noctalia-shell
- pcsc-tools
- peek
- pipe-viewer
- pleroma
- podget
- pokemmo-installer
- printrun
- python313Packages.git-annex-adapter
- python313Packages.manimgl
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.pytmx
- python314Packages.git-annex-adapter
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- restream
- rofi-screenshot
- seconlay
- simple-dlna-browser
- steamtinkerlaunch
- stylish
- tlaps
- tone
- ubports-pdk
- vmctl
- wget
- wgetpaste
- whisper-cpp
- whisper-cpp-vulkan
- wlr-layout-ui
- wsl-vpnkit
- yle-dl
- zpool-auto-expand-partitions

---

openrussian-cli
<pre>applying patch /nix/store/akx533abb7j5pfm67nzs3043klv4wxdz-984e555acbadbd1aed7df17ab53e2c586a2f8f68.patch
patching file postprocess.sql
applying patch /nix/store/pxwvdsknzlnq97v7z51y1c9wcb8pn6yh-use-mawk.patch
patching file Makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/4qcjnnczmmavc5sx4fci6299bg8iiz85-bash-5.3p9/bin/bash LUA=/nix/store/nl46k53qz6gz2xnlz5r5jjxsfawl8k09-lua-5.3.6-env/bin/lua LUAC=/nix/store/nl46k53qz6gz2xnlz5r5jjxsfawl8k09-lua-5.3.6-env/bin/luac
echo &quot;#!/nix/store/nl46k53qz6gz2xnlz5r5jjxsfawl8k09-lua-5.3.6-env/bin/lua&quot; &gt;openrussian
/nix/store/nl46k53qz6gz2xnlz5r5jjxsfawl8k09-lua-5.3.6-env/bin/luac -o - openrussian.lua &gt;&gt;openrussian
chmod a+x openrussian
rm -f openrussian-sqlite3.db
unzip -p openrussian-sql.zip openrussian.sql | mawk -f ./mysql2sqlite - | sqlite3 openrussian-sqlite3.db
*** buffer overflow detected ***: terminated
sqlite3 openrussian-sqlite3.db -batch &lt;postprocess.sql
Parse error near line 3: no such table: expressions_words
Parse error near line 5: no such table: categories_words2
Parse error near line 21: no such table: conjugations
make: *** [Makefile:29: openrussian-sqlite3.db] Error 1</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
