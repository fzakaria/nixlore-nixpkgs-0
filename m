From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: librewolf-unwrapped
Date: Fri, 17 Oct 2025 23:15:39 +0000
Message-ID: <453069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453069
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A librewolf`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/310201565

### Relevant log output

```console
applying LibreWolf patch: patches/allow-JXL-in-non-nightly-browser.patch
patching file toolkit/moz.configure
Hunk #1 succeeded at 931 (offset 228 lines).
applying LibreWolf patch: patches/allow-ubo-private-mode.patch
patching file toolkit/components/extensions/Extension.sys.mjs
Hunk #1 succeeded at 4305 (offset 316 lines).
...skipping...
1 warning generated.
make[3]: Leaving directory '/build/firefox-144.0/objdir/xpcom/build'
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o gfxXlibSurface.o -c -flto -I/build/firefox-144.0/objdir/dist>
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o Unified_cpp_gfx_thebes0.o -c -flto -I/build/firefox-144.0/ob>
make[3]: Leaving directory '/build/firefox-144.0/objdir/extensions/spellcheck/hunspell/glue'
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o Unified_cpp_gfx_thebes1.o -c -flto -I/build/firefox-144.0/ob>
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o Unified_cpp_gfx_thebes2.o -c -flto -I/build/firefox-144.0/ob>
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/liblgplli>
chmod +x ../../../dist/bin/liblgpllibs.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/config/external/lgpllibs'
make[3]: Leaving directory '/build/firefox-144.0/objdir/parser/htmlparser'
make[3]: Leaving directory '/build/firefox-144.0/objdir/dom/base'
warning: rlbox.wasm.c: function control flow change detected (hash mismatch) w2c_rlbox_AffixMgr0x3A0x3Aaffix_check_morph0x28char0x20const0x2>
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozinf>
chmod +x ../../../dist/bin/libmozinference.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/config/external/mozinference'
warning: Unified_cpp_gfx_thebes1.cpp: function control flow change detected (hash mismatch) _ZN17gfxGraphiteShaper8ShutdownEv Hash = 7422614>
1 warning generated.
make[3]: Leaving directory '/build/firefox-144.0/objdir/gfx/thebes'
1 warning generated.
make[3]: Leaving directory '/build/firefox-144.0/objdir/security/rlbox'
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libgkcode>
chmod +x ../../../dist/bin/libgkcodecs.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/config/external/gkcodecs'
make[3]: Entering directory '/build/firefox-144.0/objdir/toolkit/library/build'
toolkit/library/build/libxul.so
rm -f ../../../dist/bin/libxul.so
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong >
make[3]: Entering directory '/build/firefox-144.0/objdir/media/ffvpx/libavutil'
media/ffvpx/libavutil/libmozavutil.so
rm -f ../../../dist/bin/libmozavutil.so
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -f>
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavu>
chmod +x ../../../dist/bin/libmozavutil.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/media/ffvpx/libavutil'
make[3]: Entering directory '/build/firefox-144.0/objdir/media/ffvpx/libavcodec'
media/ffvpx/libavcodec/libmozavcodec.so
rm -f ../../../dist/bin/libmozavcodec.so
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong >
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavc>
chmod +x ../../../dist/bin/libmozavcodec.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/media/ffvpx/libavcodec'
/nix/store/8hszr0d18dbsqmg12lbpqa4fi19l0shq-llvm-binutils-wrapper-21.1.1/bin/ld.lld: line 273: 74273 Killed                     /nix/store/4>
clang++: error: linker command failed with exit code 137 (use -v to see invocation)
make[3]: *** [/build/firefox-144.0/config/rules.mk:533: ../../../dist/bin/libxul.so] Error 1
make[3]: Leaving directory '/build/firefox-144.0/objdir/toolkit/library/build'
make[2]: *** [/build/firefox-144.0/config/recurse.mk:72: toolkit/library/build/target] Error 2
make[2]: Leaving directory '/build/firefox-144.0/objdir'
make[1]: *** [/build/firefox-144.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-144.0/objdir'
make: *** [/build/firefox-144.0/config/rules.mk:359: default] Error 2
[yiyu@galago:~]$ nix log /nix/store/ai0n9apv3zin5c6a29hf7navm1c2rmnw-librewolf-unwrapped-144.0-1.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ai0n9apv3zin5c6a29hf7navm1c2rmnw-librewolf-unwrapped-144.0-1.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pnbqdbyh4l519ciq7vb2fd524lcxcvkr-firefox-144.0.source.tar.xz
source root is firefox-144.0
separate-debug-info: recording checksum of source files for debug support...
setting SOURCE_DATE_EPOCH to timestamp 1760028624 of file "firefox-144.0/sourcestamp.txt"
unpackPhase completed in 35 seconds
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/6wvil3qy7wxwpqlgdqrmhmvgndsdzdn5-136-no-buildconfig.patch
patching file docshell/base/nsAboutRedirector.cpp
patching file toolkit/content/jar.mn
Hunk #1 succeeded at 45 with fuzz 1 (offset 5 lines).
applying patch /nix/store/ylffqjnhx7drx9zlh6sxh85j7xngbgbk-133-env-var-for-system-dir.patch
patching file toolkit/xre/nsXREDirProvider.cpp
Hunk #2 succeeded at 299 (offset 1 line).
applying patch /nix/store/bivncbsaymxr5wybfpymqmdbi94181zr-142-relax-apple-sdk.patch
patching file build/moz.configure/toolchain.configure
applying patch /nix/store/5xw53lcdbsrp911mh7y9pi6rv337v3hl-source/patches/pref-pane/pref-pane-small.patch
patching file browser/components/preferences/jar.mn
patching file browser/components/preferences/preferences.js
Hunk #2 succeeded at 196 (offset -1 lines).
patching file browser/components/preferences/preferences.xhtml
Hunk #1 succeeded at 42 with fuzz 2.
Hunk #2 succeeded at 149 (offset 1 line).
Hunk #3 succeeded at 254 (offset 1 line).
patching file browser/themes/shared/jar.inc.mn
Hunk #1 succeeded at 130 (offset 16 lines).
Hunk #2 succeeded at 149 (offset 17 lines).
patching file browser/themes/shared/preferences/preferences.css
Hunk #1 succeeded at 227 (offset 4 lines).
patching script interpreter paths in mach build
mach: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bin/python3"
build/vs/generate_yaml.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-pytho>
build/cargo-linker: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13>
build/pgo/profileserver.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3>
build/build-clang/build-clang.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-py>
build/macosx/xcrun: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
build/package/mac_osx/make-diskimage: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.>
build/package/mac_osx/unpack-diskimage: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bas>
build/cargo-host-linker: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
build/checksums.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/bi>
build/unix/build-hfsplus/build-hfsplus.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92->
build/unix/build-gcc/build-gcc.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3>
build/unix/build-binutils/build-binutils.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili9>
build/unix/print-non-newline.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/b>
build/autoconf/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/sh"
build/autoconf/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/>
build/clang-plugin/import_mozilla_checks.py: interpreter directive changed from "#!/usr/bin/python3" to "/nix/store/62fdlzq1x1ak2lsxp4ij7ip5>
applying LibreWolf patch: patches/allow-JXL-in-non-nightly-browser.patch
patching file toolkit/moz.configure
Hunk #1 succeeded at 931 (offset 228 lines).
applying LibreWolf patch: patches/allow-ubo-private-mode.patch
patching file toolkit/components/extensions/Extension.sys.mjs
...skipping...
1 warning generated.
make[3]: Leaving directory '/build/firefox-144.0/objdir/xpcom/build'
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o gfxXlibSurface.o -c -flto -I/build/firefox-144.0/objdir/dist>
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o Unified_cpp_gfx_thebes0.o -c -flto -I/build/firefox-144.0/ob>
make[3]: Leaving directory '/build/firefox-144.0/objdir/extensions/spellcheck/hunspell/glue'
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o Unified_cpp_gfx_thebes1.o -c -flto -I/build/firefox-144.0/ob>
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -o Unified_cpp_gfx_thebes2.o -c -flto -I/build/firefox-144.0/ob>
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/liblgplli>
chmod +x ../../../dist/bin/liblgpllibs.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/config/external/lgpllibs'
make[3]: Leaving directory '/build/firefox-144.0/objdir/parser/htmlparser'
make[3]: Leaving directory '/build/firefox-144.0/objdir/dom/base'
warning: rlbox.wasm.c: function control flow change detected (hash mismatch) w2c_rlbox_AffixMgr0x3A0x3Aaffix_check_morph0x28char0x20const0x2>
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozinf>
chmod +x ../../../dist/bin/libmozinference.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/config/external/mozinference'
warning: Unified_cpp_gfx_thebes1.cpp: function control flow change detected (hash mismatch) _ZN17gfxGraphiteShaper8ShutdownEv Hash = 7422614>
1 warning generated.
make[3]: Leaving directory '/build/firefox-144.0/objdir/gfx/thebes'
1 warning generated.
make[3]: Leaving directory '/build/firefox-144.0/objdir/security/rlbox'
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libgkcode>
chmod +x ../../../dist/bin/libgkcodecs.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/config/external/gkcodecs'
make[3]: Entering directory '/build/firefox-144.0/objdir/toolkit/library/build'
toolkit/library/build/libxul.so
rm -f ../../../dist/bin/libxul.so
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong >
make[3]: Entering directory '/build/firefox-144.0/objdir/media/ffvpx/libavutil'
media/ffvpx/libavutil/libmozavutil.so
rm -f ../../../dist/bin/libmozavutil.so
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -f>
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavu>
chmod +x ../../../dist/bin/libmozavutil.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/media/ffvpx/libavutil'
make[3]: Entering directory '/build/firefox-144.0/objdir/media/ffvpx/libavcodec'
media/ffvpx/libavcodec/libmozavcodec.so
rm -f ../../../dist/bin/libmozavcodec.so
/nix/store/063swhz18h17napkacr3qrrziiv477dz-clang-wrapper-21.1.1/bin/clang++ -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong >
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]
/build/mozbuild/srcdirs/firefox-144.0-865a48bb9bc9/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavc>
chmod +x ../../../dist/bin/libmozavcodec.so
make[3]: Leaving directory '/build/firefox-144.0/objdir/media/ffvpx/libavcodec'
/nix/store/8hszr0d18dbsqmg12lbpqa4fi19l0shq-llvm-binutils-wrapper-21.1.1/bin/ld.lld: line 273: 74273 Killed                     /nix/store/4>
clang++: error: linker command failed with exit code 137 (use -v to see invocation)
make[3]: *** [/build/firefox-144.0/config/rules.mk:533: ../../../dist/bin/libxul.so] Error 1
make[3]: Leaving directory '/build/firefox-144.0/objdir/toolkit/library/build'
make[2]: *** [/build/firefox-144.0/config/recurse.mk:72: toolkit/library/build/target] Error 2
make[2]: Leaving directory '/build/firefox-144.0/objdir'
make[1]: *** [/build/firefox-144.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-144.0/objdir'
make: *** [/build/firefox-144.0/config/rules.mk:359: default] Error 2
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251014.6fd49fb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yiyu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/yiyu/.guix-home/profile/etc/xdg/nix/nix.conf:/home/yiyu/.guix-profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yiyu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yiyu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxl9ivn2v7xcrzlf4j036fl6av34zwv9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/pa7fjq85pkbazyggyvrms4bc361z7znd-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453069
