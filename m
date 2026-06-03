From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-semver-checks: 0.47.0 -> 0.48.0
Date: Wed, 03 Jun 2026 10:03:52 +0000
Message-ID: <527388.c4611182789@nixpkgs.nixlore.dev>
In-Reply-To: <527388@nixpkgs.nixlore.dev>
References: <527388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527388#issuecomment-4611182789
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527388`
Commit: `28b7dccb8d98e464e22dc92cc516f2e29830b561`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-semver-checks

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cargo-semver-checks

---

Error logs: `aarch64-linux`

cargo-semver-checks
<pre>   Compiling toml_edit v0.25.12+spec-1.1.0
   Compiling cargo_toml v0.22.3
   Compiling human-panic v2.0.8
   Compiling cargo-config2 v0.1.44
   Compiling insta v1.47.2
   Compiling insta-cmd v0.6.0
   Compiling trustfall-rustdoc-adapter v57.0.7
   Compiling trustfall-rustdoc-adapter v56.2.6
   Compiling trustfall_rustdoc v0.38.0
   Compiling cargo-semver-checks v0.48.0 (/build/source)
qemu-aarch64: QEMU internal SIGSEGV {code=128, addr=(nil)}

thread &#x27;main&#x27; (33000) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `cargo-semver-checks` (test &quot;lib_tests&quot;)

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/gwvr7956dql38b4grhqgvldblphbyk5f-cargo-auditable-0.7.2/bin/cargo-auditable rustc --crate-name lib_tests --edition=2024 tests/lib_tests.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 --test --cfg &#x27;feature=&quot;default&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;default&quot;))&#x27; -C metadata=0ab7bea4cc280bc5 -C extra-filename=-a51dfff2fb4cf44c --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern anstream=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanstream-eb520cc66e839d48.rlib --extern anstyle=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanstyle-92a77994ff6f7b21.rlib --extern anyhow=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libanyhow-af892fa6513db6cd.rlib --extern assert_cmd=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libassert_cmd-dbdf6509d4695f7b.rlib --extern bugreport=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libbugreport-ac3b0506c5a1a7b3.rlib --extern cargo_config2=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libcargo_config2-43e32f9640d5cc10.rlib --extern cargo_semver_checks=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libcargo_semver_checks-104383c3eb3dbf31.rlib --extern cargo_metadata=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libcargo_metadata-88838c3460631ddd.rlib --extern cargo_toml=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libcargo_toml-59beb006df328319.rlib --extern clap=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libclap-4e21bc74dc319c76.rlib --extern clap_cargo=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libclap_cargo-1b5f9163d11f36dc.rlib --extern clap_verbosity_flag=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libclap_verbosity_flag-630905e83c8d2b7b.rlib --extern directories=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libdirectories-784bd1c8c1fed58c.rlib --extern fs_err=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libfs_err-417a370a9b524369.rlib --extern gix=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libgix-080aadaa6de5c63d.rlib --extern handlebars=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libhandlebars-ab59c6ef7b2b16a2.rlib --extern human_panic=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libhuman_panic-7995c6d38dfb62c8.rlib --extern ignore=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libignore-549434902c59a999.rlib --extern insta=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libinsta-f0403438d29b7137.rlib --extern insta_cmd=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libinsta_cmd-19b2c2e6e31168e4.rlib --extern itertools=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libitertools-d7d0dbfc92abf661.rlib --extern log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liblog-6a6ff164818c5cbb.rlib --extern predicates=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libpredicates-dabdc3efe24ee11e.rlib --extern rand=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librand-172d60884504d8d9.rlib --extern rayon=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librayon-aa47ab82c91f1ec5.rlib --extern regex=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libregex-c8ba680c1067699b.rlib --extern reqwest=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libreqwest-6d6bd0ef62740345.rlib --extern ron=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libron-9acf213463dd4275.rlib --extern rustc_version=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librustc_version-276fe0db7e3c8a1d.rlib --extern rustls=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librustls-60a8b6c8d57d4f29.rlib --extern semver=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsemver-aaaf10aed2dcee63.rlib --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-f5dba7d34eea0412.rlib --extern serde_json=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-f4fa26c40662b2a7.rlib --extern sha2=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsha2-87b04efaead677f6.rlib --extern similar_asserts=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsimilar_asserts-08939520135ffabe.rlib --extern tame_index=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtame_index-77b47e52bf61576c.rlib --extern toml=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtoml-cf120e8f97f2b8bd.rlib --extern trustfall=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtrustfall-ecee04ab6f4fc545.rlib --extern trustfall_core=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtrustfall_core-67c4ab96b24637d6.rlib --extern trustfall_rustdoc=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtrustfall_rustdoc-d8e734019618b3ab.rlib --extern urlencoding=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liburlencoding-145d07622cc629f2.rlib -Cforce-frame-pointers=yes -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-18fe730b6ea62031/out` (exit status: 101)
warning: build failed, waiting for other jobs to finish...</pre>
