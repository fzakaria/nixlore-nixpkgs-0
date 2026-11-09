From: "sasek333" <sasek333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustdesk-flutter
Date: Mon, 09 Nov 2026 15:43:56 +0000
Message-ID: <585535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585535
X-GitHub-Login: sasek333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build the package

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352698643

### Relevant log output

```console
error: failed to run custom build command for `libsodium-sys v0.2.7`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libsodium-sys-1424ae58ed129480/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=SODIUM_LIB_DIR
  cargo:rerun-if-env-changed=SODIUM_SHARED
  cargo:rerun-if-env-changed=SODIUM_USE_PKG_CONFIG
  cargo:rerun-if-env-changed=SODIUM_DISABLE_PIE
  cargo:rerun-if-env-changed=LIBSODIUM_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=LIBSODIUM_STATIC
  cargo:rerun-if-env-changed=LIBSODIUM_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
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

  thread 'main' (5180) panicked at /build/rustdesk-1.5.0-vendor/source-registry-0/libsodium-sys-0.2.7/build.rs:116:13:

  Failed to run pkg-config:

  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/2v4yvkrdrkp6xnf37yamdv6pkkbzbpd0-librsvg-2.63.0-dev/lib/pkgconfig:/nix/store/5a6j8bvsg7w24ai8b8q6c7zn554s2h6p-glib-2.90.0-dev/lib/pkgconfig:/nix/store/5q0g4w5b65dnrwr1adq72hzdq29yawsd-zlib-1.3.2-dev/share/pkgconfig:/nix/store/aw8daxmlq6rcmhz0ydvhhi6adcaidw24-libffi-3.8.0-dev/lib/pkgconfig:/nix/store/xbrcrmh7ybwmrybdrvhd70zm4sp00696-gdk-pixbuf-2.44.8-dev/lib/pkgconfig:/nix/store/g8fj05d70cswkrqc46dv60f9898z2hhj-libtiff-4.7.2-dev/lib/pkgconfig:/nix/store/1jg84s7ibx4gjgzz355dgq8glksndvk8-libjpeg-turbo-3.2.0-dev/lib/pkgconfig:/nix/store/34mc2s7mv2gp2zahqi25ssqj2ajcyakb-zstd-1.5.7-dev/lib/pkgconfig:/nix/store/7pqd3hafa9cbcy426lnx4qnb05psr4mf-libdeflate-1.26/lib/pkgconfig:/nix/store/dmj9dfzvp5ck21n0d626y3vz35s9gzik-xz-5.8.4-dev/lib/pkgconfig:/nix/store/b0gpq7815bq5bssdv0fkk8kpxrnjhcbm-libwebp-1.6.0/lib/pkgconfig:/nix/store/zly0zcd3gnw5rqyj6vi4v86zbnd1kfb6-lerc-4.2.0-dev/lib/pkgconfig:/nix/store/lydp0w36a38j9dgnmqbwmpg7145m8cyh-libpng-apng-1.6.59-dev/lib/pkgconfig:/nix/store/dq7w1zmhbs1jznkk5phqni5j58hhqp1d-cairo-1.18.6-dev/lib/pkgconfig:/nix/store/51r2nmv3i8a6mzc6yy0wsrrmq7xbvfp1-fontconfig-2.18.3-dev/lib/pkgconfig:/nix/store/kzba48dmvy1kbdwqdvnnmy6x7chhwis0-freetype-2.14.3-dev/lib/pkgconfig:/nix/store/kjmgsnigdk34bmb5njr21ydhvjhahkba-bzip2-1.0.8-dev/lib/pkgconfig:/nix/store/b11l20f7n0cmac252f6wn9k6kdr3qrmz-brotli-1.2.1-dev/lib/pkgconfig:/nix/store/mmxfsz32l77sbid699y2hrck8q069chh-expat-2.9.0-dev/lib/pkgconfig:/nix/store/lc5vzk58j2xh96ckiklh7z820n3ym9y7-pixman-0.46.4/lib/pkgconfig:/nix/store/lr8whlalis66zlf1gv5fgd9kb3ifin5g-libxext-1.3.7-dev/lib/pkgconfig:/nix/store/vmk9saz7p9k5g94k6387qyfy4w1gl45c-xorgproto-2025.1/share/pkgconfig:/nix/store/rhhzcc32hljnq5kvfm9fc4lxcl6a2awh-libxau-1.0.12-dev/lib/pkgconfig:/nix/store/96vj05171pz0dr2l4abhsch577dsgikf-libxrender-0.9.13-dev/lib/pkgconfig:/nix/store/116jyy1j92hh36f1qpggp13f9cbhq0l9-libx11-1.8.14-dev/lib/pkgconfig:/nix/store/bf1anvk6n37w1pnhv9h8h9a0fpjrim4m-libxcb-1.17.0-dev/lib/pkgconfig:/nix/store/4z7akbxb9ikchklz8g540as70kcng2af-gtk+3-3.24.52-dev/lib/pkgconfig:/nix/store/7zjaq8gg3b95f1arw0mhz2jgcvb8vs5q-at-spi2-core-2.62.0-dev/lib/pkgconfig:/nix/store/v4nqzy8gwl5n71mlbygi9vpplbp4ww7w-dbus-1.16.2-dev/lib/pkgconfig:/nix/store/2bhdk690zgz75sivzsq8v5834b2ldjd1-fribidi-1.0.18-dev/lib/pkgconfig:/nix/store/k93nhk2b8g7ivwm66zma4d86fafabg3f-gsettings-desktop-schemas-51.0/share/pkgconfig:/nix/store/isbqybpac0n2v3cjsypx2zhrg9w6glnc-libice-1.1.2-dev/lib/pkgconfig:/nix/store/6p0apkwi1j4c796qgdg0jdbig921iygw-libsm-1.2.6-dev/lib/pkgconfig:/nix/store/cvmpjwbjg8wh41dgxlnvl8w04a248mlp-libxcomposite-0.4.7-dev/lib/pkgconfig:/nix/store/8kz3jnsg4xg83kx97drd63gnyjq5f3li-libxfixes-6.0.2-dev/lib/pkgconfig:/nix/store/04w65w967q2ml4zfibkmqyw23klbv8md-libxcursor-1.2.3-dev/lib/pkgconfig:/nix/store/didldd2ic95rij2d3239npz5f63kjxbq-libxdamage-1.1.7-dev/lib/pkgconfig:/nix/store/l2pzrx43a8ccn9nhvmynd280g0saskk0-libxi-1.8.4-dev/lib/pkgconfig:/nix/store/9zvbir9x39wgxzpp8k6sw9rzqv54z1mz-libxrandr-1.5.5-dev/lib/pkgconfig:/nix/store/31phr288gpff0w7xvyl6yzrn1hfzm9pz-pango-1.58.2-dev/lib/pkgconfig:/nix/store/qrwljh7in0xna8i06q1i28sm2w0m06c0-harfbuzz-14.5.1-dev/lib/pkgconfig:/nix/store/d9lbih9xgvmhnhsdv38f7586fcs62xwd-graphite2-1.3.15-dev/lib/pkgconfig:/nix/store/1lspqbxfgy4w0xm6anzs8w3mmb0nya0k-libxft-2.3.9-dev/lib/pkgconfig:/nix/store/2mwa4dwl85hpqjsc8m92k3bqviqm5c1n-libglvnd-1.7.0-dev/lib/pkgconfig:/nix/store/grbq7fwfcr8x1gkfy9a8hg40kknk7q6h-wayland-1.26.0-dev/lib/pkgconfig:/nix/store/xx5sfvfkik0gfrk7n59zdps2kv3xpnll-wayland-protocols-1.50/share/pkgconfig:/nix/store/nmy7fh6hc5j120msrgxlsg33cl606gl2-libxinerama-1.1.6-dev/lib/pkgconfig:/nix/store/l5fz4v5r50m77l4f9c18wxdnwhrz95cg-cups-2.4.19-dev/lib/pkgconfig:/nix/store/fs234b3nv0bv3jij5nf6jkpj5n575g8i-gmp-with-cxx-6.3.0-dev/lib/pkgconfig:/nix/store/ibqddbmvdclaiilx3ycxlsa84c060qb4-ffmpeg-7.1.5-dev/lib/pkgconfig:/nix/store/j9z4yvzs9159ghmqhai78lw4i87zl4yz-fuse-3.18.2-dev/lib/pkgconfig:/nix/store/lkm7cpy682scmylxgklk2yxvxgw4jr8r-gst-plugins-base-1.28.8-dev/lib/pkgconfig:/nix/store/165gcl8h0lb1cax20wss09c8iv3ny7h9-gstreamer-1.28.8-dev/lib/pkgconfig:/nix/store/b8jyi5k3bi2hh12wfchbjgb2hpk9yj8m-libdrm-2.4.134-dev/lib/pkgconfig:/nix/store/2nxx4nyf7i5a9gbcq7wm6qy9bhx5c6by-libxtst-1.2.6/lib/pkgconfig:/nix/store/4yw73wyxpxfs7aca4ym9rxpr8q47nhwr-libaom-3.15.2-dev/lib/pkgconfig:/nix/store/qsdji3dladgx2549d8v6046vl3nm3zab-libvmaf-3.0.0-dev/lib/pkgconfig:/nix/store/a1p6b3yc4jf8iblnmw6f5kg5rlqywwis-libopus-1.6.1-dev/lib/pkgconfig:/nix/store/lzq1h6ybqgilxqyh2h1r1j0d6a5aka53-libpulseaudio-17.0-dev/lib/pkgconfig:/nix/store/vksn46r5hvlq1257kxlxm2jwvh0k4j8n-libcap-2.78-dev/lib/pkgconfig:/nix/store/q0hlgmwc9fa41nbyk8fiy4yxaps8bvig-libva-2.24.1-dev/lib/pkgconfig:/nix/store/1k2sdx0zp48vj98q0ncvwpan1fmxz20z-libvdpau-1.5-dev/lib/pkgconfig:/nix/store/b4bxsj2sdws1mpfsg9q56w292flzwsb1-libvpx-1.17.0-dev/lib/pkgconfig:/nix/store/441afl2yjmqxkr6an8kss7pnrqqh7lq6-pipewire-1.6.11-dev/lib/pkgconfig:/nix/store/3wsvmnw5q6615fmasaca8bdwdiaq0zgp-libxkbcommon-1.13.2-dev/lib/pkgconfig:/nix/store/lksdqrp9qcgk4ln5pavjm32q8z8ymrv7-libyuv-1908/lib/pkgconfig:/nix/store/ajn83h1fdvxjv69fg1fpi6wcmhbkmzh3-linux-pam-1.7.2/lib/pkgconfig:/nix/store/ya8bbq7j1rqmgpr94908q0h1m87305qw-xdotool-4.20260303.1/lib/pkgconfig:/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig:/nix/store/dys9rdnl2lz1flpjcjd50x1wjwkv0j91-wayland-scanner-1.26.0-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --libs --cflags libsodium

  The system library `libsodium` required by crate `libsodium-sys` was not found.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.11 (Zokor), 26.11.20261030.1c89083`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/cm5m4hjjh37s6z82rwa0vhkbcga3m8bq-source`

### Notify maintainers

@ocfox 
@Leixb 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/585535
