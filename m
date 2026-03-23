From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libretro.fbalpha2012
Date: Mon, 23 Mar 2026 20:26:49 +0000
Message-ID: <502803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502803
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

run nix-build -A libretro.fbalpha2012

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
[nix-shell:~/nixpkgs]$ nix-build -A libretro.fbalpha2012
this derivation will be built:
  /nix/store/smwqfrv31jb4dfjanq311hydsmcgigs9-libretro-fbalpha2012-0-unstable-2025-12-12.drv
building '/nix/store/smwqfrv31jb4dfjanq311hydsmcgigs9-libretro-fbalpha2012-0-unstable-2025-12-12.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/s2s76cafj6k73pak8b2pn11lwhdzq3kx-source
source root is source/svn-current/trunk
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: -j5 SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash platform=unix ARCH=x86_64 EXTERNAL_ZLIB=1
/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash: line 1: git: command not found
gcc -c -osrc/burner/ioapi.o src/burner/ioapi.c -O2 -DNDEBUG -fPIC -Wno-write-strings -DEXTERNAL_ZLIB -DINCLUDE_7Z_SUPPORT -DUSE_SPEEDHACKS -D__LIBRETRO__ -D__LIBRETRO_OPTIMIZATIONS__ -DWANT_NEOGEOCD   -D__LIBRETRO_OPTIMIZATIONS__ -DFRONTEND_SUPPORTS_RGB565 -Isrc/burner/libretro -Isrc/burn -Isrc/cpu -Isrc/burn/snd -Isrc/burn/devices -Isrc/intf -Isrc/intf/input -Isrc/intf/cd -Isrc/burner -Isrc/cpu -Isrc/cpu/i8039 -Isrc/dep/libs/lib7z -Isrc/burn/drv/capcom -Isrc/burn/drv/dataeast -Isrc/burn/drv/cave -Isrc/burn/drv/neogeo -Isrc/burn/drv/psikyo -Isrc/burn/drv/sega -Isrc/burn/drv/toaplan -Isrc/burn/drv/taito -Isrc/dep/generated -Isrc/burner/libretro/libretro-common/include -Isrc/dep/libs
gcc -c -osrc/burner/unzip.o src/burner/unzip.c -O2 -DNDEBUG -fPIC -Wno-write-strings -DEXTERNAL_ZLIB -DINCLUDE_7Z_SUPPORT -DUSE_SPEEDHACKS -D__LIBRETRO__ -D__LIBRETRO_OPTIMIZATIONS__ -DWANT_NEOGEOCD   -D__LIBRETRO_OPTIMIZATIONS__ -DFRONTEND_SUPPORTS_RGB565 -Isrc/burner/libretro -Isrc/burn -Isrc/cpu -Isrc/burn/snd -Isrc/burn/devices -Isrc/intf -Isrc/intf/input -Isrc/intf/cd -Isrc/burner -Isrc/cpu -Isrc/cpu/i8039 -Isrc/dep/libs/lib7z -Isrc/burn/drv/capcom -Isrc/burn/drv/dataeast -Isrc/burn/drv/cave -Isrc/burn/drv/neogeo -Isrc/burn/drv/psikyo -Isrc/burn/drv/sega -Isrc/burn/drv/toaplan -Isrc/burn/drv/taito -Isrc/dep/generated -Isrc/burner/libretro/libretro-common/include -Isrc/dep/libs
gcc -c -osrc/burn/snd/ay8910.o src/burn/snd/ay8910.c -O2 -DNDEBUG -fPIC -Wno-write-strings -DEXTERNAL_ZLIB -DINCLUDE_7Z_SUPPORT -DUSE_SPEEDHACKS -D__LIBRETRO__ -D__LIBRETRO_OPTIMIZATIONS__ -DWANT_NEOGEOCD   -D__LIBRETRO_OPTIMIZATIONS__ -DFRONTEND_SUPPORTS_RGB565 -Isrc/burner/libretro -Isrc/burn -Isrc/cpu -Isrc/burn/snd -Isrc/burn/devices -Isrc/intf -Isrc/intf/input -Isrc/intf/cd -Isrc/burner -Isrc/cpu -Isrc/cpu/i8039 -Isrc/dep/libs/lib7z -Isrc/burn/drv/capcom -Isrc/burn/drv/dataeast -Isrc/burn/drv/cave -Isrc/burn/drv/neogeo -Isrc/burn/drv/psikyo -Isrc/burn/drv/sega -Isrc/burn/drv/toaplan -Isrc/burn/drv/taito -Isrc/dep/generated -Isrc/burner/libretro/libretro-common/include -Isrc/dep/libs
gcc -c -osrc/burn/snd/fm.o src/burn/snd/fm.c -O2 -DNDEBUG -fPIC -Wno-write-strings -DEXTERNAL_ZLIB -DINCLUDE_7Z_SUPPORT -DUSE_SPEEDHACKS -D__LIBRETRO__ -D__LIBRETRO_OPTIMIZATIONS__ -DWANT_NEOGEOCD   -D__LIBRETRO_OPTIMIZATIONS__ -DFRONTEND_SUPPORTS_RGB565 -Isrc/burner/libretro -Isrc/burn -Isrc/cpu -Isrc/burn/snd -Isrc/burn/devices -Isrc/intf -Isrc/intf/input -Isrc/intf/cd -Isrc/burner -Isrc/cpu -Isrc/cpu/i8039 -Isrc/dep/libs/lib7z -Isrc/burn/drv/capcom -Isrc/burn/drv/dataeast -Isrc/burn/drv/cave -Isrc/burn/drv/neogeo -Isrc/burn/drv/psikyo -Isrc/burn/drv/sega -Isrc/burn/drv/toaplan -Isrc/burn/drv/taito -Isrc/dep/generated -Isrc/burner/libretro/libretro-common/include -Isrc/dep/libs
gcc -c -osrc/burn/snd/fmopl.o src/burn/snd/fmopl.c -O2 -DNDEBUG -fPIC -Wno-write-strings -DEXTERNAL_ZLIB -DINCLUDE_7Z_SUPPORT -DUSE_SPEEDHACKS -D__LIBRETRO__ -D__LIBRETRO_OPTIMIZATIONS__ -DWANT_NEOGEOCD   -D__LIBRETRO_OPTIMIZATIONS__ -DFRONTEND_SUPPORTS_RGB565 -Isrc/burner/libretro -Isrc/burn -Isrc/cpu -Isrc/burn/snd -Isrc/burn/devices -Isrc/intf -Isrc/intf/input -Isrc/intf/cd -Isrc/burner -Isrc/cpu -Isrc/cpu/i8039 -Isrc/dep/libs/lib7z -Isrc/burn/drv/capcom -Isrc/burn/drv/dataeast -Isrc/burn/drv/cave -Isrc/burn/drv/neogeo -Isrc/burn/drv/psikyo -Isrc/burn/drv/sega -Isrc/burn/drv/toaplan -Isrc/burn/drv/taito -Isrc/dep/generated -Isrc/burner/libretro/libretro-common/include -Isrc/dep/libs
In file included from src/burner/unzip.h:54,
                 from src/burner/unzip.c:74:
src/burner/ioapi.h:74:10: fatal error: ints.h: No such file or directory
   74 | #include "ints.h"
      |          ^~~~~~~~
compilation terminated.
make: *** [makefile.libretro:812: src/burner/unzip.o] Error 1
make: *** Waiting for unfinished jobs....
In file included from src/burner/ioapi.c:29:
src/burner/ioapi.h:74:10: fatal error: ints.h: No such file or directory
   74 | #include "ints.h"
      |          ^~~~~~~~
compilation terminated.
make: *** [makefile.libretro:812: src/burner/ioapi.o] Error 1
src/burn/snd/ay8910.c: In function 'AY8910Scan':
src/burn/snd/ay8910.c:806:42: warning: '%d' directive writing between 1 and 11 bytes into a region of size 8 [-Wformat-overflow=]
  806 |                 sprintf(szName, "AY8910 #%d", i);
      |                                          ^~
src/burn/snd/ay8910.c:806:33: note: directive argument in the range [-2147483641, 2147483646]
  806 |                 sprintf(szName, "AY8910 #%d", i);
      |                                 ^~~~~~~~~~~~
In file included from /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h:970,
                 from src/burn/driver.h:8,
                 from src/burn/snd/ay8910.c:13:
In function 'sprintf',
    inlined from 'AY8910Scan' at src/burn/snd/ay8910.c:806:3:
/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h:30:10: note: '__builtin___sprintf_chk' output between 10 and 20 bytes into a destination of size 16
   30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   31 |                                   __glibc_objsize (__s), __fmt,
      |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   32 |                                   __va_arg_pack ());
      |                                   ~~~~~~~~~~~~~~~~~
error: builder for '/nix/store/smwqfrv31jb4dfjanq311hydsmcgigs9-libretro-fbalpha2012-0-unstable-2025-12-12.drv' failed with exit code 2;
       last 25 log lines:
       > In file included from src/burner/ioapi.c:29:
       > src/burner/ioapi.h:74:10: fatal error: ints.h: No such file or directory
       >    74 | #include "ints.h"
       >       |          ^~~~~~~~
       > compilation terminated.
       > make: *** [makefile.libretro:812: src/burner/ioapi.o] Error 1
       > src/burn/snd/ay8910.c: In function 'AY8910Scan':
       > src/burn/snd/ay8910.c:806:42: warning: '%d' directive writing between 1 and 11 bytes into a region of size 8 [-Wformat-overflow=]
       >   806 |                 sprintf(szName, "AY8910 #%d", i);
       >       |                                          ^~
       > src/burn/snd/ay8910.c:806:33: note: directive argument in the range [-2147483641, 2147483646]
       >   806 |                 sprintf(szName, "AY8910 #%d", i);
       >       |                                 ^~~~~~~~~~~~
       > In file included from /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h:970,
       >                  from src/burn/driver.h:8,
       >                  from src/burn/snd/ay8910.c:13:
       > In function 'sprintf',
       >     inlined from 'AY8910Scan' at src/burn/snd/ay8910.c:806:3:
       > /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h:30:10: note: '__builtin___sprintf_chk' output between 10 and 20 bytes into a destination of size 16
       >    30 |   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
       >       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    31 |                                   __glibc_objsize (__s), __fmt,
       >       |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    32 |                                   __va_arg_pack ());
       >       |                                   ~~~~~~~~~~~~~~~~~
       For full logs, run:
         nix log /nix/store/smwqfrv31jb4dfjanq311hydsmcgigs9-libretro-fbalpha2012-0-unstable-2025-12-12.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05pre964859.b40629efe5d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/guyc/.config/nix/nix.conf:/nix/store/6w9hbvrccs1h43k7rmnlvqx1p3v6pw57-kglobalacceld-6.6.3/etc/xdg/nix/nix.conf:/home/guyc/.config/kdedefaults/nix/nix.conf:/nix/store/mw5bz12sfls0f63ra74ij3b8w5lvl954-plasma-workspace-6.6.3/etc/xdg/nix/nix.conf:/nix/store/qrw4yjb7king22w52ivrjaa5d1vkx9zc-baloo-6.24.0/etc/xdg/nix/nix.conf:/home/guyc/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/guyc/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/guyc/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/guyc/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/guyc/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/x85phs4q3mz781kfra3vb5k1kdrhvyj7-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



### Notify maintainers

@aanderse @thiagokokada 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/502803
