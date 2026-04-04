From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: devenv
Date: Sat, 04 Apr 2026 06:56:34 +0000
Message-ID: <506520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506520
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

`master`

### Steps to reproduce

`$ nix-build -A devenv`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325315343

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/ccsb5xyihjf7b377k5rzkqc16qc6pqd1-source
source root is source/./src/libcmd
separate-debug-info: recording checksum of source files for debug support...
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32 --libdir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/lib --libexecdir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/libexec --bindir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/bin --sbindir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/sbin --includedir=/nix/store/3rxklm79v3qdkxsdgak8dpc9xan6mgic-nix-cmd-2.32-dev/include --mandir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/share/man --infodir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/share/info --localedir=/nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=release -Dmarkdown=enabled -Dreadline-flavor=editline -Db_lto=true
[1mThe Meson build system[0m
Version: 1.10.1
Source dir: [1m/build/source/src/libcmd[0m
Build dir: [1m/build/source/src/libcmd/build[0m
Build type: [1mnative build[0m
Project name: [1mnix-cmd[0m
Project version: [1m2.32[0m
C++ compiler for the host machine: [1mg++[0m (gcc 15.2.0 "g++ (GCC) 15.2.0")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.44
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/d0immrndpxnhx32vcfbxngmnf7hmqyc3-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mnix-util[0m found: [1;32mYES[0m [36m2.32[0m
Run-time dependency [1mnix-store[0m found: [1;32mYES[0m [36m2.32[0m
Run-time dependency [1mnix-fetchers[0m found: [1;32mYES[0m [36m2.32[0m
Run-time dependency [1mnix-expr[0m found: [1;32mYES[0m [36m2.32[0m
Run-time dependency [1mnix-flake[0m found: [1;32mYES[0m [36m2.32[0m
Run-time dependency [1mnix-main[0m found: [1;32mYES[0m [36m2.32[0m
Run-time dependency [1mnlohmann_json[0m found: [1;32mYES[0m [36m3.12.0[0m
Run-time dependency [1mlowdown[0m found: [1;32mYES[0m [36m3.0.1[0m
Run-time dependency [1mlibeditline[0m found: [1;32mYES[0m [36m1.17.2-pre[0m
Configuring [1mcmd-config-private.hh[0m using configuration
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Checking if "[1mlinker can wrap __assert_fail[0m" links: [1;32mYES[0m 
Found pkg-config: [1;32mYES[0m [1m(/nix/store/d0immrndpxnhx32vcfbxngmnf7hmqyc3-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Build targets in project: [1m1[0m

nix-cmd [36m2.32[0m

  [1mUser defined options[0m
    auto_features  : enabled
    b_lto          : true
    bindir         : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/bin
    buildtype      : release
    includedir     : /nix/store/3rxklm79v3qdkxsdgak8dpc9xan6mgic-nix-cmd-2.32-dev/include
    infodir        : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/share/info
    libdir         : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/lib
    libexecdir     : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/libexec
    localedir      : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/share/locale
    mandir         : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/share/man
    markdown       : enabled
    prefix         : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32
    readline-flavor: editline
    sbindir        : /nix/store/zyvjc47yjs3s23wzwrrj6ccxiafaa0b0-nix-cmd-2.32/sbin
    wrap_mode      : nodownload

Found ninja-1.13.2 at /nix/store/dfcn9xjmbsf8hlj2l2vfrl67d84ylczf-ninja-1.13.2/bin/ninja
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20
[1/17] Compiling C++ object libnixcmd.so.2.32.p/network-proxy.cc.o
[2/17] Compiling C++ object libnixcmd.so.2.32.p/markdown.cc.o
FAILED: [code=1] libnixcmd.so.2.32.p/markdown.cc.o 
g++ -Ilibnixcmd.so.2.32.p -I. -I.. -Iinclude -I../include -I/nix/store/5zkhahirxhl3qmnphbh4m72i5762al9y-nix-util-2.32-dev/include -I/nix/store/bv7640zwlz8zqzw2np01pqvawmr5ww29-libarchive-3.8.4-dev/include -I/nix/store/rqg2jwmhpjymiphv9g4xzfmr6zw0qlrm-nlohmann_json-3.12.0/include -I/nix/store/d9gw2pf81adn2y2vrsn2g6awpckqggjv-nix-store-2.32-dev/include -I/nix/store/6n6vrydxxzsqg8yv08ydnwqmlnl9vwx5-nix-fetchers-2.32-dev/include -I/nix/store/vm33bfgn2xn69chdc63mg1z5yc88mdhg-nix-expr-2.32-dev/include -I/nix/store/ddaw5i246m36q8vc29zgw9xb873658kl-boehm-gc-8.2.12-dev/include -I/nix/store/1dnw97sxkyls23zvggplp5mspc3hdx99-nix-flake-2.32-dev/include -I/nix/store/gcsjd9v47icpylkdgaqywxya9rkb4gvq-nix-main-2.32-dev/include -I/nix/store/zhzchilxxrlj084rxbi3iin7pf2j6mzg-lowdown-3.0.1-dev/include -I/nix/store/3x5yjwvvwqsgbwrxk568dp4d9fqh67wy-editline-1.17.1-unstable-2025-05-24-dev/include -flto=auto -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=c++23 -O3 -Wdeprecated-copy -Werror=suggest-override -Werror=switch -Werror=switch-enum -Werror=undef -Werror=unused-result -Werror=sign-compare -Wignored-qualifiers -Wimplicit-fallthrough -Wno-deprecated-declarations -fno-semantic-interposition -Wl,-Bsymbolic-functions -fPIC -pthread -std=c++23 -std=c++23 -std=c++23 -std=c++23 -std=c++23 -std=c++23 -MD -MQ libnixcmd.so.2.32.p/markdown.cc.o -MF libnixcmd.so.2.32.p/markdown.cc.o.d -o libnixcmd.so.2.32.p/markdown.cc.o -c ../markdown.cc
../markdown.cc: In function 'std::string nix::doRenderMarkdownToTerminal(std::string_view)':
../markdown.cc:42:13: error: 'LOWDOWN_TERM_NORELLINK' was not declared in this scope; did you mean 'LOWDOWN_NORELLINK'?
   42 |             LOWDOWN_TERM_NORELLINK // To render full links while skipping relative ones
      |             ^~~~~~~~~~~~~~~~~~~~~~
      |             LOWDOWN_NORELLINK
[3/17] Compiling C++ object libnixcmd.so.2.32.p/nix-meson-build-support_common_assert-fail_wrap-assert-fail.cc.o
[4/17] Compiling C++ object libnixcmd.so.2.32.p/misc-store-flags.cc.o
[5/17] Compiling C++ object libnixcmd.so.2.32.p/command-installable-value.cc.o
[6/17] Compiling C++ object libnixcmd.so.2.32.p/editor-for.cc.o
[7/17] Compiling C++ object libnixcmd.so.2.32.p/installable-derived-path.cc.o
[8/17] Compiling C++ object libnixcmd.so.2.32.p/built-path.cc.o
[9/17] Compiling C++ object libnixcmd.so.2.32.p/repl-interacter.cc.o
[10/17] Compiling C++ object libnixcmd.so.2.32.p/installable-value.cc.o
[11/17] Compiling C++ object libnixcmd.so.2.32.p/common-eval-args.cc.o
[12/17] Compiling C++ object libnixcmd.so.2.32.p/command.cc.o
[13/17] Compiling C++ object libnixcmd.so.2.32.p/installable-attr-path.cc.o
[14/17] Compiling C++ object libnixcmd.so.2.32.p/installable-flake.cc.o
[15/17] Compiling C++ object libnixcmd.so.2.32.p/installables.cc.o
[16/17] Compiling C++ object libnixcmd.so.2.32.p/repl.cc.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.0-rc5, NixOS, 26.05 (Yarara), 26.05.20260402.58b0066`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yiyu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/yiyu/.guix-home/profile/etc/xdg/nix/nix.conf:/home/yiyu/.guix-profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yiyu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yiyu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/yhxr3nnfw197ghny11zj96d2yysdxc6p-lix-2.94.1/share`
 - nixpkgs: `/nix/store/15z6z01v3i9973dmxsx0cn71dph3yv6d-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/506520
