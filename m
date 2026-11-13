From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb_{6_23,7_10,8_11,8_3,9_10}: moved to by-name, rocksdb_11_8: init at 11.8.1
Date: Fri, 13 Nov 2026 12:28:41 +0000
Message-ID: <587443.c6852903672@nixpkgs.nixlore.dev>
In-Reply-To: <587443@nixpkgs.nixlore.dev>
References: <587443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587443#issuecomment-6852903672
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587443`
Commit: `19d5760658b02e7bfac8e13628ac16cbe0daae30`

---
### `x86_64-linux`

  ⏩ 5 packages marked as broken and skipped:

- haskellPackages.corenlp-parser
- haskellPackages.glean-lsp
- haskellPackages.glean
- haskellPackages.lsm-tree
- haskellPackages.servant-auth-token-rocksdb

  ❌ 4 packages failed to build:

- python314Packages.sourmash
- stalwart_0_16
- python313Packages.sourmash
- surrealdb

  ✅ 36 packages built:

- autotier
- chickenPackages_5.chickenEggs.rocksdb
- electrs
- fulcrum
- blockbook
- haskellPackages.haskoin-node
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- haskellPackages.haskoin-store
- matrix-conduit
- matrix-continuwuity
- matrix-tuwunel
- polkadot
- prometheus-kvrocks-exporter
- ceph (libceph)
- blockstream-electrs
- rocksdb
- rocksdb_11_8
- rocksdb_6_23
- rocksdb_7_10
- rocksdb_8_11
- rocksdb_8_3
- rocksdb_9_10
- ceph-csi
- sambaFull (samba4Full)
- solana-agave
- solana-cli
- sortmerna
- stalwart-enterprise
- stalwart_0_15
- zenoh-backend-filesystem
- zenoh-backend-rocksdb
- stalwart_1_0
- qemu_full

---

Error logs: `x86_64-linux`

python314Packages.sourmash
<pre>  thread &#x27;main&#x27; (898) panicked at /build/sourmash-4.9.4-vendor/source-registry-0/zstd-sys-2.0.13+zstd.1.5.6/build.rs:47:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=&quot;1&quot; PKG_CONFIG_ALLOW_SYSTEM_LIBS=&quot;1&quot; &quot;pkg-config&quot; &quot;--static&quot; &quot;--libs&quot; &quot;--cflags&quot; &quot;libzstd&quot;`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`,
  or `pkg install pkg-config` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;12&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;maturin&quot; &quot;--features&quot; &quot;branchwater&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--locked&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/sourmash-4.9.4/src/core/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

stalwart_0_16
<pre>  cargo:rerun-if-env-changed=OPENSSL_DIR
  cargo:warning=Environment Variable found &#x27;OPENSSL_DIR&#x27;: &#x27;/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev&#x27;
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_INCLUDE_DIR
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=OPENSSL_LIB_DIR
  cargo:warning=Environment Variable found &#x27;OPENSSL_LIB_DIR&#x27;: &#x27;/nix/store/3h4ifcg10i9j0kj5c0cmas23v15pc7cl-openssl-3.5.9/lib&#x27;
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: No crypto library found in /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib
  Expected one of: libcrypto.a, libcrypto-awslc.a, libcrypto.so, libcrypto-awslc.so
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev: Failed to read /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (1506) panicked at /build/stalwart-0.16.27-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

python313Packages.sourmash
<pre>  thread &#x27;main&#x27; (941) panicked at /build/sourmash-4.9.4-vendor/source-registry-0/zstd-sys-2.0.13+zstd.1.5.6/build.rs:47:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=&quot;1&quot; PKG_CONFIG_ALLOW_SYSTEM_LIBS=&quot;1&quot; &quot;pkg-config&quot; &quot;--static&quot; &quot;--libs&quot; &quot;--cflags&quot; &quot;libzstd&quot;`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`,
  or `pkg install pkg-config` depending on your distribution.

  If you&#x27;ve already installed it, ensure the pkg-config command is one of the
  directories in the PATH environment variable.

  If you did not expect this build to link to a pre-installed system library,
  then check documentation of the zstd-sys crate for an option to
  build the library from source, or disable features or dependencies
  that require pkg-config.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;12&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;maturin&quot; &quot;--features&quot; &quot;branchwater&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--locked&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/sourmash-4.9.4/src/core/Cargo.toml&quot; &quot;--lib&quot; &quot;--crate-type&quot; &quot;cdylib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

surrealdb
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (1334) panicked at /build/surrealdb-3.0.0-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config:
  pkg-config exited with status code 1
  &gt; PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

</details
