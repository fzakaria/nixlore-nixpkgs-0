From: "Summanis" <Summanis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lact 0.9.1
Date: Mon, 27 Jul 2026 02:18:48 +0000
Message-ID: <546141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546141
X-GitHub-Login: Summanis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Update nixpkgs, currently on unstable-small

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339316967

### Relevant log output
```console
error: failed to run custom build command for `libdisplay-info-sys v0.3.0`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libdisplay-info-sys-4ef92b0dfa42fed2/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=/build/lact-0.9.1-vendor/source-registry-0/libdisplay-info-sys-0.3.0/Cargo.toml
  cargo:rerun-if-env-changed=LIBDISPLAY_INFO_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread 'main' (9608) panicked at /build/lact-0.9.1-vendor/source-registry-0/libdisplay-info-sys-0.3.0/build.rs:9:51:
  called `Result::unwrap()` on an `Err` value: PkgConfig(
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/wil1lmlm7rav8pj6nq1ah1yzkiwsrjfv-librsvg-2.62.3-dev/lib/pkgconfig:/nix/store/593rzz2xs5i67biyv2hz898j6v5ylms0-glib-2.88.1-dev/lib/pkgconfig:/nix/store/ydgdz8pf2in3rlb5agwkgr76vfrdf2s5-zlib-1.3.2-dev/share/pkgconfig:/nix/store/6hyghr8bpj6h9bavs8fp7v5w3qlc42i6-libffi-3.7.0-dev/lib/pkgconfig:/nix/store/kkx7d3mplnqb1p78xaabvbnmsci4k2fb-gdk-pixbuf-2.44.6-dev/lib/pkgconfig:/nix/store/9f05f6vx28rxqhj57b981l9xmh3c421h-libtiff-4.7.1-dev/lib/pkgconfig:/nix/store/bl7vidf1qb4c8f34gs92s1da73as5b8z-libjpeg-turbo-3.1.4.1-dev/lib/pkgconfig:/nix/store/vm13cagj8s0704qqj4crvca3hsm86jah-zstd-1.5.7-dev/lib/pkgconfig:/nix/store/cffm4gnmi0303pnnsfjmhqk55z987w8a-libdeflate-1.25/lib/pkgconfig:/nix/store/2ym1262372n15a3vwb0j89r3bs4qw7dg-xz-5.8.3-dev/lib/pkgconfig:/nix/store/i7vqdxgjwybyb1h790yrl37q485sj5kb-libwebp-1.6.0/lib/pkgconfig:/nix/store/652hh9lfhy54q45w2nhd6zlzc7z9ks0n-lerc-4.1.1-dev/lib/pkgconfig:/nix/store/c1zcwag5x9i24jj9nxv3dfn35ng33yn3-libpng-apng-1.6.58-dev/lib/pkgconfig:/nix/store/3h6xnv0614bd6q4x57sjlrxy0hhshkkg-cairo-1.18.4-dev/lib/pkgconfig:/nix/store/lp5dqcflpn6wnwnxcrv39yjsn45pwpys-fontconfig-2.18.1-dev/lib/pkgconfig:/nix/store/qmajm5vxiwziaw4d34d5mwiy39d65wj4-freetype-2.14.3-dev/lib/pkgconfig:/nix/store/g9233lb7899rdmaw3gr6jnc35g8jxhmi-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/xkjdypjdb61dqq0z79fdqd1mjhw3k3vi-brotli-1.2.0-dev/lib/pkgconfig:/nix/store/g0nnb14m078jyiwlhfmvj2jckz0cgmgx-expat-2.8.2-dev/lib/pkgconfig:/nix/store/456p4q4ka95c0i2i5hd5hfbinn1568s0-pixman-0.46.4/lib/pkgconfig:/nix/store/jhmp55f7pj4p0hw24d6c7zygsvgsv56a-libxext-1.3.7-dev/lib/pkgconfig:/nix/store/cnf77zjffsdyncsm7q2kgcsfi21hvbd8-xorgproto-2025.1/share/pkgconfig:/nix/store/fws1421cr8h1y4gb2wf66mr1c84005iv-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/b6wld0pjv5mqkdmp0xmjd5k830alq4w2-libxrender-0.9.12-dev/lib/pkgconfig:/nix/store/f7kgxfrak6yngbzj7gkzx7v7mq59fcml-libx11-1.8.13-dev/lib/pkgconfig:/nix/store/7w2z7kbvifnwg57divcmygmysqwa59s2-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/si1yh0sxp22fbd8qzghcfpd652cmna3a-gtk4-4.22.4-dev/lib/pkgconfig:/nix/store/jclpfrbf4f8vnnn5ydq0794sbvklmh9l-graphene-1.10.8-dev/lib/pkgconfig:/nix/store/i54snrx1bkzvzyil5ybzpgp6brviqbvd-pango-1.57.1-dev/lib/pkgconfig:/nix/store/ydrx7d5vkrzsa4jcjxihskxi1ydpwh3l-harfbuzz-13.2.1-dev/lib/pkgconfig:/nix/store/cq57xrw40gsph6x04y4y7jjbbns47hw4-graphite2-1.3.15-dev/lib/pkgconfig:/nix/store/z6b3vkjx6q5dr7yymalsxsld2z80vg2b-libxft-2.3.9-dev/lib/pkgconfig:/nix/store/0f7v73wfccb594s137p30fjj5gcpkwvx-wayland-1.26.0-dev/lib/pkgconfig:/nix/store/paydkfngzxsg56vnvzb6xgcd4zfkfjab-vulkan-loader-1.4.350.0-dev/lib/pkgconfig:/nix/store/kbyxscfkz9m9rxkqypbdmlmdw7z9j388-gsettings-desktop-schemas-50.1/share/pkgconfig:/nix/store/ajykaswbxicvggikr3g38f82s1f3c7fp-libadwaita-1.9.2-dev/lib/pkgconfig:/nix/store/b7x6chcrkkw0yx5ccrgl0lhzvxpfz9b2-libdisplay-info-0.4.0/lib/pkgconfig:/nix/store/7syv288j5rzlm6rzrl29h2skdakb82zf-libdrm-2.4.134-dev/lib/pkgconfig:/nix/store/cmwjnm3l05msn4lpggns77kh8ds95b9p-ocl-icd-2.3.5/lib/pkgconfig:/nix/store/7zq1x2mbzdszz8yr8wm1pyxaw3kvm65b-hwdata-0.409/share/pkgconfig:/nix/store/nhnbgll75q92z2py9alb5b1fmlzfgv6l-fuse-3.18.2-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libdisplay-info 'libdisplay-info >= 0.1.0' 'libdisplay-info < 0.4.0'

  pkg-config output:
    Requested 'libdisplay-info < 0.4.0' but version of libdisplay-info is 0.4.0
    You may find new versions of libdisplay-info at https://gitlab.freedesktop.org/emersion/libdisplay-info
```
### Additional context

lact has a cargo dependency of libdisplay-info-sys which has version requirements of >= 0.1.0, < 0.4.0 for libdisplay-info

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.4-cachyos, NixOS, 26.11 (Zokor), 26.11.20260724.33b11c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.8) 2.34.8`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@Atemu @cything @johnrtitor

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546141
