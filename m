From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mihomo-tui
Date: Thu, 12 Nov 2026 06:04:54 +0000
Message-ID: <587043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587043
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/rya39nf5b5q308r6sb04vjxi7li332dx-mihomo-tui-0.6.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/w0nxb3gkcpm02fbfnlgzm1b8h631fl3c-mihomo-tui-0.6.0
       Last 25 log lines:
       >   cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_STATIC
       >   cargo:rerun-if-env-changed=LIBCRYPTO_AWSLC_DYNAMIC
       >   cargo:rerun-if-env-changed=PKG_CONFIG_ALL_STATIC
       >   cargo:rerun-if-env-changed=PKG_CONFIG_ALL_DYNAMIC
       >   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_PATH_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_PATH
       >   cargo:rerun-if-env-changed=PKG_CONFIG_PATH
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
       >   cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
       >   cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
       >
       >   --- stderr
       >
       >   thread 'main' (1412) panicked at /build/mihomo-tui-0.6.0-vendor/source-registry-0/aws-lc-sys-0.47.0/builder/main.rs:751:9:
       >   AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
       >   Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
       >   Re-run with `-vv` to see why each discovered candidate was rejected.
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

```

mihono-tui build failure on latest unstable, I think this is due to https://github.com/NixOS/nixpkgs/pull/537108

cc @potoo0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/587043
