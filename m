From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.riscv64.thin-provisioning-tools
Date: Tue, 18 Nov 2025 03:13:17 +0000
Message-ID: <462766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462766
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Build the package

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: failed to run custom build command for `devicemapper-sys v0.3.2`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/devicemapper-sys-3bf69f654e8b62c5/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-env-changed=DEVMAPPER_NO_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=DEVMAPPER_STATIC
  cargo:rerun-if-env-changed=DEVMAPPER_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=SYSROOT
  cargo:rerun-if-env-changed=DEVMAPPER_STATIC
  cargo:rerun-if-env-changed=DEVMAPPER_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rustc-link-search=native=/nix/store/jw4n66yfi354srazxgix7nsyyw3gzma6-lvm2-2.03.35-lib/lib
  cargo:rustc-link-lib=devmapper
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG
  cargo:rerun-if-env-changed=PKG_CONFIG
  cargo:rerun-if-env-changed=DEVMAPPER_STATIC
  cargo:rerun-if-env-changed=DEVMAPPER_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
  cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_PATH
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:139:3: error:
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:145:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:145:24: error: expected ';' after top level declarator
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:146:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:147:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:148:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:149:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:149:26: error: expected ';' after top level declarator
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:150:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:151:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:152:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:153:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:153:26: error: expected ';' after top level declarator
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:154:1: error: unknown type name '__STD_TYPE'
  /nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:155:1: error: unknown type name '__STD_TYPE'
  fatal error: too many errors emitted, stopping now [-ferror-limit=]

  thread 'main' panicked at /build/thin-provisioning-tools-1.2.2-vendor/devicemapper-sys-0.3.2/build.rs:46:10:
  Could not generate dm.h bindings: ClangDiagnostic("/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/wordsize.h:22:3: error: unsupported ABI\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:139:3: error: \n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:145:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:145:24: error: expected ';' after top level declarator\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:146:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:147:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:148:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:149:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:149:26: error: expected ';' after top level declarator\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:150:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:151:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:152:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:153:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:153:26: error: expected ';' after top level declarator\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:154:1: error: unknown type name '__STD_TYPE'\n/nix/store/hr55c673xr2cw19frzmkqa3y60xvjdk9-glibc-riscv64-unknown-linux-gnu-2.40-66-dev/include/bits/types.h:155:1: error: unknown type name '__STD_TYPE'\nfatal error: too many errors emitted, stopping now [-ferror-limit=]\n")
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.11 (Xantusia), 25.11.20251002.6033412`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/ipyw6f3ah05zxy1imaydg5bmr8qmsiyc-source`

### Notify maintainers

No maintainers, last touched by @siraben and the ryantm bot

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462766
