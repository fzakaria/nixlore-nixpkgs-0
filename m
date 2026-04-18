From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use `desktopItems` (plural) instead of `desktopItem`
Date: Sat, 18 Apr 2026 15:32:56 +0000
Message-ID: <511149.c4274008073@nixpkgs.nixlore.dev>
In-Reply-To: <511149@nixpkgs.nixlore.dev>
References: <511149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511149#issuecomment-4274008073
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511149`
Commit: `89fa32a87e6dc29267379fe18fb207ab7930ff53`

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- hdfview

  :x: 1 package failed to build:

- tome2 (fails on master too)

  :white_check_mark: 114 packages built:

- ahk_x11
- alephone-apotheosis-x
- alephone-durandal
- alephone-eternal
- alephone-evil
- alephone-infinity
- alephone-marathon
- alephone-pathways-into-darkness
- alephone-pheonix
- alephone-red
- alephone-rubicon-x
- alephone-yuge
- apotris
- avocode
- beneath-a-steel-sky
- blackvoxel
- broken-sword-25
- ccemux
- charles
- charles3
- charles4
- cyberchef
- deadlock-mod-manager
- drascula-the-vampire-strikes-back
- dreamweb
- duckmarines
- fastqc
- filen-desktop
- flight-of-the-amazon-queen
- freenukum
- ganttproject-bin
- geogebra
- geogebra6
- ghidra-bin
- go-hass-agent
- golden-cheetah
- groove
- hottext
- isabelle
- isabelle-components.isabelle-linter
- jameica
- jetbrains.clion
- jetbrains.datagrip
- jetbrains.dataspell
- jetbrains.gateway
- jetbrains.goland
- jetbrains.idea
- jetbrains.idea-oss
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm
- jetbrains.pycharm-oss
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.rust-rover
- jetbrains.webstorm
- jmol
- jpexs
- keepass
- leo-editor
- linyaps
- lure-of-the-temptress
- lyrebird
- maelstrom
- michabo
- minion
- mission-planner
- mlterm
- mlterm-wayland
- monero-gui
- mrrescue
- netron
- nixpkgs-manual
- obsidian
- onyx
- onyx.debug
- onyx.pubcache
- open-ecard
- outfly
- psst
- pymol
- pymol.dist
- qpaeq
- roomeqwizard
- rxvt-unicode
- rxvt-unicode-emoji
- rxvt-unicode-unwrapped
- rxvt-unicode-unwrapped-emoji
- rxvt-unicode-unwrapped-emoji.terminfo
- rxvt-unicode-unwrapped.terminfo
- samplebrain
- scid-vs-pc
- smartgit
- smartsynchronize
- snowemu
- speed-dreams
- squirrel-sql
- stretchly
- styluslabs-write-bin
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
- swingsane
- techmino
- tensor
- tlaps
- vikunja-desktop
- visualvm
- wayst
- wheelwizard
- wivrn
- xnviewmp
- zepp-simulator

---

Error logs: `aarch64-linux`

tome2
<pre>/build/source/src/spells2.cc:4441:17: note: here
 4441 |                 case 24:
      |                 ^~~~
/build/source/src/files.cc: In function &#x27;errr file_character(const char*)&#x27;:
/build/source/src/files.cc:2534:57: warning: &#x27;%s&#x27; directive writing up to 1023 bytes into a region of size 138 [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wformat-overflow-Wformat-overflow=8;;]
 2534 |                 sprintf(out_val, &quot;Replace existing file %s? &quot;, buf);
      |                                                         ^~     ~~~
make[2]: *** [src/CMakeFiles/game.dir/build.make:1381: src/CMakeFiles/game.dir/squeltch.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In function &#x27;int sprintf(char*, const char*, ...)&#x27;,
    inlined from &#x27;errr file_character(const char*)&#x27; at /build/source/src/files.cc:2534:10:
/nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/bits/stdio2.h:30:34: note: &#x27;__builtin___sprintf_chk&#x27; output between 25 and 1048 bytes into a destination of size 160
   30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   31 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   32 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:201: src/CMakeFiles/game.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
