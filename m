From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.xpadneo: 0.9.8 -> 0.10.0 -> 0.10.1
Date: Tue, 31 Mar 2026 16:20:16 +0000
Message-ID: <497943.c4163840717@nixpkgs.nixlore.dev>
In-Reply-To: <497943@nixpkgs.nixlore.dev>
References: <497943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497943#issuecomment-4163840717
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497943`
Commit: [`80282d4d96de0fe553192ba87c0926060cf5e8cc`](https://github.com/NixOS/nixpkgs/commit/80282d4d96de0fe553192ba87c0926060cf5e8cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80282d4d96de0fe553192ba87c0926060cf5e8cc..pull/497943/head))
Merge: [`ea8908054b57ee33f96e4bcfb70293615ac198aa`](https://github.com/NixOS/nixpkgs/commit/ea8908054b57ee33f96e4bcfb70293615ac198aa)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23807677221

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.xpadneo
- linuxKernel.packages.linux_5_15.xpadneo

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_1.xpadneo
- linuxKernel.packages.linux_6_12.xpadneo
- linuxKernel.packages.linux_hardened.xpadneo (linuxKernel.packages.linux_6_12_hardened.xpadneo)
- linuxPackages.xpadneo (linuxKernel.packages.linux_6_18.xpadneo)
- linuxPackages_latest.xpadneo (linuxKernel.packages.linux_6_19.xpadneo)
- linuxKernel.packages.linux_6_6.xpadneo
- linuxPackages_xanmod.xpadneo (linuxKernel.packages.linux_xanmod.xpadneo)
- linuxPackages_xanmod_latest.xpadneo (linuxKernel.packages.linux_xanmod_latest.xpadneo, linuxPackages_xanmod_stable.xpadneo)
- linuxPackages_zen.xpadneo (linuxKernel.packages.linux_zen.xpadneo)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.xpadneo
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash CC=/nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/bin/gcc LD=/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld AR=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/strip OBJCOPY=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/build -C /nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/build M=\$\(sourceRoot\) VERSION=0.10.1 modules
make: Entering directory &#x27;/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/build&#x27;
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/consumer.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/core.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/debug.o
/build/source/hid-xpadneo/src/xpadneo/debug.c: In function &#x27;xpadneo_debug_descriptor&#x27;:
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  149 |                 for (int i = 0; i &lt; ARRAY_SIZE(known_checksums); i++) {
      |                 ^~~
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
make[2]: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/hid-xpadneo/src/xpadneo/debug.o] Error 1
make[1]: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/hid-xpadneo/src] Error 2
make: *** [/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:192: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/3bbgjnq4mzv91ppf38daj8jf2lgzbsz4-linux-5.10.252-dev/lib/modules/5.10.252/build&#x27;</pre>

linuxKernel.packages.linux_5_15.xpadneo
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash CC=/nix/store/lvwga6ivl1d4lnw0zis9ajs0rqx9gp4i-gcc-15.2.0/bin/gcc LD=/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld AR=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/strip OBJCOPY=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/hb2bs5fg5wkm04x565737qd5nh2hy5nk-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/x7ikkplbrv5dlihy1bqq32gp6lilkval-binutils-wrapper-2.44/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/build -C /nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/build M=\$\(sourceRoot\) VERSION=0.10.1 modules
make: Entering directory &#x27;/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/build&#x27;
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/consumer.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/core.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/debug.o
/build/source/hid-xpadneo/src/xpadneo/debug.c: In function &#x27;xpadneo_debug_descriptor&#x27;:
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  149 |                 for (int i = 0; i &lt; ARRAY_SIZE(known_checksums); i++) {
      |                 ^~~
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
make[1]: *** [/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/hid-xpadneo/src/xpadneo/debug.o] Error 1
make: *** [/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/hid-xpadneo/src] Error 2
make: Leaving directory &#x27;/nix/store/7l9i2ykrqqidbkdkbf713r69gjbglijz-linux-5.15.202-dev/lib/modules/5.15.202/build&#x27;</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.xpadneo
- linuxKernel.packages.linux_5_15.xpadneo

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_6_1.xpadneo
- linuxKernel.packages.linux_6_12.xpadneo
- linuxKernel.packages.linux_hardened.xpadneo (linuxKernel.packages.linux_6_12_hardened.xpadneo)
- linuxPackages.xpadneo (linuxKernel.packages.linux_6_18.xpadneo)
- linuxPackages_latest.xpadneo (linuxKernel.packages.linux_6_19.xpadneo)
- linuxKernel.packages.linux_6_6.xpadneo

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.xpadneo
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash CC=/nix/store/ss8q6dq4j6wq2nx1sja1w76xh36jdpnf-gcc-15.2.0/bin/gcc LD=/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld AR=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/strip OBJCOPY=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/l55jb1md1wniv3y2lxk3ygd3picxy6df-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/l55jb1md1wniv3y2lxk3ygd3picxy6df-binutils-wrapper-2.44/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/build -C /nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/build M=\$\(sourceRoot\) VERSION=0.10.1 modules
make: Entering directory &#x27;/nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/build&#x27;
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/consumer.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/core.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/debug.o
/build/source/hid-xpadneo/src/xpadneo/debug.c: In function &#x27;xpadneo_debug_descriptor&#x27;:
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  149 |                 for (int i = 0; i &lt; ARRAY_SIZE(known_checksums); i++) {
      |                 ^~~
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
make[2]: *** [/nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/source/scripts/Makefile.build:286: /build/source/hid-xpadneo/src/xpadneo/debug.o] Error 1
make[1]: *** [/nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:1853: /build/source/hid-xpadneo/src] Error 2
make: *** [/nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/source/Makefile:192: __sub-make] Error 2
make: Leaving directory &#x27;/nix/store/mi1dyllpyc4h03h32100nba0l8dhinkf-linux-5.10.252-dev/lib/modules/5.10.252/build&#x27;</pre>

linuxKernel.packages.linux_5_15.xpadneo
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/j927vicadxxmqjhkfkc2zcx7bhdyc7iw-bash-5.3p9/bin/bash CC=/nix/store/ss8q6dq4j6wq2nx1sja1w76xh36jdpnf-gcc-15.2.0/bin/gcc LD=/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/ld AR=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/ar NM=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/nm STRIP=/nix/store/k1dwi3mlxm3vd32r4zg7qj9yi8d4symx-binutils-2.44/bin/strip OBJCOPY=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/objcopy OBJDUMP=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/objdump READELF=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/readelf HOSTCC=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc HOSTCXX=/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/c++ HOSTAR=/nix/store/l55jb1md1wniv3y2lxk3ygd3picxy6df-binutils-wrapper-2.44/bin/ar HOSTLD=/nix/store/l55jb1md1wniv3y2lxk3ygd3picxy6df-binutils-wrapper-2.44/bin/ld ARCH=arm64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/da4gbjra2sbksh16n4r3l6cb2gv8i4ba-linux-5.15.202-dev/lib/modules/5.15.202/build -C /nix/store/da4gbjra2sbksh16n4r3l6cb2gv8i4ba-linux-5.15.202-dev/lib/modules/5.15.202/build M=\$\(sourceRoot\) VERSION=0.10.1 modules
make: Entering directory &#x27;/nix/store/da4gbjra2sbksh16n4r3l6cb2gv8i4ba-linux-5.15.202-dev/lib/modules/5.15.202/build&#x27;
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/consumer.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/core.o
  CC [M]  /build/source/hid-xpadneo/src/xpadneo/debug.o
/build/source/hid-xpadneo/src/xpadneo/debug.c: In function &#x27;xpadneo_debug_descriptor&#x27;:
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: error: &#x27;for&#x27; loop initial declarations are only allowed in C99 or C11 mode
  149 |                 for (int i = 0; i &lt; ARRAY_SIZE(known_checksums); i++) {
      |                 ^~~
/build/source/hid-xpadneo/src/xpadneo/debug.c:149:17: note: use option &#x27;-std=c99&#x27;, &#x27;-std=gnu99&#x27;, &#x27;-std=c11&#x27; or &#x27;-std=gnu11&#x27; to compile your code
make[1]: *** [/nix/store/da4gbjra2sbksh16n4r3l6cb2gv8i4ba-linux-5.15.202-dev/lib/modules/5.15.202/source/scripts/Makefile.build:289: /build/source/hid-xpadneo/src/xpadneo/debug.o] Error 1
make: *** [/nix/store/da4gbjra2sbksh16n4r3l6cb2gv8i4ba-linux-5.15.202-dev/lib/modules/5.15.202/source/Makefile:1924: /build/source/hid-xpadneo/src] Error 2
make: Leaving directory &#x27;/nix/store/da4gbjra2sbksh16n4r3l6cb2gv8i4ba-linux-5.15.202-dev/lib/modules/5.15.202/build&#x27;</pre>
