From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix build with `pkgsLLVM`
Date: Mon, 17 Aug 2026 01:39:16 +0000
Message-ID: <552872.c5310836700@nixpkgs.nixlore.dev>
In-Reply-To: <552872@nixpkgs.nixlore.dev>
References: <552872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552872#issuecomment-5310836700
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552872`
Commit: `88279b3271c7c26781b2a7d1fce4f210a5523593`

---
### `aarch64-linux`

  :x: 13 packages failed to build:

- cargo-lambda
- creek
- dt
- hevi
- poop
- river-bedload
- tuatara
- waylock
- wayprompt
- zig_0_13
- zigimports
- zsnow
- ztags

  :white_check_mark: 49 packages built:

- arocc (aroccPackages.latest)
- aroccPackages.latest-unwrapped
- aroccStdenv
- attyx
- blackshades
- bork
- cargo-zigbuild
- devenv
- fast-cli-zig
- findup
- flow-control
- ghostty
- glsl_analyzer
- herdr
- kiesel
- libghostty-vt
- linuxwave
- lsr
- ly
- mepo
- minizign
- ncdu
- odiff
- outfieldr
- owi
- oxwm
- pkgsArocc.stdenv
- pkgsZig.stdenv
- pkl-lsp
- river
- river-classic
- river-ultitile
- rivercarro
- superhtml
- vimPlugins.fff-nvim
- zf
- zig (zig_0_16)
- zig-zlint
- zigStdenv
- zig_0_14
- zig_0_15
- zigdoc
- zigfetch
- ziglint
- zls (zls_0_16)
- zls_0_14
- zls_0_15
- zmx
- zon2nix

---

Error logs: `aarch64-linux`

creek
<pre>NO_COLOR=1 pkg-config pixman-1 --cflags --libs
NO_COLOR=1 pkg-config fcft --cflags --libs
/nix/store/8pc4aw0i2bvw863hwvidcph1rkcmbf10-zig-0.14.1/bin/zig build-exe -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/7kfks6szw7rxyv7vbfj0qvi8mljbwq5m-pixman-0.46.4/include/pixman-1 -L/nix/store/7kfks6szw7rxyv7vbfj0qvi8mljbwq5m-pixman-0.46.4/lib -lpixman-1 -I/nix/store/vv3bcmqkjd276hrrmv76dqk2p8xn52gj-fcft-3.3.3/include -L/nix/store/vv3bcmqkjd276hrrmv76dqk2p8xn52gj-fcft-3.3.3/lib -lfcft -OReleaseSafe -target native-native -mcpu baseline --dep wayland --dep pixman --dep fcft -Mroot=/build/source/src/main.zig -Mwayland=/build/source/.zig-cache/o/6af004d1b34c316e829fc8ca2f24b0a0/wayland.zig -Mpixman=/nix/store/s67d1ak85nzq1kjfclqij6d7qb9vscjj-zig-packages/pixman-0.3.0-LClMnz2VAAAs7QSCGwLimV5VUYx0JFnX5xWU6HwtMuDX/pixman.zig --dep pixman -Mfcft=/nix/store/s67d1ak85nzq1kjfclqij6d7qb9vscjj-zig-packages/fcft-2.0.0-zcx6C5EaAADIEaQzDg5D4UvFFMjSEwDE38vdE9xObeN9/fcft.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.2mcB7be7YK --name creek --zig-lib-dir /nix/store/8pc4aw0i2bvw863hwvidcph1rkcmbf10-zig-0.14.1/lib/zig/ -fno-PIE --listen=-
install
+- install creek
   +- zig build-exe creek ReleaseSafe native-native 2 errors
.zig-cache/o/6af004d1b34c316e829fc8ca2f24b0a0/wayland.zig:2926:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/6af004d1b34c316e829fc8ca2f24b0a0/wayland.zig:3000:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/8pc4aw0i2bvw863hwvidcph1rkcmbf10-zig-0.14.1/bin/zig build-exe -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/7kfks6szw7rxyv7vbfj0qvi8mljbwq5m-pixman-0.46.4/include/pixman-1 -L/nix/store/7kfks6szw7rxyv7vbfj0qvi8mljbwq5m-pixman-0.46.4/lib -lpixman-1 -I/nix/store/vv3bcmqkjd276hrrmv76dqk2p8xn52gj-fcft-3.3.3/include -L/nix/store/vv3bcmqkjd276hrrmv76dqk2p8xn52gj-fcft-3.3.3/lib -lfcft -OReleaseSafe -target native-native -mcpu baseline --dep wayland --dep pixman --dep fcft -Mroot=/build/source/src/main.zig -Mwayland=/build/source/.zig-cache/o/6af004d1b34c316e829fc8ca2f24b0a0/wayland.zig -Mpixman=/nix/store/s67d1ak85nzq1kjfclqij6d7qb9vscjj-zig-packages/pixman-0.3.0-LClMnz2VAAAs7QSCGwLimV5VUYx0JFnX5xWU6HwtMuDX/pixman.zig --dep pixman -Mfcft=/nix/store/s67d1ak85nzq1kjfclqij6d7qb9vscjj-zig-packages/fcft-2.0.0-zcx6C5EaAADIEaQzDg5D4UvFFMjSEwDE38vdE9xObeN9/fcft.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.2mcB7be7YK --name creek --zig-lib-dir /nix/store/8pc4aw0i2bvw863hwvidcph1rkcmbf10-zig-0.14.1/lib/zig/ -fno-PIE --listen=-
Build Summary: 2/5 steps succeeded; 1 failed
install transitive failure
+- install creek transitive failure
   +- zig build-exe creek ReleaseSafe native-native 2 errors
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/33cdc45ca7b19507287c09354b32a9a7/build /nix/store/8pc4aw0i2bvw863hwvidcph1rkcmbf10-zig-0.14.1/bin/zig /nix/store/8pc4aw0i2bvw863hwvidcph1rkcmbf10-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.2mcB7be7YK --seed 0xa0f73504 -Zdadcb4e3bc3cfc27 -j128 --system -Dcpu=baseline --release=safe --verbose</pre>

river-bedload
<pre>/nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/bin/zig build-exe -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/3943b3b5085c8a0b133f7583babde9d1/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.i0HXXMbaNA --name river-bedload --zig-lib-dir /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/lib/zig/ -fno-PIE --listen=-
install
+- install river-bedload
   +- compile exe river-bedload ReleaseSafe native-native 2 errors
.zig-cache/o/3943b3b5085c8a0b133f7583babde9d1/wayland.zig:2407:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/3943b3b5085c8a0b133f7583babde9d1/wayland.zig:2481:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/bin/zig build-exe -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/3943b3b5085c8a0b133f7583babde9d1/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.i0HXXMbaNA --name river-bedload --zig-lib-dir /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/lib/zig/ -fno-PIE --listen=-

Build Summary: 5/8 steps succeeded; 1 failed
install transitive failure
+- install river-bedload transitive failure
   +- compile exe river-bedload ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/c08c38e637eb9183548d95d5bcc924a6/build /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/bin/zig /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/lib/zig /build/source .zig-cache /build/tmp.i0HXXMbaNA --seed 0x3cca3093 -Ze86d8fef7910c6f2 -j128 --system -Dcpu=baseline --release=safe --verbose</pre>

waylock
<pre>install -C .zig-cache/o/5e5f853b6ea228488182274b09c787d9/stdout /build/source/zig-out/share/man/man1/waylock.1
./.zig-cache/o/42948c868fc1a464e935b2e874ee9327/zig-wayland-scanner -o /build/source/.zig-cache/o/1dd901998bc329dc94fc8d217808bcef/wayland.zig -i //nix/store/azw612l7d6bllc9xn60w38lv6jlk80kh-wayland-scanner-1.26.0/share/wayland/wayland.xml -i /nix/store/q4q9wd81hqwvxvy6wj9j00xk3gh87k1x-wayland-protocols-1.49/share/wayland-protocols/staging/ext-session-lock/ext-session-lock-v1.xml -i /nix/store/q4q9wd81hqwvxvy6wj9j00xk3gh87k1x-wayland-protocols-1.49/share/wayland-protocols/staging/single-pixel-buffer/single-pixel-buffer-v1.xml -i /nix/store/q4q9wd81hqwvxvy6wj9j00xk3gh87k1x-wayland-protocols-1.49/share/wayland-protocols/stable/viewporter/viewporter.xml -g wl_compositor 4 -g wl_output 3 -g wl_seat 5 -g ext_session_lock_manager_v1 1 -g wp_viewporter 1 -g wp_single_pixel_buffer_manager_v1 1
pkg-config --list-all
pkg-config pam --cflags --libs
pkg-config wayland-client --cflags --libs
pkg-config xkbcommon --cflags --libs
/nix/store/g4nxhb18iddmp02lydc22gjkrra0a6yr-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/if0jy4wir03z31y1kqhfc3mgvz5ih71v-linux-pam-1.7.2/include -L/nix/store/if0jy4wir03z31y1kqhfc3mgvz5ih71v-linux-pam-1.7.2/lib -lpam -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/6iv76ghhbpbpkgfad25ngns7jw4jakr7-libxkbcommon-1.13.2-dev/include -L/nix/store/n5j846ms59gqdhm61c9cl8gsi46d2dbz-libxkbcommon-1.13.2/lib -lxkbcommon -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/c45c4c05138da23123a3081d7f145fd7/options.zig -Mwayland=.zig-cache/o/1dd901998bc329dc94fc8d217808bcef/wayland.zig -Mxkbcommon=/nix/store/5nzwv0n19phbv8fynvmw57816zribdlb-zig-packages/xkbcommon-0.3.0-VDqIe3K9AQB2fG5ZeRcMC9i7kfrp5m2rWgLrmdNn9azr/src/xkbcommon.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.Tck1pSyoWh --name waylock --zig-lib-dir /nix/store/g4nxhb18iddmp02lydc22gjkrra0a6yr-zig-0.16.0/lib/zig/ -fno-PIE --listen=-
install
(0mq(B install waylock
   (0mq(B compile exe waylock ReleaseSafe native-native failure
error: process terminated with signal KILL
failed command: /nix/store/g4nxhb18iddmp02lydc22gjkrra0a6yr-zig-0.16.0/bin/zig build-exe -fno-llvm -fno-lld -I/nix/store/if0jy4wir03z31y1kqhfc3mgvz5ih71v-linux-pam-1.7.2/include -L/nix/store/if0jy4wir03z31y1kqhfc3mgvz5ih71v-linux-pam-1.7.2/lib -lpam -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/6iv76ghhbpbpkgfad25ngns7jw4jakr7-libxkbcommon-1.13.2-dev/include -L/nix/store/n5j846ms59gqdhm61c9cl8gsi46d2dbz-libxkbcommon-1.13.2/lib -lxkbcommon -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep xkbcommon -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/c45c4c05138da23123a3081d7f145fd7/options.zig -Mwayland=.zig-cache/o/1dd901998bc329dc94fc8d217808bcef/wayland.zig -Mxkbcommon=/nix/store/5nzwv0n19phbv8fynvmw57816zribdlb-zig-packages/xkbcommon-0.3.0-VDqIe3K9AQB2fG5ZeRcMC9i7kfrp5m2rWgLrmdNn9azr/src/xkbcommon.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.Tck1pSyoWh --name waylock --zig-lib-dir /nix/store/g4nxhb18iddmp02lydc22gjkrra0a6yr-zig-0.16.0/lib/zig/ -fno-PIE --listen=-

Build Summary: 6/9 steps succeeded (1 failed)
install transitive failure
(0mq(B install waylock transitive failure
   (0mq(B compile exe waylock ReleaseSafe native-native failure

error: the following build command failed with exit code 1:
.zig-cache/o/79fcc0aba9903e931557dfdbb8c3dc81/build /nix/store/g4nxhb18iddmp02lydc22gjkrra0a6yr-zig-0.16.0/bin/zig /nix/store/g4nxhb18iddmp02lydc22gjkrra0a6yr-zig-0.16.0/lib/zig /build/source .zig-cache /build/tmp.Tck1pSyoWh --seed 0xa0cc0cae -Zd0cc064ff0dcb10e -j128 -Dman-pages --system -Dcpu=baseline --release=safe --verbose</pre>

zig_0_13
<pre>[17/19] Building C object CMakeFiles/zig2.dir/zig2.c.o
In file included from /nix/store/cwn32dkv1iffrhh6sw1gk09nxb10dv17-glibc-2.42-67-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/cwn32dkv1iffrhh6sw1gk09nxb10dv17-glibc-2.42-67-dev/include/limits.h:26,
                 from /nix/store/wqqb6mbnrnm380adc0ry5hdm449xix4f-gcc-15.3.0/lib/gcc/aarch64-unknown-linux-gnu/15.3.0/include/limits.h:212,
                 from /nix/store/wqqb6mbnrnm380adc0ry5hdm449xix4f-gcc-15.3.0/lib/gcc/aarch64-unknown-linux-gnu/15.3.0/include/syslimits.h:9,
                 from /nix/store/wqqb6mbnrnm380adc0ry5hdm449xix4f-gcc-15.3.0/lib/gcc/aarch64-unknown-linux-gnu/15.3.0/include/limits.h:34,
                 from /build/source/stage1/zig.h:7,
                 from /build/source/build/zig2.c:2:
/nix/store/cwn32dkv1iffrhh6sw1gk09nxb10dv17-glibc-2.42-67-dev/include/features.h:435:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  435 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
[18/19] Linking CXX executable zig2
[19/19] Building stage3
FAILED: [code=1] stage3/bin/zig /build/source/build/stage3/bin/zig
cd /build/source &amp;&amp; /build/source/build/zig2 build --prefix /build/source/build/stage3 --zig-lib-dir /build/source/lib -Dversion-string=0.13.0 -Dtarget=native -Dcpu=baseline -Denable-llvm -Dconfig_h=/build/source/build/config.h -Dno-langref -Dstd-docs=false -Doptimize=ReleaseFast -Dstrip
thread 740 panic: reached unreachable code
Panicked during a panic. Aborting.
error: the following build command crashed:
/build/source/.zig-cache/o/d0f35907c7e7cdefedcb0e4d5386b344/build /build/source/build/zig2 /build/source /build/source/.zig-cache /build/zig-cache --seed 0x1ac40e97 -Ze9802abed1733204 --prefix /build/source/build/stage3 --zig-lib-dir /build/source/lib -Dversion-string=0.13.0 -Dtarget=native -Dcpu=baseline -Denable-llvm -Dconfig_h=/build/source/build/config.h -Dno-langref -Dstd-docs=false -Doptimize=ReleaseFast -Dstrip
ninja: build stopped: subcommand failed.</pre>

zsnow
<pre>/nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/bin/zig build-exe -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/48450faad10b7da6448a85ae1f8d22e7/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.zifCCQfSD3 --name zsnow --zig-lib-dir /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/lib/zig/ --listen=-
install
+- install zsnow
   +- compile exe zsnow ReleaseSafe native-native 2 errors
.zig-cache/o/48450faad10b7da6448a85ae1f8d22e7/wayland.zig:2585:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/48450faad10b7da6448a85ae1f8d22e7/wayland.zig:2660:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/bin/zig build-exe -I/nix/store/99ijl832yfqmx798hnpkcwnqk8np7lxd-wayland-1.26.0-dev/include -L/nix/store/3rvan09345s1x4iz20bzfzx7ikmsd9pw-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/48450faad10b7da6448a85ae1f8d22e7/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.zifCCQfSD3 --name zsnow --zig-lib-dir /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/lib/zig/ --listen=-

Build Summary: 2/5 steps succeeded; 1 failed
install transitive failure
+- install zsnow transitive failure
   +- compile exe zsnow ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/cd4c6d0c77a0784c2f85b380edb116e8/build /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/bin/zig /nix/store/nhxkq82cr3csns1d49k9xwjgd3h046ab-zig-0.15.2/lib/zig /build/source .zig-cache /build/tmp.zifCCQfSD3 --seed 0x66a3bbc9 -Zf9f84135867e087f -j128 -Dcpu=baseline --release=safe --verbose</pre>
