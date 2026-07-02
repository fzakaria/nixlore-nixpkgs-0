From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pylance: 7.0.0 -> 8.0.0
Date: Thu, 02 Jul 2026 15:43:09 +0000
Message-ID: <537458.c4867575325@nixpkgs.nixlore.dev>
In-Reply-To: <537458@nixpkgs.nixlore.dev>
References: <537458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537458#issuecomment-4867575325
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537458`
Commit: `55456f1c1508be1487d6b9074b7e1fe04864a8dc`

---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python313Packages.lance-namespace
- python313Packages.lance-namespace-urllib3-client
- python313Packages.lance-namespace-urllib3-client.dist
- python313Packages.lance-namespace.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.lance-namespace
- python314Packages.lance-namespace-urllib3-client
- python314Packages.lance-namespace-urllib3-client.dist
- python314Packages.lance-namespace.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.pylance
- python314Packages.pylance.dist

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.pylance
- python314Packages.pylance.dist

  :white_check_mark: 10 packages built:

- python313Packages.lance-namespace
- python313Packages.lance-namespace-urllib3-client
- python313Packages.lance-namespace-urllib3-client.dist
- python313Packages.lance-namespace.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python314Packages.lance-namespace
- python314Packages.lance-namespace-urllib3-client
- python314Packages.lance-namespace-urllib3-client.dist
- python314Packages.lance-namespace.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.lance-namespace-urllib3-client
- python313Packages.lance-namespace-urllib3-client.dist
- python314Packages.lance-namespace-urllib3-client
- python314Packages.lance-namespace-urllib3-client.dist

---
### `aarch64-darwin`

  :white_check_mark: 16 packages built:

- python313Packages.lance-namespace
- python313Packages.lance-namespace-urllib3-client
- python313Packages.lance-namespace-urllib3-client.dist
- python313Packages.lance-namespace.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python314Packages.lance-namespace
- python314Packages.lance-namespace-urllib3-client
- python314Packages.lance-namespace-urllib3-client.dist
- python314Packages.lance-namespace.dist
- python314Packages.lancedb
- python314Packages.lancedb.dist
- python314Packages.pylance
- python314Packages.pylance.dist

---

Error logs: `aarch64-linux`

python313Packages.lancedb
<pre>   Compiling async_cell v0.2.3
   Compiling utf8parse v0.2.2
   Compiling anstyle-parse v1.0.0
   Compiling axum v0.7.9
   Compiling tower-http v0.5.2
   Compiling snafu-derive v0.8.9
   Compiling colorchoice v1.0.5
   Compiling is_terminal_polyfill v1.70.2
   Compiling anstyle v1.0.14
   Compiling anstyle-query v1.1.5
   Compiling anstream v1.0.0
   Compiling lance-testing v6.0.0
   Compiling snafu v0.8.9
   Compiling env_filter v1.0.1
   Compiling lancedb-python v0.32.0 (/build/source/python)
   Compiling pyo3-async-runtimes-macros v0.28.0
   Compiling env_logger v0.11.10
   Compiling pyo3-async-runtimes v0.28.0
   Compiling lance-namespace-impls v6.0.0
   Compiling lancedb v0.28.0-beta.11 (/build/source/rust/lancedb)</pre>

python314Packages.pylance
<pre>   Compiling permutation v0.4.1
   Compiling matchit v0.7.3
   Compiling datafusion-proto v53.1.0
   Compiling axum v0.7.9
   Compiling async-ffi v0.5.0
   Compiling env_filter v1.0.1
   Compiling tower-http v0.5.2
   Compiling env_logger v0.11.10
   Compiling tracing-chrome v0.7.2
   Compiling pythonize v0.28.0
   Compiling datafusion-ffi v53.1.0
   Compiling lance-namespace-impls v8.0.0 (/build/source/rust/lance-namespace-impls)
   Compiling pylance v8.0.0 (/build/source/python)
error: could not compile `pylance` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name lance --edition=2024 src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type cdylib --emit=dep-info,link -C opt-level=3 -C lto=thin -C codegen-units=1 &#x27;--deny=clippy::disallowed_macros&#x27; --cfg &#x27;feature=&quot;default&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;datagen&quot;, &quot;default&quot;, &quot;fp16kernels&quot;, &quot;lance-datagen&quot;))&#x27; -C metadata=55dfa947822cd41c --out-dir /build/source/python/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/lx4f4lvm5hrbxbils30ssjal1jz9yxgh-gcc-wrapper-15.2.0/bin/cc -C strip=debuginfo -L dependency=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/python/target/release/deps --extern alloc_stdlib=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liballoc_stdlib-2d9cc015bcf59fbc.rlib --extern arrow=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libarrow-bee3bf58c998c1cf.rlib --extern arrow_array=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libarrow_array-1379e0cb63647a34.rlib --extern arrow_cast=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libarrow_cast-e9ebe00b5d591275.rlib --extern arrow_data=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libarrow_data-5b85435a7bb0d1d8.rlib --extern arrow_schema=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libarrow_schema-ad0601cb585934ec.rlib --extern async_trait=/build/source/python/target/release/deps/libasync_trait-88816b0c4bbbd632.so --extern bytes=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libbytes-3a3d4e5fef107dd5.rlib --extern chrono=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libchrono-4221ac51dd1e1372.rlib --extern datafusion=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libdatafusion-23d9c7140aac5f2e.rlib --extern datafusion_common=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libdatafusion_common-e6a4a95dc3b1104d.rlib --extern datafusion_ffi=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libdatafusion_ffi-e35b9c7ed5880a1d.rlib --extern env_logger=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libenv_logger-0e1e319b2e6ed32f.rlib --extern futures=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libfutures-1e7f85a7ef0a5d0a.rlib --extern half=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libhalf-1a79b3b0614f98ae.rlib --extern lance=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance-bdbd7cc59452cd06.rlib --extern lance_arrow=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_arrow.rlib --extern lance_core=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_core-e26dd0ebf5547b99.rlib --extern lance_datafusion=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_datafusion-f2a70e3516dde575.rlib --extern lance_encoding=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_encoding-38a167a4aa66b281.rlib --extern lance_file=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_file-eb383a5217f1e3d1.rlib --extern lance_index=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_index-3439d78995bcde49.rlib --extern lance_io=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_io-b49368e23c11438b.rlib --extern lance_linalg=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_linalg-3a105d489735a668.rlib --extern lance_namespace=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_namespace-106093f2f1565000.rlib --extern lance_namespace_impls=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_namespace_impls-2e9d7ede61ce52f0.rlib --extern lance_table=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblance_table-1fb3d0975622a609.rlib --extern libc=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblibc-5c3ea3db8649e6ef.rlib --extern log=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/liblog-5367a6748ca79475.rlib --extern object_store=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libobject_store-d2b21d5b76ee3b85.rlib --extern prost=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libprost-e8cc4f49a4b96048.rlib --extern prost_types=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libprost_types-534b4173deb9f3ec.rlib --extern pyo3=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libpyo3-73454a9ce4ab2e7b.rlib --extern pythonize=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libpythonize-9aa9fc6624b7449e.rlib --extern roaring=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libroaring-41a1c555109d8c5d.rlib --extern serde=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libserde-6fa9ec4f0498d0db.rlib --extern serde_json=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-66dc7479841193b3.rlib --extern serde_yaml=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libserde_yaml-b3782441491d77d4.rlib --extern tokio=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libtokio-8284949c099359a3.rlib --extern tracing=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libtracing-dd085837ac38d794.rlib --extern tracing_chrome=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libtracing_chrome-3bb907f8297aa31e.rlib --extern tracing_subscriber=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libtracing_subscriber-bf042d074983160e.rlib --extern uuid=/build/source/python/target/aarch64-unknown-linux-gnu/release/deps/libuuid-c164e82c6e53b853.rlib -C strip=symbols -Cforce-frame-pointers=yes &#x27;-Wclippy::all&#x27; &#x27;-Wclippy::fallible_impl_from&#x27; &#x27;-Wclippy::manual_let_else&#x27; &#x27;-Wclippy::string_add_assign&#x27; &#x27;-Wclippy::string_add&#x27; &#x27;-Wclippy::string_lit_as_bytes&#x27; &#x27;-Wclippy::use_self&#x27; &#x27;-Aclippy::redundant_pub_crate&#x27; -L native=/build/source/python/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-088026b24bcde274/out -L native=/build/source/python/target/aarch64-unknown-linux-gnu/release/build/aws-lc-sys-6bd46c38b1f5ddd4/out -L native=/build/source/python/target/aarch64-unknown-linux-gnu/release/build/ring-ba8fda1e82cfb6bb/out -L native=/build/source/python/target/aarch64-unknown-linux-gnu/release/build/blake3-473449fb51e3da9e/out -L native=/build/source/python/target/aarch64-unknown-linux-gnu/release/build/sha2-asm-d948cc59650214cc/out -L native=/build/source/python/target/aarch64-unknown-linux-gnu/release/build/lz4-sys-379dcbe72a7f7235/out` (signal: 9, SIGKILL: kill)
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/fj2lkfaqsccpsgwmzrv921asxzsp1iin-python3-3.14.4/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/fj2lkfaqsccpsgwmzrv921asxzsp1iin-python3-3.14.4/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;4&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;aarch64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/python/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
