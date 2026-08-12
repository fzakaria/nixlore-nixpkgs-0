From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rdme: 2.1.0 -> 2.2.0
Date: Wed, 12 Aug 2026 08:22:49 +0000
Message-ID: <551766.c5264224045@nixpkgs.nixlore.dev>
In-Reply-To: <551766@nixpkgs.nixlore.dev>
References: <551766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551766#issuecomment-5264224045
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551766`
Commit: `9ad439d42306d7cd2a09a31ff9a5344ddb15e9e6`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-rdme

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cargo-rdme

---

cargo-rdme
<pre>   Compiling tracing v0.1.44
   Compiling gix-status v0.33.0
   Compiling cargo_metadata v0.23.1
   Compiling rustdoc-types v0.61.0
   Compiling gix v0.86.0
   Compiling itertools v0.15.0
   Compiling rustup-toolchain v0.1.10
   Compiling indoc v2.0.7
   Compiling rustdoc-json v0.9.10
   Compiling termcolor v1.4.1
   Compiling cargo-rdme v2.2.0 (/build/cargo-rdme-2.2.0.tar.gz)
qemu-aarch64: QEMU internal SIGILL {code=ILLOPN, addr=0x7ffff38e5642}

thread &#x27;main&#x27; (5158) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
rustc was terminated by a deadly signal
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `cargo-rdme` (lib)

Caused by:
  process didn&#x27;t exit successfully: `/nix/store/mkfxlm8a3c7q112ijz1k65n8sw34jkmy-cargo-auditable-0.7.5/bin/cargo-auditable rustc --crate-name cargo_rdme --edition=2024 src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no &#x27;--warn=clippy::pedantic&#x27; &#x27;--warn=clippy::all&#x27; &#x27;--deny=clippy::correctness&#x27; &#x27;--allow=clippy::use-self&#x27; &#x27;--allow=clippy::struct-excessive-bools&#x27; &#x27;--allow=clippy::single-match-else&#x27; &#x27;--allow=clippy::similar-names&#x27; &#x27;--allow=clippy::partialeq-ne-impl&#x27; &#x27;--allow=clippy::non-ascii-literal&#x27; &#x27;--allow=clippy::new-without-default&#x27; &#x27;--allow=clippy::needless-raw-string-hashes&#x27; &#x27;--allow=clippy::module-name-repetitions&#x27; &#x27;--allow=clippy::missing-errors-doc&#x27; &#x27;--allow=clippy::match-same-arms&#x27; &#x27;--allow=clippy::match-bool&#x27; &#x27;--allow=clippy::inline-always&#x27; &#x27;--allow=clippy::if-not-else&#x27; &#x27;--allow=clippy::enum-variant-names&#x27; --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=a8cfcc96f6121b60 -C extra-filename=-dd430dbed2b029c6 --out-dir /build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/gw0vcpg33m9cqd6rscyqvds45apfrxfy-gcc-wrapper-15.3.0/bin/cc -L dependency=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/cargo-rdme-2.2.0.tar.gz/target/release/deps --extern cargo_metadata=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libcargo_metadata-5930b546e40df156.rmeta --extern clap=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libclap-bd24209fc5cfd86e.rmeta --extern clap_cargo=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libclap_cargo-f1a1284d7c20d04d.rmeta --extern gix=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libgix-557fa1fb7abd5166.rmeta --extern indoc=/build/cargo-rdme-2.2.0.tar.gz/target/release/deps/libindoc-2f79dd63b8e35fc1.so --extern itertools=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libitertools-60dc8b186bdb3815.rmeta --extern pulldown_cmark=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libpulldown_cmark-d41c9ec1cc8f25c5.rmeta --extern rustdoc_json=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/librustdoc_json-7420392ea170381f.rmeta --extern rustdoc_types=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/librustdoc_types-409740061787f004.rmeta --extern rustup_toolchain=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/librustup_toolchain-bd0174dde228ccab.rmeta --extern serde_json=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-21126c13342b9d53.rmeta --extern syn=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libsyn-f11aa37ed2eab122.rmeta --extern termcolor=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libtermcolor-09d179e2bd91f052.rmeta --extern thiserror=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libthiserror-0dbb4bba1147ded4.rmeta --extern toml=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libtoml-086a904e6bec0c24.rmeta --extern unicase=/build/cargo-rdme-2.2.0.tar.gz/target/aarch64-unknown-linux-gnu/release/deps/libunicase-f91a01511cca4eaf.rmeta -Cforce-frame-pointers=yes` (exit status: 101)</pre>
