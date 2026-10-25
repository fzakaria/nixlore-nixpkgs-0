From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: remove unused LLVM and Clang references from closure
Date: Sun, 25 Oct 2026 12:35:12 +0000
Message-ID: <578101.c6397703928@nixpkgs.nixlore.dev>
In-Reply-To: <578101@nixpkgs.nixlore.dev>
References: <578101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578101#issuecomment-6397703928
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578101`
Commit: `044898625d342b2ed850f3126f4fa83d6211b1c8`

---
### `aarch64-linux`

  ❌ 6 packages failed to build:

- tuatara
- zig_0_13
- river-bedload
- zsnow
- waylock
- wayprompt

  ✅ 69 packages built:

- anyzig
- aroccPackages.latest-unwrapped
- arocc (aroccPackages.latest)
- aroccStdenv
- linuxwave
- odiff
- ncdu
- fast-cli-zig
- flow-control
- findup
- glsl_analyzer
- poop
- dt
- outfieldr
- lsr
- hevi
- pkgsZig.stdenv
- bork
- pkgsArocc.stdenv
- rad-key
- minizign
- herdr
- superhtml
- cargo-zigbuild
- libghostty-vt
- zig (zig_0_17)
- zig-zlint
- zf
- kiesel
- zig_0_15
- zig_0_14
- zig_0_16
- zigdoc
- zigimports
- ziglint
- turbo-unwrapped
- turbo
- zigfetch
- zls_0_15
- zls (zls_0_17)
- cargo-lambda
- zls_0_16
- zigStdenv
- ztags
- zigscient
- zls_0_14
- oxwm
- ly
- vimPlugins.fff-nvim
- zmx
- creek
- fancy-cat
- owi
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- attyx
- zon2nix
- perses
- blackshades
- river-ultitile
- river-classic
- rivercarro
- river
- mepo
- ghostty
- agentaps
- pkl-lsp
- devenv
- gitbutler

---

Error logs: `aarch64-linux`

zig_0_13
<pre>[17/19] Building C object CMakeFiles/zig2.dir/zig2.c.o
In file included from /nix/store/2gh2kjj22acjw1354if79dgr6l73y3sl-glibc-2.44-57-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/2gh2kjj22acjw1354if79dgr6l73y3sl-glibc-2.44-57-dev/include/limits.h:26,
                 from /nix/store/812525ks0y12m1nzrxwlrnq945skg7ll-gcc-16.2.0/lib/gcc/aarch64-unknown-linux-gnu/16.2.0/include/limits.h:212,
                 from /nix/store/812525ks0y12m1nzrxwlrnq945skg7ll-gcc-16.2.0/lib/gcc/aarch64-unknown-linux-gnu/16.2.0/include/syslimits.h:9,
                 from /nix/store/812525ks0y12m1nzrxwlrnq945skg7ll-gcc-16.2.0/lib/gcc/aarch64-unknown-linux-gnu/16.2.0/include/limits.h:34,
                 from /build/source/stage1/zig.h:7,
                 from /build/source/build/zig2.c:2:
/nix/store/2gh2kjj22acjw1354if79dgr6l73y3sl-glibc-2.44-57-dev/include/features.h:451:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  451 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[18/19] Linking CXX executable zig2
[19/19] Building stage3
FAILED: [code=1] stage3/bin/zig /build/source/build/stage3/bin/zig
cd /build/source &amp;&amp; /build/source/build/zig2 build --prefix /build/source/build/stage3 --zig-lib-dir /build/source/lib -Dversion-string=0.13.0 -Dtarget=native -Dcpu=baseline -Denable-llvm -Dconfig_h=/build/source/build/config.h -Dno-langref -Dstd-docs=false -Doptimize=ReleaseFast -Dstrip
thread 741 panic: reached unreachable code
Panicked during a panic. Aborting.
error: the following build command crashed:
/build/source/.zig-cache/o/877325849e7aecdfd9c4dedf07de7380/build /build/source/build/zig2 /build/source /build/source/.zig-cache /build/zig-cache --seed 0xed479cea -Z220363a884babf7d --prefix /build/source/build/stage3 --zig-lib-dir /build/source/lib -Dversion-string=0.13.0 -Dtarget=native -Dcpu=baseline -Denable-llvm -Dconfig_h=/build/source/build/config.h -Dno-langref -Dstd-docs=false -Doptimize=ReleaseFast -Dstrip
ninja: build stopped: subcommand failed.</pre>

river-bedload
<pre>/nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/bin/zig build-exe -I/nix/store/xka1sawfj9j21mpbwfcnah5cvz84jprs-wayland-1.26.0-dev/include -L/nix/store/jpv42lflq99gdd8z2mc8jqxlgysd9xci-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/c641a50823c46794c66f0cd8d0409bb9/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name river-bedload --zig-lib-dir /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/lib/zig/ -fno-PIE --listen=-
install
+- install river-bedload
   +- compile exe river-bedload ReleaseSafe native-native 2 errors
.zig-cache/o/c641a50823c46794c66f0cd8d0409bb9/wayland.zig:2407:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/c641a50823c46794c66f0cd8d0409bb9/wayland.zig:2481:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/bin/zig build-exe -I/nix/store/xka1sawfj9j21mpbwfcnah5cvz84jprs-wayland-1.26.0-dev/include -L/nix/store/jpv42lflq99gdd8z2mc8jqxlgysd9xci-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/c641a50823c46794c66f0cd8d0409bb9/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name river-bedload --zig-lib-dir /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/lib/zig/ -fno-PIE --listen=-

Build Summary: 5/8 steps succeeded; 1 failed
install transitive failure
+- install river-bedload transitive failure
   +- compile exe river-bedload ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/2b50f5070698a34b84274e00b05d6a0b/build /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/bin/zig /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/lib/zig /build/source .zig-cache /build/.zig-global-cache --seed 0xbea0d7d4 -Z006b7b6a5a9caeea -j128 --system -Dcpu=baseline --release=safe --verbose</pre>

zsnow
<pre>/nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/bin/zig build-exe -I/nix/store/xka1sawfj9j21mpbwfcnah5cvz84jprs-wayland-1.26.0-dev/include -L/nix/store/jpv42lflq99gdd8z2mc8jqxlgysd9xci-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/1e0eece64c9cd6954d18b6144336432d/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name zsnow --zig-lib-dir /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/lib/zig/ --listen=-
install
+- install zsnow
   +- compile exe zsnow ReleaseSafe native-native 2 errors
.zig-cache/o/1e0eece64c9cd6954d18b6144336432d/wayland.zig:2585:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/1e0eece64c9cd6954d18b6144336432d/wayland.zig:2660:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/bin/zig build-exe -I/nix/store/xka1sawfj9j21mpbwfcnah5cvz84jprs-wayland-1.26.0-dev/include -L/nix/store/jpv42lflq99gdd8z2mc8jqxlgysd9xci-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/1e0eece64c9cd6954d18b6144336432d/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name zsnow --zig-lib-dir /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/lib/zig/ --listen=-

Build Summary: 2/5 steps succeeded; 1 failed
install transitive failure
+- install zsnow transitive failure
   +- compile exe zsnow ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/ff9c9e022a259f33f05a68b217002320/build /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/bin/zig /nix/store/hhmpbgy7p2cyxiw8a2f7bsciw3l7l2pn-zig-0.15.2/lib/zig /build/source .zig-cache /build/.zig-global-cache --seed 0x8e181356 -Z42d0c04e9b40cff4 -j128 -Dcpu=baseline --release=safe --verbose</pre>

waylock
<pre>install -C .zig-cache/o/5e5f853b6ea228488182274b09c787d9/stdout /build/source/zig-out/share/man/man1/waylock.1
./.zig-cache/o/b555fa837144edbcc5b7162c229ada9a/zig-wayland-scanner -o /build/source/.zig-cache/o/de347f98aeea336d9de986c48d6d1dcd/wayland.zig -i //nix/store/f2qx5i1dmx6w07b1hkyhdndm2llg521v-wayland-scanner-1.26.0/share/wayland/wayland.xml -i /nix/store/wgvlk1z040scip9bpsxj8d3w5jhh7425-wayland-protocols-1.49/share/wayland-protocols/staging/ext-session-lock/ext-session-lock-v1.xml -i /nix/store/wgvlk1z040scip9bpsxj8d3w5jhh7425-wayland-protocols-1.49/share/wayland-protocols/staging/single-pixel-buffer/single-pixel-buffer-v1.xml -i /nix/store/wgvlk1z040scip9bpsxj8d3w5jhh7425-wayland-protocols-1.49/share/wayland-protocols/stable/viewporter/viewporter.xml -g wl_compositor 4 -g wl_output 3 -g wl_seat 5 -g ext_session_lock_manager_v1 1 -g wp_viewporter 1 -g wp_single_pixel_buffer_manager_v1 1
pkg-config --list-all
pkg-config pam --cflags --libs
pkg-config wayland-client --cflags --libs
pkg-config xkbcommon --cflags --libs
/nix/store/y6ngclgpn5mw53vjgxaxa9y6kwk4lypv-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/8hps8ixs8m0c4sbfwqjicxaaby003zrc-linux-pam-1.7.2/include -L/nix/store/8hps8ixs8m0c4sbfwqjicxaaby003zrc-linux-pam-1.7.2/lib -lpam -I/nix/store/xka1sawfj9j21mpbwfcnah5cvz84jprs-wayland-1.26.0-dev/include -L/nix/store/jpv42lflq99gdd8z2mc8jqxlgysd9xci-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/8g5mv7lflm3mpxjjxja9k25ya9mynjqz-libxkbcommon-1.13.2-dev/include -L/nix/store/436wszxjxx193gfpj2swpqzx0fhxlk4a-libxkbcommon-1.13.2/lib -lxkbcommon -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/c45c4c05138da23123a3081d7f145fd7/options.zig -Mwayland=.zig-cache/o/de347f98aeea336d9de986c48d6d1dcd/wayland.zig -Mxkbcommon=/nix/store/hh42kpm859qncf40608sawbnq9lqh13x-zig-packages/xkbcommon-0.3.0-VDqIe3K9AQB2fG5ZeRcMC9i7kfrp5m2rWgLrmdNn9azr/src/xkbcommon.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name waylock --zig-lib-dir /nix/store/y6ngclgpn5mw53vjgxaxa9y6kwk4lypv-zig-0.16.0/lib/zig/ -fno-PIE --listen=-
install
(0mq(B install waylock
   (0mq(B compile exe waylock ReleaseSafe native-native failure
error: process terminated with signal KILL
failed command: /nix/store/y6ngclgpn5mw53vjgxaxa9y6kwk4lypv-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/8hps8ixs8m0c4sbfwqjicxaaby003zrc-linux-pam-1.7.2/include -L/nix/store/8hps8ixs8m0c4sbfwqjicxaaby003zrc-linux-pam-1.7.2/lib -lpam -I/nix/store/xka1sawfj9j21mpbwfcnah5cvz84jprs-wayland-1.26.0-dev/include -L/nix/store/jpv42lflq99gdd8z2mc8jqxlgysd9xci-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/8g5mv7lflm3mpxjjxja9k25ya9mynjqz-libxkbcommon-1.13.2-dev/include -L/nix/store/436wszxjxx193gfpj2swpqzx0fhxlk4a-libxkbcommon-1.13.2/lib -lxkbcommon -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/c45c4c05138da23123a3081d7f145fd7/options.zig -Mwayland=.zig-cache/o/de347f98aeea336d9de986c48d6d1dcd/wayland.zig -Mxkbcommon=/nix/store/hh42kpm859qncf40608sawbnq9lqh13x-zig-packages/xkbcommon-0.3.0-VDqIe3K9AQB2fG5ZeRcMC9i7kfrp5m2rWgLrmdNn9azr/src/xkbcommon.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name waylock --zig-lib-dir /nix/store/y6ngclgpn5mw53vjgxaxa9y6kwk4lypv-zig-0.16.0/lib/zig/ -fno-PIE --listen=-

Build Summary: 6/9 steps succeeded (1 failed)
install transitive failure
(0mq(B install waylock transitive failure
   (0mq(B compile exe waylock ReleaseSafe native-native failure

error: the following build command failed with exit code 1:
.zig-cache/o/9c291025f6010f57c988963efb99978e/build /nix/store/y6ngclgpn5mw53vjgxaxa9y6kwk4lypv-zig-0.16.0/bin/zig /nix/store/y6ngclgpn5mw53vjgxaxa9y6kwk4lypv-zig-0.16.0/lib/zig /build/source .zig-cache /build/.zig-global-cache --seed 0x9afc4e63 -Z90ef6c5e0a7bcf29 -j128 -Dman-pages --system -Dcpu=baseline --release=safe --verbose</pre>
