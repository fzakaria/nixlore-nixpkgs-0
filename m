From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crates-tui, vimPlugins.vim-clap, vimPlugins.kenjutu-nvim: fix build with system libraries
Date: Wed, 11 Nov 2026 15:14:29 +0000
Message-ID: <586736.c6799586555@nixpkgs.nixlore.dev>
In-Reply-To: <586736@nixpkgs.nixlore.dev>
References: <586736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586736#issuecomment-6799586555
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586736`
Commit: `3ce4f294a2b15ba2280deff6b3fa44cd06c5f8de`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python313Packages.lancedb
- python314Packages.lancedb
- crewai
- python313Packages.crewai
- python314Packages.crewai

  ✅ 3 packages built:

- crates-tui
- vimPlugins.vim-clap
- vimPlugins.kenjutu-nvim

---
### `aarch64-linux`

  ❌ 5 packages failed to build:

- python314Packages.lancedb
- python313Packages.lancedb
- python313Packages.crewai
- crewai
- python314Packages.crewai

  ✅ 2 packages built:

- vimPlugins.vim-clap
- vimPlugins.kenjutu-nvim

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.lancedb
- python314Packages.lancedb

  ✅ 3 packages built:

- crates-tui
- vimPlugins.vim-clap
- vimPlugins.kenjutu-nvim

---

python313Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/pkgconfig
      - /nix/store/adiyhly3161q7q857959hzc905pi9zdc-python3.13-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;64&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/pkgconfig
      - /nix/store/pbaghawc5fpv615wfa0l8rdiq2z9f040-python3.14-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;64&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

---

python314Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/8xjxipkd0crzb8fg0w5al4f5ixaywmnp-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/lib/pkgconfig
      - /nix/store/j0r9hfj1ii5prj6n527gjzbyxdrnvns7-python3.14-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/9zyabiswyisqky2gd1d3z1ig5rm7dd94-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;20&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python313Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/8xjxipkd0crzb8fg0w5al4f5ixaywmnp-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/lib/pkgconfig
      - /nix/store/f1wlx31k8fzz071la6ymcdbwar3dldfv-python3.13-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/f97h3nihw6i6wwwkxk2yd033bvmy7m3f-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;12&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

---

python313Packages.lancedb
<pre>  cargo:rerun-if-env-changed=PKG_CONFIG_LIBDIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64-apple-darwin
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR_aarch64_apple_darwin
  cargo:rerun-if-env-changed=HOST_PKG_CONFIG_SYSROOT_DIR
  cargo:rerun-if-env-changed=PKG_CONFIG_SYSROOT_DIR
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev: Failed to read /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
  cargo:warning=Only dynamic crypto library found in system install; using dynamic linking.
  cargo:warning=Ignoring candidate AWS-LC at /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev: Failed to read /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)

  --- stderr

  thread &#x27;main&#x27; (6311505) panicked at /nix/var/nix/builds/nix-58650-3975961256/lancedb-0.40.0-vendor/source-registry-0/aws-lc-sys-0.45.0/builder/main.rs:767:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}target-cpu=apple-m1\u{1f}-C\u{1f}target-feature=+neon,+fp16,+fhm,+dotprod\u{1f}-Wclippy::all\u{1f}-Wclippy::style\u{1f}-Wclippy::fallible_impl_from\u{1f}-Wclippy::manual_let_else\u{1f}-Wclippy::redundant_pub_crate\u{1f}-Wclippy::string_add_assign\u{1f}-Wclippy::string_add\u{1f}-Wclippy::string_lit_as_bytes\u{1f}-Wclippy::implicit_clone\u{1f}-Wclippy::use_self\u{1f}-Dclippy::cargo\u{1f}-Dclippy::dbg_macro\u{1f}-Aclippy::multiple-crate-versions\u{1f}-Aclippy::wildcard_dependencies\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.13-64bit&quot; PYO3_PYTHON=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/h6hvazn2xcwak078z715jclval02d3dl-python3-3.13.18/bin/python3.13&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;4&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-58650-3975961256/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/lancedb._lancedb.abi3.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>

python314Packages.lancedb
<pre>  pkg-config output:
    Package libzstd was not found in the pkg-config search path.
    Perhaps you should add the directory containing `libzstd.pc&#x27;
    to the PKG_CONFIG_PATH environment variable
    No package &#x27;libzstd&#x27; found

  The system library `libzstd` required by crate `zstd-sys` was not found.
  The file `libzstd.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/ckyrappyk5ap81c6ci1zcpcazdp7zwbq-openssl-3.5.9-dev/lib/pkgconfig
      - /nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/lib/pkgconfig
      - /nix/store/j4yqxlz4whri5d3jj8kmxvnha2z5dfjm-python3.14-numpy-2.5.4/lib/pkgconfig

  HINT: you may need to install a package such as libzstd, libzstd-dev or libzstd-devel.

  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO CARGO_ENCODED_RUSTFLAGS=&quot;-Cforce-frame-pointers=yes\u{1f}-C\u{1f}target-cpu=apple-m1\u{1f}-C\u{1f}target-feature=+neon,+fp16,+fhm,+dotprod\u{1f}-Wclippy::all\u{1f}-Wclippy::style\u{1f}-Wclippy::fallible_impl_from\u{1f}-Wclippy::manual_let_else\u{1f}-Wclippy::redundant_pub_crate\u{1f}-Wclippy::string_add_assign\u{1f}-Wclippy::string_add\u{1f}-Wclippy::string_lit_as_bytes\u{1f}-Wclippy::implicit_clone\u{1f}-Wclippy::use_self\u{1f}-Dclippy::cargo\u{1f}-Dclippy::dbg_macro\u{1f}-Aclippy::multiple-crate-versions\u{1f}-Aclippy::wildcard_dependencies\u{1f}-C\u{1f}link-arg=-undefined\u{1f}-C\u{1f}link-arg=dynamic_lookup&quot; PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;2&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-apple-darwin&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/nix/var/nix/builds/nix-50273-251147482/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;link-args=-Wl,-install_name,@rpath/lancedb._lancedb.abi3.so&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
