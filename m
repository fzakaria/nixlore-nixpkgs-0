From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sail: 0.6.3 -> 0.6.4
Date: Mon, 15 Jun 2026 09:22:50 +0000
Message-ID: <528864.c4706417213@nixpkgs.nixlore.dev>
In-Reply-To: <528864@nixpkgs.nixlore.dev>
References: <528864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528864#issuecomment-4706417213
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528864`
Commit: [`82b54ffac3e079c1f287ef0b35cb1b0a7aea26ba`](https://github.com/NixOS/nixpkgs/commit/82b54ffac3e079c1f287ef0b35cb1b0a7aea26ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82b54ffac3e079c1f287ef0b35cb1b0a7aea26ba..pull/528864/head))
Merge: [`6578a78e397ec214ed3ba9f36d80edc9428d198b`](https://github.com/NixOS/nixpkgs/commit/6578a78e397ec214ed3ba9f36d80edc9428d198b)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27528245368

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sail

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sail

---

Error logs: `aarch64-linux`

sail
<pre>   Compiling sail-session v0.6.4 (/build/source/crates/sail-session)
   Compiling sail-spark-connect v0.6.4 (/build/source/crates/sail-spark-connect)
   Compiling pbjson v0.9.0
   Compiling monostate-impl v1.0.2
   Compiling clap_lex v1.1.0
   Compiling clap_builder v4.6.0
   Compiling monostate v1.0.2
   Compiling clap_derive v4.6.1
   Compiling clap v4.6.1
   Compiling mimalloc v0.1.52
   Compiling sail-flight v0.6.4 (/build/source/crates/sail-flight)
   Compiling sail-cli v0.6.4 (/build/source/crates/sail-cli)

thread &#x27;main&#x27; (17384) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `sail-cli` (bin &quot;sail&quot;)

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/gwvr7956dql38b4grhqgvldblphbyk5f-cargo-auditable-0.7.2/bin/cargo-auditable rustc --crate-name sail --edition=2021 crates/sail-cli/src/main.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type bin --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 &#x27;--deny=clippy::unwrap_used&#x27; &#x27;--deny=clippy::todo&#x27; &#x27;--deny=clippy::panic&#x27; &#x27;--deny=clippy::expect_used&#x27; &#x27;--deny=clippy::dbg_macro&#x27; &#x27;--deny=clippy::allow_attributes&#x27; --cfg &#x27;feature=&quot;default&quot;&#x27; --cfg &#x27;feature=&quot;mimalloc&quot;&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values(&quot;default&quot;, &quot;mimalloc&quot;))&#x27; -C metadata=12142a0e18e878c6 -C extra-filename=-76653ccae96f7fa0 --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/vsj0kl98ggilv1nq2gvxwrk12w2lgvjy-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern clap=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libclap-0999bedfd229495c.rlib --extern log=/build/source/target/aarch64-unknown-linux-gnu/release/deps/liblog-861fad93e0d090ae.rlib --extern mimalloc=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libmimalloc-e2e13eba83f9022a.rlib --extern pyo3=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libpyo3-93d117c089667e6f.rlib --extern rustls=/build/source/target/aarch64-unknown-linux-gnu/release/deps/librustls-589aa0ce1ecb9903.rlib --extern sail_cli=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_cli-88506e4dc1c9ffdb.rlib --extern sail_common=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_common-899bbd5ed814ba2c.rlib --extern sail_execution=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_execution-14e73736cb805705.rlib --extern sail_flight=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_flight-dbaafa5a81d849bf.rlib --extern sail_session=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_session-bd88c64d505178f6.rlib --extern sail_spark_connect=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_spark_connect-2bb7f2e416b0ef4a.rlib --extern sail_telemetry=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libsail_telemetry-c10b7604a9f6f876.rlib --extern tokio=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtokio-b0810cadb0fe1b67.rlib -Cforce-frame-pointers=yes -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/libmimalloc-sys-e7afc4c4d781ae8b/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/aws-lc-sys-89f78da36f33d3de/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-027b4e5890c8179e/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/zstd-sys-accb70f7d6145bf0/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/liblzma-sys-881a071d903f121c/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/psm-3875ee87505044b3/out -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/blake3-1dd424fe87024704/out -L native=/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib` (exit status: 101)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sail

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sail
