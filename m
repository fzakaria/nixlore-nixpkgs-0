From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.riscv64.gjs
Date: Fri, 16 Jan 2026 01:08:55 +0000
Message-ID: <480547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480547
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Build `pkgsCross.riscv64.gjs`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[130/136] Generating symbol file installed-tests/js/libgjstesttools/libgjstesttools.so.p/libgjstesttools.so.symbols
[131/136] Generating GjsPrivate-1.0.gir with a custom command (wrapped by meson to set env)
FAILED: [code=1] GjsPrivate-1.0.gir
env PKG_CONFIG_PATH=/build/gjs-1.86.0/build/meson-uninstalled:/nix/store/x0wck65zhq50nzy0zprxdcbckqznq1wb-gobject-introspection-riscv64-unknown-linux-gnu-1.86.0-dev/lib/pkgconfig:/nix/store/l3lgvfhxwnkf02905d4iqwnfwx1k27vm-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/lib/pkgconfig:/nix/store/9cascqw2m1187yr24fddp78lvzncy0gn-glib-riscv64-unknown-linux-gnu-2.86.3-dev/lib/pkgconfig:/nix/store/a2jndf56174cza7r86y9xmfy401k7kdj-zlib-riscv64-unknown-linux-gnu-1.3.1-dev/lib/pkgconfig:/nix/store/jrwq587b64bxcp3sgbyhs7x3wi1y3mah-cairo-riscv64-unknown-linux-gnu-1.18.4-dev/lib/pkgconfig:/nix/store/i0vzn17n8wkqbzhqjdm1cm00s4b4fj9a-fontconfig-riscv64-unknown-linux-gnu-2.17.1-dev/lib/pkgconfig:/nix/store/x0qvr4wl9dyaqm5dfr7dzfrjm1k2l4ri-freetype-riscv64-unknown-linux-gnu-2.13.3-dev/lib/pkgconfig:/nix/store/0nfamln38snw4pkyzpkl6xcwxnral6h2-bzip2-riscv64-unknown-linux-gnu-1.0.8-dev/lib/pkgconfig:/nix/store/iwd938q4wr5r3wmgksbfnmif7iby1h7j-brotli-riscv64-unknown-linux-gnu-1.2.0-dev/lib/pkgconfig:/nix/store/az0fs2hknsj93mzpmphv1qia7wba9q0g-libpng-apng-riscv64-unknown-linux-gnu-1.6.52-dev/lib/pkgconfig:/nix/store/q69jd99j619lwyl6a57p6x4h251ahns9-pixman-riscv64-unknown-linux-gnu-0.46.4/lib/pkgconfig:/nix/store/dwsiz8fpnk09zwl8lygi4rf6z4wmpcip-libxext-riscv64-unknown-linux-gnu-1.3.6-dev/lib/pkgconfig:/nix/store/qm4ci83vh9a4xz0lspfizj7axx1wn6b9-xorgproto-riscv64-unknown-linux-gnu-2024.1/share/pkgconfig:/nix/store/8wa4xqdzbzzs6yyr5sf9c1n0x05kbv4f-libxau-riscv64-unknown-linux-gnu-1.0.12-dev/lib/pkgconfig:/nix/store/qzq5jfri6rglqg2xxiadabijh3qcmryv-libxrender-riscv64-unknown-linux-gnu-0.9.12-dev/lib/pkgconfig:/nix/store/mimjhlikbl3vasrkixflk13iy95wzh6n-libx11-riscv64-unknown-linux-gnu-1.8.12-dev/lib/pkgconfig:/nix/store/a5kp8jsv5f1s5zz5sh3fiyr8h2f2ibzz-libxcb-riscv64-unknown-linux-gnu-1.17.0-dev/lib/pkgconfig:/nix/store/szdiw7fqsfymanhrr46jis2ccsmhy4yh-readline-riscv64-unknown-linux-gnu-8.3p1-dev/lib/pkgconfig:/nix/store/060n1plhfk36bycpiq3l1ydja415rg91-ncurses-riscv64-unknown-linux-gnu-6.5-dev/lib/pkgconfig:/nix/store/yb9ypqslcdk1d91na0lynid6z7d3lvvl-libsysprof-capture-riscv64-unknown-linux-gnu-49.0/lib/pkgconfig:/nix/store/j2mgz611jyir5xs9sapn88z28i2a7762-spidermonkey-riscv64-unknown-linux-gnu-140.6.0-dev/lib/pkgconfig PKG_CONFIG=/nix/store/hp4ay8rin9xsn9gzz6zw4rpnnj7p6c83-riscv64-unknown-linux-gnu-pkg-config-wrapper-0.29.2/bin/riscv64-unknown-linux-gnu-pkg-config CC=riscv64-unknown-linux-gnu-gcc CFLAGS= /nix/store/z3q8rp1dcjyl0j3n9ps8cgwn4nm3q3zi-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-scanner --quiet --no-libtool --namespace=GjsPrivate --nsversion=1.0 --warn-all --output GjsPrivate-1.0.gir -I/build/gjs-1.86.0/ -I/build/gjs-1.86.0/build/ --filelist=/build/gjs-1.86.0/build/libgjs.so.0.0.0.p/GjsPrivate_1.0_gir_filelist --include=GObject-2.0 --include=Gio-2.0 --symbol-prefix=gjs_ --identifier-prefix=Gjs --cflags-begin -DGJS_COMPILATION '-DGJS_JS_DIR="/nix/store/gqxfaznyyks8kjzlb330iy16glkd0w2v-gjs-riscv64-unknown-linux-gnu-1.86.0/share/gjs-1.0"' '-DPKGLIBDIR="/nix/store/gqxfaznyyks8kjzlb330iy16glkd0w2v-gjs-riscv64-unknown-linux-gnu-1.86.0/lib/gjs"' '-DG_LOG_DOMAIN="Gjs"' -I/nix/store/9cascqw2m1187yr24fddp78lvzncy0gn-glib-riscv64-unknown-linux-gnu-2.86.3-dev/include/glib-2.0 -I/nix/store/9m0n21b5ypd2hk4zvikmnznv0qw6rf8h-glib-riscv64-unknown-linux-gnu-2.86.3/lib/glib-2.0/include -I/nix/store/9cascqw2m1187yr24fddp78lvzncy0gn-glib-riscv64-unknown-linux-gnu-2.86.3-dev/include -I/nix/store/l3lgvfhxwnkf02905d4iqwnfwx1k27vm-libffi-riscv64-unknown-linux-gnu-3.5.2-dev/include -I/nix/store/jrwq587b64bxcp3sgbyhs7x3wi1y3mah-cairo-riscv64-unknown-linux-gnu-1.18.4-dev/include/cairo -I/nix/store/x0qvr4wl9dyaqm5dfr7dzfrjm1k2l4ri-freetype-riscv64-unknown-linux-gnu-2.13.3-dev/include/freetype2 -I/nix/store/x0qvr4wl9dyaqm5dfr7dzfrjm1k2l4ri-freetype-riscv64-unknown-linux-gnu-2.13.3-dev/include -I/nix/store/jrwq587b64bxcp3sgbyhs7x3wi1y3mah-cairo-riscv64-unknown-linux-gnu-1.18.4-dev/include -I/nix/store/dwsiz8fpnk09zwl8lygi4rf6z4wmpcip-libxext-riscv64-unknown-linux-gnu-1.3.6-dev/include -I/nix/store/qm4ci83vh9a4xz0lspfizj7axx1wn6b9-xorgproto-riscv64-unknown-linux-gnu-2024.1/include -I/nix/store/mimjhlikbl3vasrkixflk13iy95wzh6n-libx11-riscv64-unknown-linux-gnu-1.8.12-dev/include -I/nix/store/9cascqw2m1187yr24fddp78lvzncy0gn-glib-riscv64-unknown-linux-gnu-2.86.3-dev/include/gio-unix-2.0 -I/nix/store/x0wck65zhq50nzy0zprxdcbckqznq1wb-gobject-introspection-riscv64-unknown-linux-gnu-1.86.0-dev/include/gobject-introspection-1.0 --cflags-end --add-include-path=/nix/store/9m0n21b5ypd2hk4zvikmnznv0qw6rf8h-glib-riscv64-unknown-linux-gnu-2.86.3/share/gir-1.0 --add-include-path=/nix/store/x0wck65zhq50nzy0zprxdcbckqznq1wb-gobject-introspection-riscv64-unknown-linux-gnu-1.86.0-dev/share/gir-1.0 -L/build/gjs-1.86.0/build/ --library gjs -L/nix/store/9m0n21b5ypd2hk4zvikmnznv0qw6rf8h-glib-riscv64-unknown-linux-gnu-2.86.3/lib --extra-library=glib-2.0 --extra-library=gobject-2.0 --extra-library=gthread-2.0 --extra-library=gio-2.0 --extra-library=girepository-2.0 -L/nix/store/328j2fga2asr9mk93hbgmag977ajxajf-libffi-riscv64-unknown-linux-gnu-3.5.2/lib --extra-library=ffi -L/nix/store/aja96fy2p65mwkd9qki8pgid8lafcpj9-cairo-riscv64-unknown-linux-gnu-1.18.4/lib --extra-library=cairo --extra-library=cairo-gobject -L/nix/store/k9y4yh2c4nyvczvjfni5kycdmlykajcw-spidermonkey-riscv64-unknown-linux-gnu-140.6.0/lib --extra-library=mozjs-140 --extra-library=readline -L/nix/store/g36jlal4m9csa70f3px8cij7w3j76pva-libxext-riscv64-unknown-linux-gnu-1.3.6/lib -L/nix/store/g3s075dkcchnxdzzri49h7y0w64bwcci-libx11-riscv64-unknown-linux-gnu-1.8.12/lib --extra-library=X11 --extra-library=Xext -L/nix/store/39vyijk5xmb59s8a3i8xv841ch79kb9y-gobject-introspection-riscv64-unknown-linux-gnu-1.86.0/lib --extra-library=girepository-1.0 --sources-top-dirs /build/gjs-1.86.0/ --sources-top-dirs /build/gjs-1.86.0/build/
Command '['/nix/store/z3q8rp1dcjyl0j3n9ps8cgwn4nm3q3zi-gobject-introspection-wrapped-1.86.0-dev/bin/g-ir-scanner-qemuwrapper', '/build/gjs-1.86.0/build/tmp-introspectu9j2hamx/GjsPrivate-1.0', '--introspect-dump=/build/gjs-1.86.0/build/tmp-introspectu9j2hamx/functions.txt,/build/gjs-1.86.0/build/tmp-introspectu9j2hamx/dump.xml']' died with <Signals.SIGSEGV: 11>.
[132/136] Generating installed-tests/js/libgjstesttools/GjsTestTools-1.0.gir with a custom command (wrapped by meson to set env)
[133/136] Linking target test/gjs-tests
[134/136] Linking target test/gjs-tests-internal
ninja: build stopped: subcommand failed.
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260109.9abe805`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/rcmh3pyadyy2rrv2xalgw9pcbfnw06j7-source`

### Notify maintainers

@bobby285271 @dasj19 @hedning @jtojnar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480547
