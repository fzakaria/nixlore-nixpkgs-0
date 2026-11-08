From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio: 3.11.0 -> 3.12.0
Date: Sun, 08 Nov 2026 00:10:31 +0000
Message-ID: <582712.c6714870683@nixpkgs.nixlore.dev>
In-Reply-To: <582712@nixpkgs.nixlore.dev>
References: <582712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582712#issuecomment-6714870683
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582712`
Commit: `c95e9c2f6703ffd41ac4bd44011ec10c425eca42`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- wealthfolio

---

wealthfolio
<pre>  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (6004) panicked at /build/wealthfolio-3.12.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
