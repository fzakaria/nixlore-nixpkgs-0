From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyiceberg-core: 0.10.1 -> 0.11.0
Date: Sun, 08 Nov 2026 15:20:39 +0000
Message-ID: <583822.c6723271612@nixpkgs.nixlore.dev>
In-Reply-To: <583822@nixpkgs.nixlore.dev>
References: <583822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583822#issuecomment-6723271612
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583822`
Commit: `b412d7344610f9babc29d78adc0fc97ac5acf2a8`

---
### `x86_64-linux`

  ❌ 49 packages failed to build:

- exegol
- crewai
- python313Packages.pyiceberg-core
- contact
- cgt-calc
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- markitdown
- python313Packages.pandas-stubs
- python313Packages.mlcroissant
- python314Packages.meshtastic
- python313Packages.pandera
- python314Packages.pandas-stubs
- python313Packages.pandantic
- python314Packages.pandera
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.pdfplumber
- pandera
- tocpdf
- python314Packages.mlcroissant
- python313Packages.meshtastic
- python313Packages.pdfplumber
- apache-airflow
- python313Packages.daft
- python314Packages.crewai
- aclpubcheck
- python314Packages.layoutparser
- meshtastic
- python313Packages.crewai
- python314Packages.unstructured-inference
- python314Packages.pandantic
- python313Packages.tensorflow-datasets
- python313Packages.dm-sonnet
- python313Packages.markitdown
- python313Packages.clu
- python314Packages.markitdown
- markitdown-mcp
- hindsight-api-slim
- python314Packages.daft
- unstructured-api
- python313Packages.layoutparser
- convertx
- python313Packages.unstructured-inference
- adscan
- alpaca

---
### `aarch64-linux`

  ❌ 38 packages failed to build:

- apache-airflow
- exegol
- python313Packages.pyiceberg-core
- meshtastic
- crewai
- markitdown-mcp
- python314Packages.pandas-stubs
- python313Packages.pyiceberg
- python314Packages.mlcroissant
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.pdfplumber
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.meshtastic
- contact
- python314Packages.pandantic
- python314Packages.pandera
- cgt-calc
- pandera
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.meshtastic
- convertx
- python313Packages.pandera
- tocpdf
- aclpubcheck
- python313Packages.mlcroissant
- python314Packages.layoutparser
- python313Packages.pdfplumber
- alpaca
- python313Packages.crewai
- python314Packages.crewai
- python313Packages.daft
- python313Packages.layoutparser
- python314Packages.daft

---
### `aarch64-darwin`

  ❌ 36 packages failed to build:

- python313Packages.pyiceberg
- python313Packages.pyiceberg-core
- exegol
- python313Packages.storage3
- python313Packages.daft
- python313Packages.supabase
- pandera
- apache-airflow
- python314Packages.mlcroissant
- python314Packages.pandera
- python313Packages.pandas-stubs
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.pandas-stubs
- python314Packages.supabase
- python313Packages.pandantic
- python313Packages.mlcroissant
- python314Packages.daft
- python314Packages.pdfplumber
- python314Packages.layoutparser
- python314Packages.pandantic
- tocpdf
- aclpubcheck
- markitdown
- python314Packages.unstructured-inference
- cgt-calc
- python313Packages.pdfplumber
- python313Packages.layoutparser
- python314Packages.markitdown
- python313Packages.markitdown
- python313Packages.pandera
- python313Packages.unstructured-inference
- unstructured-api
- hindsight-api-slim
- markitdown-mcp

---

python313Packages.pyiceberg-core
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (4123) panicked at /build/pyiceberg-core-0.11.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;64&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--config&quot; &quot;profile.release.lto=\&quot;thin\&quot;&quot; &quot;--config&quot; &quot;profile.release.codegen-units=1&quot; &quot;--config&quot; &quot;profile.release.opt-level=\&quot;z\&quot;&quot; &quot;--config&quot; &quot;profile.release.strip=true&quot; &quot;--manifest-path&quot; &quot;/build/source/bindings/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.pyiceberg-core
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (4253) panicked at /build/pyiceberg-core-0.11.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;64&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--config&quot; &quot;profile.release.lto=\&quot;thin\&quot;&quot; &quot;--config&quot; &quot;profile.release.codegen-units=1&quot; &quot;--config&quot; &quot;profile.release.opt-level=\&quot;z\&quot;&quot; &quot;--config&quot; &quot;profile.release.strip=true&quot; &quot;--manifest-path&quot; &quot;/build/source/bindings/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

---

python313Packages.pyiceberg-core
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (3115) panicked at /build/pyiceberg-core-0.11.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;20&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--config&quot; &quot;profile.release.lto=\&quot;thin\&quot;&quot; &quot;--config&quot; &quot;profile.release.codegen-units=1&quot; &quot;--config&quot; &quot;profile.release.opt-level=\&quot;z\&quot;&quot; &quot;--config&quot; &quot;profile.release.strip=true&quot; &quot;--manifest-path&quot; &quot;/build/source/bindings/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.pyiceberg-core
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-unknown-linux-gnu
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (3352) panicked at /build/pyiceberg-core-0.11.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;20&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--config&quot; &quot;profile.release.lto=\&quot;thin\&quot;&quot; &quot;--config&quot; &quot;profile.release.codegen-units=1&quot; &quot;--config&quot; &quot;profile.release.opt-level=\&quot;z\&quot;&quot; &quot;--config&quot; &quot;profile.release.strip=true&quot; &quot;--manifest-path&quot; &quot;/build/source/bindings/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

---

python313Packages.pyiceberg-core
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (3944704) panicked at /nix/var/nix/builds/nix-96853-3545566692/pyiceberg-core-0.11.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;4&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--config&quot; &quot;profile.release.lto=\&quot;thin\&quot;&quot; &quot;--config&quot; &quot;profile.release.codegen-units=1&quot; &quot;--config&quot; &quot;profile.release.opt-level=\&quot;z\&quot;&quot; &quot;--config&quot; &quot;profile.release.strip=true&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-96853-3545566692/source/bindings/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/pyiceberg_core.pyiceberg_core_rust.abi3.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.pyiceberg-core
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR

  --- stderr

  thread &#x27;main&#x27; (7818726) panicked at /nix/var/nix/builds/nix-90241-552716288/pyiceberg-core-0.11.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;2&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--config&quot; &quot;profile.release.lto=\&quot;thin\&quot;&quot; &quot;--config&quot; &quot;profile.release.codegen-units=1&quot; &quot;--config&quot; &quot;profile.release.opt-level=\&quot;z\&quot;&quot; &quot;--config&quot; &quot;profile.release.strip=true&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-90241-552716288/source/bindings/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/pyiceberg_core.pyiceberg_core_rust.abi3.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
