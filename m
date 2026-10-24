From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: remove unused LLVM and Clang references from closure
Date: Sat, 24 Oct 2026 10:43:27 +0000
Message-ID: <578101.c6383244343@nixpkgs.nixlore.dev>
In-Reply-To: <578101@nixpkgs.nixlore.dev>
References: <578101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578101#issuecomment-6383244343
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578101`
Commit: `044898625d342b2ed850f3126f4fa83d6211b1c8`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- river-bedload
- wayprompt
- zsnow

  ✅ 75 packages built:

- aroccPackages.latest-unwrapped
- arocc (aroccPackages.latest)
- aroccStdenv
- anyzig
- cargo-zigbuild
- cargo-lambda
- bork
- dt
- creek
- fast-cli-zig
- findup
- fancy-cat
- flow-control
- attyx
- glsl_analyzer
- herdr
- hevi
- kiesel
- libghostty-vt
- linuxwave
- lsr
- ly
- blackshades
- minizign
- mepo
- agentaps
- ncdu
- ghostty
- devenv
- modrinth-app-unwrapped
- modrinth-app
- odiff
- outfieldr
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- oxwm
- pkgsZig.stdenv
- perses
- pkgsArocc.stdenv
- rad-key
- poop
- river-ultitile
- river-classic
- rivercarro
- river
- superhtml
- turbo
- turbo-unwrapped
- owi
- waylock
- vimPlugins.fff-nvim
- tuatara
- zig (zig_0_17)
- zig-zlint
- zigStdenv
- zig_0_13
- zig_0_14
- zig_0_15
- zig_0_16
- zigdoc
- zigfetch
- roc
- zigimports
- zigscient
- ziglint
- zls (zls_0_17)
- zls_0_16
- zls_0_15
- zon2nix
- zf
- ztags
- zls_0_14
- zmx
- pkl-lsp
- gitbutler

---

Error logs: `x86_64-linux`

river-bedload
<pre>/nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/bin/zig build-exe -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/c2dbc17175a620939b08c363d4d713e4/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.NWqr7i4HRe --name river-bedload --zig-lib-dir /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/lib/zig/ -fno-PIE --listen=-
install
+- install river-bedload
   +- compile exe river-bedload ReleaseSafe native-native 2 errors
.zig-cache/o/c2dbc17175a620939b08c363d4d713e4/wayland.zig:2407:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/c2dbc17175a620939b08c363d4d713e4/wayland.zig:2481:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/bin/zig build-exe -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/c2dbc17175a620939b08c363d4d713e4/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.NWqr7i4HRe --name river-bedload --zig-lib-dir /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/lib/zig/ -fno-PIE --listen=-

Build Summary: 5/8 steps succeeded; 1 failed
install transitive failure
+- install river-bedload transitive failure
   +- compile exe river-bedload ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/33efb58d699c19f2479ef27f85e320d5/build /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/bin/zig /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/lib/zig /build/source .zig-cache /build/tmp.NWqr7i4HRe --seed 0x204f7fdd -Z9479265520fcb4e6 -j16 --system -Dcpu=baseline --release=safe --verbose</pre>

wayprompt
<pre>   +- zig build-exe wayprompt ReleaseSafe native-native 2 errors
.zig-cache/o/74c0dfcc92bb1d74bfbcaf4ac715253f/wayland_server.zig:371:36: error: use of undeclared identifier &#x27;Error&#x27;
.zig-cache/o/74c0dfcc92bb1d74bfbcaf4ac715253f/wayland_server.zig:421:45: error: use of undeclared identifier &#x27;Error&#x27;
error: the following command failed with 2 compilation errors:
/nix/store/65b63cbakwl8ckzivnl4y88afb24nknx-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/af6825f7021433e75f0a70f0ad7b9ce9/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/1c06dc67cb29ff5057765b75f6fa01bb/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/8a3cfd6f937af00f6e06dadd72bcbd37/tablet-unstable-v2-protocol.c -I/nix/store/ngrkqygyir5a850h3pyx162sddk8adfj-fcft-3.3.3/include -L/nix/store/ngrkqygyir5a850h3pyx162sddk8adfj-fcft-3.3.3/lib -lfcft -I/nix/store/5pq7mhgzqn8qgv41ff6dj3c2rhkqgalx-libxkbcommon-1.13.2-dev/include -L/nix/store/mp9krn4yrm1hwh657y1aa2jv0x97fbin-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/include/pixman-1 -L/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon -Mroot=/build/source/src/wayprompt-cli.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -Mwayland=/build/source/.zig-cache/o/74c0dfcc92bb1d74bfbcaf4ac715253f/wayland.zig -Mini=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.JK499iJWxy --name wayprompt -fno-PIE --listen=-
install
+- install pinentry-wayprompt
   +- zig build-exe pinentry-wayprompt ReleaseSafe native-native 2 errors
.zig-cache/o/74c0dfcc92bb1d74bfbcaf4ac715253f/wayland_server.zig:371:36: error: use of undeclared identifier &#x27;Error&#x27;
.zig-cache/o/74c0dfcc92bb1d74bfbcaf4ac715253f/wayland_server.zig:421:45: error: use of undeclared identifier &#x27;Error&#x27;
error: the following command failed with 2 compilation errors:
/nix/store/65b63cbakwl8ckzivnl4y88afb24nknx-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/af6825f7021433e75f0a70f0ad7b9ce9/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/1c06dc67cb29ff5057765b75f6fa01bb/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/8a3cfd6f937af00f6e06dadd72bcbd37/tablet-unstable-v2-protocol.c -I/nix/store/ngrkqygyir5a850h3pyx162sddk8adfj-fcft-3.3.3/include -L/nix/store/ngrkqygyir5a850h3pyx162sddk8adfj-fcft-3.3.3/lib -lfcft -I/nix/store/5pq7mhgzqn8qgv41ff6dj3c2rhkqgalx-libxkbcommon-1.13.2-dev/include -L/nix/store/mp9krn4yrm1hwh657y1aa2jv0x97fbin-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/include/pixman-1 -L/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon --dep build_options -Mroot=/build/source/src/wayprompt-pinentry.zig -Mwayland=/build/source/.zig-cache/o/74c0dfcc92bb1d74bfbcaf4ac715253f/wayland.zig -Mini=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/tmp.JK499iJWxy --name pinentry-wayprompt -fno-PIE --listen=-
Build Summary: 12/17 steps succeeded; 2 failed (disable with --summary none)
install transitive failure
+- install wayprompt transitive failure
|  +- zig build-exe wayprompt ReleaseSafe native-native 2 errors
+- install pinentry-wayprompt transitive failure
   +- zig build-exe pinentry-wayprompt ReleaseSafe native-native 2 errors
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/55da36784789ff42e05b61eb47fa96b6/build /nix/store/65b63cbakwl8ckzivnl4y88afb24nknx-zig-0.13.0/bin/zig /build/source /build/source/.zig-cache /build/tmp.JK499iJWxy --seed 0x7b7f31cf -Zd8d6ac0d786639a1 -j16 --system -Dcpu=baseline --release=safe --verbose</pre>

zsnow
<pre>/nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/bin/zig build-exe -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/b84fc8a79eda3dcc940590c34a429933/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.VReL2XYhGP --name zsnow --zig-lib-dir /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/lib/zig/ --listen=-
install
+- install zsnow
   +- compile exe zsnow ReleaseSafe native-native 2 errors
.zig-cache/o/b84fc8a79eda3dcc940590c34a429933/wayland.zig:2585:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/b84fc8a79eda3dcc940590c34a429933/wayland.zig:2660:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/bin/zig build-exe -I/nix/store/yxzfyllyg8ghjpywdv8z9489d32mjq4x-wayland-1.26.0-dev/include -L/nix/store/8vz293r6dqfci9p6m955yziz2agxx990-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/b84fc8a79eda3dcc940590c34a429933/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/tmp.VReL2XYhGP --name zsnow --zig-lib-dir /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/lib/zig/ --listen=-

Build Summary: 2/5 steps succeeded; 1 failed
install transitive failure
+- install zsnow transitive failure
   +- compile exe zsnow ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/57bf07534f0a4f6b541f6530945d3f40/build /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/bin/zig /nix/store/qg432rkd49k2gi7lrdmyclm8jk9bfzvw-zig-0.15.2/lib/zig /build/source .zig-cache /build/tmp.VReL2XYhGP --seed 0xf1f07b0d -Z4be044fbbfb42f82 -j16 -Dcpu=baseline --release=safe --verbose</pre>
