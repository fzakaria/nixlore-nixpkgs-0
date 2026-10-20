From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: make $ZIG_GLOBAL_CACHE_DIR fixed
Date: Tue, 20 Oct 2026 04:12:27 +0000
Message-ID: <576160.c6283198307@nixpkgs.nixlore.dev>
In-Reply-To: <576160@nixpkgs.nixlore.dev>
References: <576160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576160#issuecomment-6283198307
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576160`
Commit: `ef235856e72a095bdd155a2863276b24aae228c4`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- river-bedload
- wayprompt
- zsnow

  ✅ 68 packages built:

- aroccPackages.latest-unwrapped
- arocc (aroccPackages.latest)
- aroccStdenv
- anyzig
- bork
- cargo-lambda
- cargo-zigbuild
- creek
- dt
- fancy-cat
- fast-cli-zig
- findup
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
- devenv
- minizign
- ncdu
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- odiff
- outfieldr
- owi
- oxwm
- blackshades
- agentaps
- mepo
- poop
- rad-key
- river
- ghostty
- river-ultitile
- river-classic
- roc
- superhtml
- tuatara
- rivercarro
- waylock
- zf
- zig (zig_0_16)
- zig-zlint
- zigStdenv
- zig_0_13
- zig_0_14
- zig_0_15
- zig_0_17
- zigdoc
- zigfetch
- zigimports
- ziglint
- zigscient
- zls (zls_0_16)
- zls_0_14
- zls_0_15
- pkl-lsp
- vimPlugins.fff-nvim
- ztags
- zmx
- zon2nix
- pkgsArocc.stdenv
- pkgsZig.stdenv

---

Error logs: `x86_64-linux`

river-bedload
<pre>/nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/bin/zig build-exe -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/4ca09678c2d32d96ce425b46fa98ee7c/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name river-bedload --zig-lib-dir /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/lib/zig/ -fno-PIE --listen=-
install
+- install river-bedload
   +- compile exe river-bedload ReleaseSafe native-native 2 errors
.zig-cache/o/4ca09678c2d32d96ce425b46fa98ee7c/wayland.zig:2407:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/4ca09678c2d32d96ce425b46fa98ee7c/wayland.zig:2481:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/bin/zig build-exe -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep flags -Mroot=/build/source/src/main.zig -Mbuild_options=.zig-cache/c/3c276673eda87f315675390113cb274d/options.zig -Mwayland=.zig-cache/o/4ca09678c2d32d96ce425b46fa98ee7c/wayland.zig -Mflags=/build/source/common/flags.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name river-bedload --zig-lib-dir /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/lib/zig/ -fno-PIE --listen=-

Build Summary: 5/8 steps succeeded; 1 failed
install transitive failure
+- install river-bedload transitive failure
   +- compile exe river-bedload ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/33efb58d699c19f2479ef27f85e320d5/build /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/bin/zig /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/lib/zig /build/source .zig-cache /build/.zig-global-cache --seed 0x364ad70e -Zeed200924d63c3a3 -j16 --system -Dcpu=baseline --release=safe --verbose</pre>

wayprompt
<pre>   +- zig build-exe wayprompt ReleaseSafe native-native 2 errors
.zig-cache/o/6f6834d63e042231afb698ec6f4f73f5/wayland_server.zig:371:36: error: use of undeclared identifier &#x27;Error&#x27;
.zig-cache/o/6f6834d63e042231afb698ec6f4f73f5/wayland_server.zig:421:45: error: use of undeclared identifier &#x27;Error&#x27;
error: the following command failed with 2 compilation errors:
/nix/store/ahzdcjjpgpd29wnr84cvg83px3knzb9v-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/57f62528d8fc45754da68504ede2db37/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/77b4255d2a56ca5d6e37e0215dccb2c3/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/63903f3aa0fa4d0bfcb91d01be889726/tablet-unstable-v2-protocol.c -I/nix/store/5wlp2q266h9sxxnzy0clywiz8ca2y5s3-fcft-3.3.3/include -L/nix/store/5wlp2q266h9sxxnzy0clywiz8ca2y5s3-fcft-3.3.3/lib -lfcft -I/nix/store/767c18w5q0q2w2vvpvicqybyscsyf995-libxkbcommon-1.13.2-dev/include -L/nix/store/p8rsjqmh7fhkhky8rdz1vrl7lk57ycnp-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/include/pixman-1 -L/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep build_options --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon -Mroot=/build/source/src/wayprompt-cli.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -Mwayland=/build/source/.zig-cache/o/6f6834d63e042231afb698ec6f4f73f5/wayland.zig -Mini=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/.zig-global-cache --name wayprompt -fno-PIE --listen=-
install
+- install pinentry-wayprompt
   +- zig build-exe pinentry-wayprompt ReleaseSafe native-native 2 errors
.zig-cache/o/6f6834d63e042231afb698ec6f4f73f5/wayland_server.zig:371:36: error: use of undeclared identifier &#x27;Error&#x27;
.zig-cache/o/6f6834d63e042231afb698ec6f4f73f5/wayland_server.zig:421:45: error: use of undeclared identifier &#x27;Error&#x27;
error: the following command failed with 2 compilation errors:
/nix/store/ahzdcjjpgpd29wnr84cvg83px3knzb9v-zig-0.13.0/bin/zig build-exe -fllvm -flld -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-client -lm -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-cursor -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/24d33c7d6ac29491f1cb9291e665ace1/wlr-layer-shell-unstable-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/57f62528d8fc45754da68504ede2db37/xdg-shell-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/77b4255d2a56ca5d6e37e0215dccb2c3/cursor-shape-v1-protocol.c -cflags -std=c99 -O2 -- /build/source/.zig-cache/o/63903f3aa0fa4d0bfcb91d01be889726/tablet-unstable-v2-protocol.c -I/nix/store/5wlp2q266h9sxxnzy0clywiz8ca2y5s3-fcft-3.3.3/include -L/nix/store/5wlp2q266h9sxxnzy0clywiz8ca2y5s3-fcft-3.3.3/lib -lfcft -I/nix/store/767c18w5q0q2w2vvpvicqybyscsyf995-libxkbcommon-1.13.2-dev/include -L/nix/store/p8rsjqmh7fhkhky8rdz1vrl7lk57ycnp-libxkbcommon-1.13.2/lib -lxkbcommon -I/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/include/pixman-1 -L/nix/store/hdkn50x441a5r9l2i3p0wmjk8kb98bs8-pixman-0.46.4/lib -lpixman-1 -fno-strip -OReleaseSafe -target native-native -mcpu baseline --dep wayland --dep ini --dep fcft --dep xkbcommon --dep pixman --dep spoon --dep build_options -Mroot=/build/source/src/wayprompt-pinentry.zig -Mwayland=/build/source/.zig-cache/o/6f6834d63e042231afb698ec6f4f73f5/wayland.zig -Mini=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12201bbf05e1fb73323a9b13d2599dc4bf82851e6d328d7523a1af5b861a87edf286/ini.zig --dep pixman -Mfcft=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220a4029ee3ee70d3175c69878e2b70dccd000c4324bc74ba800d8a143b7250fb38/fcft.zig -Mxkbcommon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/1220c90b2228d65fd8427a837d31b0add83e9fade1dcfa539bb56fd06f1f8461605f/src/xkbcommon.zig -Mpixman=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12209db20ce873af176138b76632931def33a10539387cba745db72933c43d274d56/pixman.zig -OReleaseSafe -Mspoon=/nix/store/mpdxckslz9yl9zymiwvk6bgsxxh4mdjf-zig-packages/12202727aaaf0e742d4945be55af1ace8b25902095e0c1b0a24b70cc80a81b7ac518/import.zig -Mbuild_options=/build/source/.zig-cache/c/d0457e39eb9a470d1d309d13a1af4054/options.zig -lc --cache-dir /build/source/.zig-cache --global-cache-dir /build/.zig-global-cache --name pinentry-wayprompt -fno-PIE --listen=-
Build Summary: 12/17 steps succeeded; 2 failed (disable with --summary none)
install transitive failure
+- install wayprompt transitive failure
|  +- zig build-exe wayprompt ReleaseSafe native-native 2 errors
+- install pinentry-wayprompt transitive failure
   +- zig build-exe pinentry-wayprompt ReleaseSafe native-native 2 errors
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/55da36784789ff42e05b61eb47fa96b6/build /nix/store/ahzdcjjpgpd29wnr84cvg83px3knzb9v-zig-0.13.0/bin/zig /build/source /build/source/.zig-cache /build/.zig-global-cache --seed 0x7c9e1e97 -Z22fe279ab8e9b07f -j16 --system -Dcpu=baseline --release=safe --verbose</pre>

zsnow
<pre>/nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/bin/zig build-exe -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/b08fd24d31a55a4d7db15bdb3f051b1a/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name zsnow --zig-lib-dir /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/lib/zig/ --listen=-
install
+- install zsnow
   +- compile exe zsnow ReleaseSafe native-native 2 errors
.zig-cache/o/b08fd24d31a55a4d7db15bdb3f051b1a/wayland.zig:2585:48: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm: *Shm, _err: Error, _message: [*:0]const u8) void {
                                               ^~~~~
.zig-cache/o/b08fd24d31a55a4d7db15bdb3f051b1a/wayland.zig:2660:57: error: use of undeclared identifier &#x27;Error&#x27;
            pub fn postError(_shm_pool: *ShmPool, _err: Error, _message: [*:0]const u8) void {
                                                        ^~~~~
error: the following command failed with 2 compilation errors:
/nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/bin/zig build-exe -I/nix/store/0ff1zsym64lpr3cvm9n28cm4qdid3c2h-wayland-1.26.0-dev/include -L/nix/store/ff1qrwmrdkr1hg4q1afpbw8139nj2r5m-wayland-1.26.0/lib -lwayland-client -lm -OReleaseSafe -target native-native -mcpu baseline --dep wayland -Mroot=/build/source/src/main.zig -Mwayland=.zig-cache/o/b08fd24d31a55a4d7db15bdb3f051b1a/wayland.zig -lc --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --name zsnow --zig-lib-dir /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/lib/zig/ --listen=-

Build Summary: 2/5 steps succeeded; 1 failed
install transitive failure
+- install zsnow transitive failure
   +- compile exe zsnow ReleaseSafe native-native 2 errors

error: the following build command failed with exit code 1:
.zig-cache/o/c65dd4d8f165991a45f46594c9f8d74c/build /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/bin/zig /nix/store/qksdj1p0awx66b92bw1w87pqr6cv4r9i-zig-0.15.2/lib/zig /build/source .zig-cache /build/.zig-global-cache --seed 0x298668cb -Zf712306da071630b -j16 -Dcpu=baseline --release=safe --verbose</pre>
