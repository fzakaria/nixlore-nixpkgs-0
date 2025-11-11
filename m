From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch-bare: add man output
Date: Tue, 11 Nov 2025 00:20:13 +0000
Message-ID: <460509.c3514450760@nixpkgs.nixlore.dev>
In-Reply-To: <460509@nixpkgs.nixlore.dev>
References: <460509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460509#issuecomment-3514450760
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460509`
Commit: [`db2e38b07d2413170e1cef93a631ebf2f134544d`](https://github.com/NixOS/nixpkgs/commit/db2e38b07d2413170e1cef93a631ebf2f134544d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db2e38b07d2413170e1cef93a631ebf2f134544d..pull/460509/head))
Merge: [`69e0677b015c44c0a963a0b10e96a88747c610cf`](https://github.com/NixOS/nixpkgs/commit/69e0677b015c44c0a963a0b10e96a88747c610cf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19250299320

---
### `x86_64-linux`

  :x: 116 packages failed to build:

- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.blastem
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.dosbox-pure
- libretro.easyrpg
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.fuse
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mrboom
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx-rearmed (libretro.pcsx_rearmed)
- libretro.pcsx2
- libretro.picodrive
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.same_cdi
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.twenty-fortyeight
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.vice-x128
- libretro.vice-x64
- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.virtualjaguar
- libretro.yabause
- parallel-launcher
- retroarch
- retroarch-bare
- retroarch-bare.man
- retroarch-free
- retroarch-full

---

Error logs: `x86_64-linux`

retroarch-bare
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9bkmqm36npdxjpcb1k4xjrpmd3g1aayw-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/sh&quot;
configure flags: --prefix=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0 --bindir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/bin --sbindir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/sbin --includedir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/include --mandir=/nix/store/vqpd843scz3jn6q8z3yrxz2a7yxw8v7p-retroarch-bare-1.21.0-man/share/man --infodir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/share/info --docdir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/share/doc/retroarch-bare --libdir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/lib --libexecdir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/libexec --localedir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/share/locale --disable-update_cores --disable-builtinmbedtls --enable-systemmbedtls --disable-builtinzlib --disable-builtinflac --disable-update_assets --disable-update_core_info --enable-dbus --enable-egl --enable-kms
Unknown option --sbindir=/nix/store/pv3gb6vcymc9iqqcmp4hig8rbm6r7mzm-retroarch-bare-1.21.0/sbin</pre>

---
### `aarch64-linux`

  :x: 111 packages failed to build:

- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- libretro.atari800
- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-ngp
- libretro.beetle-pce
- libretro.beetle-pce-fast
- libretro.beetle-pcfx
- libretro.beetle-psx
- libretro.beetle-psx-hw
- libretro.beetle-saturn
- libretro.beetle-supafaust
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.bluemsx
- libretro.bsnes
- libretro.bsnes-hd
- libretro.bsnes-mercury
- libretro.bsnes-mercury-balanced
- libretro.bsnes-mercury-performance
- libretro.citra
- libretro.desmume
- libretro.desmume2015
- libretro.dolphin
- libretro.dosbox
- libretro.dosbox-pure
- libretro.easyrpg
- libretro.eightyone
- libretro.fbalpha2012
- libretro.fbneo
- libretro.fceumm
- libretro.flycast
- libretro.fmsx
- libretro.freeintv
- libretro.fuse
- libretro.gambatte
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.melonds
- libretro.mesen
- libretro.mesen-s
- libretro.meteor
- libretro.mgba
- libretro.mrboom
- libretro.mupen64plus
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.nxengine
- libretro.o2em
- libretro.opera
- libretro.pcsx-rearmed (libretro.pcsx_rearmed)
- libretro.picodrive
- libretro.play
- libretro.prboom
- libretro.prosystem
- libretro.puae
- libretro.quicknes
- libretro.same_cdi
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2005-plus
- libretro.snes9x2010
- libretro.stella
- libretro.stella2014
- libretro.swanstation
- libretro.tgbdual
- libretro.thepowdertoy
- libretro.tic80
- libretro.twenty-fortyeight
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.vice-x128
- libretro.vice-x64
- libretro.vice-x64dtv
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarch-bare
- retroarch-bare.man
- retroarch-free
- retroarch-full

---

Error logs: `aarch64-linux`

retroarch-bare
<pre>Running phase: qtPreHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/9bkmqm36npdxjpcb1k4xjrpmd3g1aayw-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/kkah9dhf55harqvqpqpk61ggzac5b8mg-bash-5.3p3/bin/sh&quot;
configure flags: --prefix=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0 --bindir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/bin --sbindir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/sbin --includedir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/include --mandir=/nix/store/z92756zzzljfc7p0sknjshxhar8a49fb-retroarch-bare-1.21.0-man/share/man --infodir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/share/info --docdir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/share/doc/retroarch-bare --libdir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/lib --libexecdir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/libexec --localedir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/share/locale --disable-update_cores --disable-builtinmbedtls --enable-systemmbedtls --disable-builtinzlib --disable-builtinflac --disable-update_assets --disable-update_core_info --enable-dbus --enable-egl --enable-kms
Unknown option --sbindir=/nix/store/nq83j05ipnf8ajflhvkb1fh296ik383n-retroarch-bare-1.21.0/sbin</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
