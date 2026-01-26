From: "jack10011101" <jack10011101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blivet-gui: compiling libblkid-rs for tratisd failed
Date: Mon, 26 Jan 2026 16:10:01 +0000
Message-ID: <484063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484063
X-GitHub-Login: jack10011101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I just installed nix on Fedora. I installed some packages via nix without any issue.

But when I try to install `blivet-gui` via below command:

> nix-shell -p blivet-gui

It gets error.

### Steps to reproduce

nix-shell -p blivet-gui

### Expected behaviour

Installation shoud be finished successfully.

### Screenshots

_No response_

### Relevant log output

```console
these 3 derivations will be built:
  /nix/store/8ifk2sqrx972xc29f2ry74vzwxl1yszj-stratisd-3.8.6.drv
  /nix/store/xw3xxai1j8a97bryyjs4s0n4xmqnxx31-python3.13-blivet-3.12.1.drv
  /nix/store/s22iz9wmmssl25a0p8p13ca07pdwnf44-blivet-gui-2.6.0.drv
building '/nix/store/8ifk2sqrx972xc29f2ry74vzwxl1yszj-stratisd-3.8.6.drv'...
Using udevCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/ww7ziv299lcf12x000xfyq16iy1crhz4-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash PREFIX=/nix/store/0hvw10qm9l3vphazl1izkqm2zcxg12xg-stratisd-3.8.6 INSTALL=install build-all
PKG_CONFIG_ALLOW_CROSS=1 \
RUSTFLAGS=" " \
cargo build --release \
--bin=stratisd \

   Compiling proc-macro2 v1.0.87
   Compiling unicode-ident v1.0.9
   Compiling pkg-config v0.3.31
   Compiling memchr v2.5.0
   Compiling libc v0.2.174
   Compiling glob v0.3.1
   Compiling prettyplease v0.2.22
   Compiling cfg-if v1.0.0
   Compiling minimal-lexical v0.2.1
   Compiling bindgen v0.72.1
   Compiling shlex v1.3.0
   Compiling regex-syntax v0.7.2
   Compiling either v1.8.1
   Compiling bitflags v2.9.3
   Compiling rustc-hash v2.1.1
   Compiling log v0.4.27
   Compiling semver v1.0.17
   Compiling autocfg v1.1.0
   Compiling libloading v0.7.4
   Compiling serde v1.0.188
   Compiling version_check v0.9.4
   Compiling itertools v0.10.5
   Compiling cc v1.2.19
   Compiling typenum v1.16.0
   Compiling utf8parse v0.2.1
   Compiling zerocopy v0.8.18
   Compiling getrandom v0.3.1
   Compiling anstyle-parse v0.2.1
   Compiling colorchoice v1.0.0
   Compiling anstyle v1.0.6
   Compiling num-traits v0.2.15
   Compiling anstyle-query v1.0.0
   Compiling generic-array v0.14.9
   Compiling memoffset v0.9.0
   Compiling clang-sys v1.6.1
   Compiling rustix v0.38.42
   Compiling cfg_aliases v0.2.1
   Compiling futures-core v0.3.31
   Compiling pin-project-lite v0.2.16
   Compiling futures-sink v0.3.31
   Compiling nix v0.30.1
   Compiling anstream v0.6.13
   Compiling futures-channel v0.3.31
   Compiling serde_json v1.0.97
   Compiling ppv-lite86 v0.2.17
   Compiling nom v7.1.3
   Compiling iana-time-zone v0.1.57
   Compiling rustversion v1.0.18
   Compiling aho-corasick v1.0.2
   Compiling quote v1.0.37
   Compiling libdbus-sys v0.2.5
   Compiling libudev-sys v0.1.4
   Compiling syn v2.0.79
   Compiling futures-task v0.3.31
   Compiling once_cell v1.19.0
   Compiling slab v0.4.11
   Compiling pin-utils v0.1.0
   Compiling adler2 v2.0.1
   Compiling linux-raw-sys v0.4.14
   Compiling futures-io v0.3.31
   Compiling miniz_oxide v0.8.9
   Compiling libcryptsetup-rs v0.13.2
   Compiling crc32fast v1.4.2
   Compiling humantime v2.1.0
   Compiling procfs v0.17.0
   Compiling clap_lex v0.7.4
   Compiling async-trait v0.1.68
   Compiling hex v0.4.3
   Compiling regex v1.8.4
   Compiling chrono v0.4.26
   Compiling strsim v0.11.1
   Compiling ryu v1.0.13
   Compiling itoa v1.0.6
   Compiling clap_builder v4.5.13
   Compiling flate2 v1.1.2
   Compiling stratisd v3.8.6 (/build/source)
   Compiling getrandom v0.2.10
   Compiling block-buffer v0.10.4
   Compiling crypto-common v0.1.6
   Compiling rand_core v0.9.1
   Compiling mio v1.0.3
   Compiling digest v0.10.7
   Compiling signal-hook-registry v1.4.1
   Compiling rand_chacha v0.9.0
   Compiling dbus v0.9.7
   Compiling per-thread-mutex v0.1.4
   Compiling socket2 v0.6.0
   Compiling cexpr v0.6.0
   Compiling crc-catalog v2.2.0
   Compiling rand v0.9.0
   Compiling procfs-core v0.17.0
   Compiling fastrand v2.3.0
   Compiling hashbrown v0.15.2
   Compiling heck v0.5.0
   Compiling retry v2.0.0
   Compiling cpufeatures v0.2.8
   Compiling equivalent v1.0.1
   Compiling sha2 v0.10.7
   Compiling crc v3.0.1
   Compiling libudev v0.3.0
   Compiling itertools v0.14.0
   Compiling env_filter v0.1.0
   Compiling byteorder v1.4.3
   Compiling iocuddle v0.1.1
   Compiling strum v0.27.1
   Compiling env_logger v0.11.2
   Compiling indexmap v2.7.1
   Compiling data-encoding v2.4.0
   Compiling uuid v1.3.4
   Compiling clap v4.5.13
   Compiling tempfile v3.14.0
   Compiling dbus-tree v0.9.2
   Compiling futures-macro v0.3.31
   Compiling tokio-macros v2.5.0
   Compiling strum_macros v0.27.1
   Compiling serde_derive v1.0.188
   Compiling stratisd_proc_macros v0.2.2 (/build/source/stratisd_proc_macros)
   Compiling tokio v1.47.1
   Compiling futures-util v0.3.31
   Compiling futures-executor v0.3.31
   Compiling futures v0.3.31
   Compiling devicemapper-sys v0.3.3
   Compiling libcryptsetup-rs-sys v0.6.1
   Compiling libblkid-rs-sys v0.3.3
   Compiling devicemapper v0.34.5
   Compiling libblkid-rs v0.4.0
    Finished `release` profile [optimized] target(s) in 47.13s
PKG_CONFIG_ALLOW_CROSS=1 \
RUSTFLAGS=" " \
cargo build --release \
--bin=stratis-min --bin=stratisd-min \
--no-default-features --features engine,min,systemd_compat 
   Compiling stratisd v3.8.6 (/build/source)
   Compiling termios v0.3.3
error: unused import: `print_table`
  --> src/jsonrpc/client/key.rs:12:5
   |
12 |     print_table,
   |     ^^^^^^^^^^^
   |
   = note: `-D unused-imports` implied by `-D unused`
   = help: to override `-D unused` add `#[allow(unused_imports)]`

error: unused import: `print_table`
  --> src/jsonrpc/client/pool.rs:17:5
   |
17 |     print_table,
   |     ^^^^^^^^^^^

error: could not compile `stratisd` (lib) due to 2 previous errors
make: *** [Makefile:165: build-min] Error 101
error: Cannot build '/nix/store/8ifk2sqrx972xc29f2ry74vzwxl1yszj-stratisd-3.8.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0hvw10qm9l3vphazl1izkqm2zcxg12xg-stratisd-3.8.6
         /nix/store/rprz2qdlf8caay9w90yl3zncx5ynkfhc-stratisd-3.8.6-initrd
error: Cannot build '/nix/store/xw3xxai1j8a97bryyjs4s0n4xmqnxx31-python3.13-blivet-3.12.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dr56vyl8sc4rgyp1gmwi6q9bxlf3iysy-python3.13-blivet-3.12.1-dist
         /nix/store/qj69q4bdxwcrb3incg9vh1hxhihrgywq-python3.13-blivet-3.12.1
error: Build failed due to failed dependency
error: Cannot build '/nix/store/s22iz9wmmssl25a0p8p13ca07pdwnf44-blivet-gui-2.6.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/22m8g64fsrzgw0cp6pn0pjj2rj3gmbd4-blivet-gui-2.6.0-dist
         /nix/store/kpbcmc6g3d6zvvaf40xa73v7v531dkbh-blivet-gui-2.6.0
error: Build failed due to failed dependency
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6-200.fc43.x86_64, Fedora Linux, 43 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1`
 - nixpkgs: `/nix/store/wcfq7vbca0qmxphmibwnivj917h8i0mh-nixpkgs/nixpkgs`

### Notify maintainers

@CyberShadow @NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484063
