From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytensor: 3.3.7 -> 3.3.8
Date: Sun, 08 Nov 2026 14:01:02 +0000
Message-ID: <584911.c6722420782@nixpkgs.nixlore.dev>
In-Reply-To: <584911@nixpkgs.nixlore.dev>
References: <584911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584911#issuecomment-6722420782
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584911`
Commit: `999e8c2436d659b6566b44884995a36add1bb4c0`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.nutpie

  ✅ 5 packages built:

- python313Packages.pytensor
- python314Packages.pytensor
- python313Packages.pymc
- python314Packages.pymc
- python313Packages.bambi

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python313Packages.nutpie

  ✅ 5 packages built:

- python313Packages.pytensor
- python314Packages.pytensor
- python314Packages.pymc
- python313Packages.pymc
- python313Packages.bambi

---
### `aarch64-darwin`

  ✅ 4 packages built:

- python314Packages.pytensor
- python313Packages.pytensor
- python314Packages.pymc
- python313Packages.pymc

---

python313Packages.nutpie
<pre>  thread &#x27;main&#x27; (2656) panicked at /build/nutpie-0.16.11-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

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
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;64&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

---

python313Packages.nutpie
<pre>  thread &#x27;main&#x27; (1881) panicked at /build/nutpie-0.16.11-vendor/source-registry-0/zstd-sys-2.0.16+zstd.1.5.7/build.rs:60:10:
  Can&#x27;t probe for zstd in pkg-config: Could not run `PKG_CONFIG_ALLOW_SYSTEM_LIBS=1 PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 pkg-config --static --libs --cflags libzstd`
  The pkg-config command could not be found.

  Most likely, you need to install a pkg-config package for your OS.
  Try `apt install pkg-config`, or `yum install pkg-config`, or `brew install pkgconf`
  or `pkg install pkg-config`, or `apk add pkgconfig` depending on your distribution.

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
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;20&quot; &quot;--profile&quot; &quot;release&quot; &quot;--features&quot; &quot;pyo3/extension-module&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
