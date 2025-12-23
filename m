From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: use setupHook attribute on zig derivation
Date: Tue, 23 Dec 2025 17:34:41 +0000
Message-ID: <473413.c3687441545@nixpkgs.nixlore.dev>
In-Reply-To: <473413@nixpkgs.nixlore.dev>
References: <473413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473413#issuecomment-3687441545
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473413`
Commit: `2be232bc5a12f1e00c8909e742720efcab38b35e`

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- cargo-lambda
- dt
- hevi
- poop
- tuatara
- wayprompt
- zig_0_13
- zig_0_13.doc
- zigimports
- ztags

  :white_check_mark: 46 packages built:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- blackshades
- bork
- cargo-zigbuild
- creek
- findup
- flow-control
- ghostty
- ghostty.man
- ghostty.shell_integration
- ghostty.terminfo
- ghostty.vim
- glsl_analyzer
- linuxwave
- lsr
- ly
- mepo
- minizign
- ncdu
- nixpkgs-manual
- odiff
- outfieldr
- owi
- pkgsArocc.stdenv
- pkgsZig.stdenv
- river-bedload
- river-classic
- river-classic.man
- river-ultitile
- rivercarro
- superhtml
- waylock
- zf
- zig (zig_0_15)
- zig-zlint
- zig.doc (zig_0_15.doc)
- zigStdenv
- zig_0_14
- zig_0_14.doc
- zigfetch
- zls (zls_0_15)
- zls_0_14
- zon2nix
- zsnow

---

Error logs: `aarch64-linux`

zig_0_13
<pre>[17/19] Building C object CMakeFiles/zig2.dir/zig2.c.o
In file included from /nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/limits.h:26,
                 from /nix/store/35f3jqq1xw3lk9cpg7sb99nbrbgxd9ag-gcc-14.3.0/lib/gcc/aarch64-unknown-linux-gnu/14.3.0/include/limits.h:210,
                 from /nix/store/35f3jqq1xw3lk9cpg7sb99nbrbgxd9ag-gcc-14.3.0/lib/gcc/aarch64-unknown-linux-gnu/14.3.0/include/syslimits.h:7,
                 from /nix/store/35f3jqq1xw3lk9cpg7sb99nbrbgxd9ag-gcc-14.3.0/lib/gcc/aarch64-unknown-linux-gnu/14.3.0/include/limits.h:34,
                 from /build/source/stage1/zig.h:7,
                 from /build/source/build/zig2.c:2:
/nix/store/jkqdwnd0ifr3fkjif3lz003an2fhbh17-glibc-2.40-66-dev/include/features.h:422:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[18/19] Linking CXX executable zig2
[19/19] Building stage3
FAILED: [code=1] stage3/bin/zig /build/source/build/stage3/bin/zig
cd /build/source &amp;&amp; /build/source/build/zig2 build --prefix /build/source/build/stage3 --zig-lib-dir /build/source/lib -Dversion-string=0.13.0 -Dtarget=native -Dcpu=baseline -Denable-llvm -Dconfig_h=/build/source/build/config.h -Dno-langref -Dstd-docs=false -Doptimize=ReleaseFast -Dstrip
thread 502 panic: reached unreachable code
Panicked during a panic. Aborting.
error: the following build command crashed:
/build/source/.zig-cache/o/b9b398a11e453a52970dc1a24f282981/build /build/source/build/zig2 /build/source /build/source/.zig-cache /build/zig-cache --seed 0xd9349cd0 -Z00318b9f28f4b045 --prefix /build/source/build/stage3 --zig-lib-dir /build/source/lib -Dversion-string=0.13.0 -Dtarget=native -Dcpu=baseline -Denable-llvm -Dconfig_h=/build/source/build/config.h -Dno-langref -Dstd-docs=false -Doptimize=ReleaseFast -Dstrip
ninja: build stopped: subcommand failed.</pre>
