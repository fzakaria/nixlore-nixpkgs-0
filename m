From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Wed, 13 May 2026 20:10:15 +0000
Message-ID: <512536.c4444837210@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4444837210
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512536`
Commit: `19ca7f6a89a7a8c94c75afe2c9f4865925a53355`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `aarch64-linux`

wrkflw
<pre>  No space left on device (os error 28)

Caused by:
  failed to parse process output: `/nix/store/2r8nq24qf5hn37qldmld4s9nri2dj1lm-cargo-auditable-0.7.2/bin/cargo-auditable rustc --crate-name wrkflw_validators --edition=2021 crates/validators/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 --test --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=0bf8ef9074169194 -C extra-filename=-66049e8d18ceafba --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/xvvipinc7wngr82akl5i61bxdh10rajw-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-1d5fc6974fd94f6c.rlib --extern serde_yaml=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_yaml-644d18ed1c0ad4ff.rlib --extern tempfile=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtempfile-1471f78b48ce87be.rlib --extern wrkflw_matrix=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_matrix-3729a3a6b3adb2f9.rlib --extern wrkflw_models=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_models-d52e117dccae9657.rlib -Cforce-frame-pointers=yes` (exit status: 101)
rustc-LLVM ERROR: IO failure on output stream: No space left on device
error: could not compile `wrkflw-parser` (lib test)

Caused by:
  No space left on device (os error 28)

Caused by:
  failed to parse process output: `/nix/store/2r8nq24qf5hn37qldmld4s9nri2dj1lm-cargo-auditable-0.7.2/bin/cargo-auditable rustc --crate-name wrkflw_parser --edition=2021 crates/parser/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 --test --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=28e2aaa9dc951e0c -C extra-filename=-d006011dae524b7f --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/xvvipinc7wngr82akl5i61bxdh10rajw-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern jsonschema=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libjsonschema-ca875be36a099590.rlib --extern serde=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde-1d5fc6974fd94f6c.rlib --extern serde_json=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_json-664c1b194cbef407.rlib --extern serde_yaml=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libserde_yaml-644d18ed1c0ad4ff.rlib --extern tempfile=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtempfile-1471f78b48ce87be.rlib --extern thiserror=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libthiserror-706f3ab6cee5dba6.rlib --extern wrkflw_matrix=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_matrix-3729a3a6b3adb2f9.rlib --extern wrkflw_models=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_models-d52e117dccae9657.rlib -Cforce-frame-pointers=yes -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-4d2971bde74663de/out` (exit status: 101)
rustc-LLVM ERROR: IO failure on output stream: No space left on device
error: could not compile `wrkflw-watcher` (lib test)

Caused by:
  No space left on device (os error 28)

Caused by:
  failed to parse process output: `/nix/store/2r8nq24qf5hn37qldmld4s9nri2dj1lm-cargo-auditable-0.7.2/bin/cargo-auditable rustc --crate-name wrkflw_watcher --edition=2021 crates/watcher/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --emit=dep-info,link -C opt-level=3 -C lto -C codegen-units=1 --test --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=07a30b68a3ff8c58 -C extra-filename=-10293be778c9c397 --out-dir /build/source/target/aarch64-unknown-linux-gnu/release/deps --target aarch64-unknown-linux-gnu -C linker=/nix/store/xvvipinc7wngr82akl5i61bxdh10rajw-gcc-wrapper-15.2.0/bin/cc -L dependency=/build/source/target/aarch64-unknown-linux-gnu/release/deps -L dependency=/build/source/target/release/deps --extern futures=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libfutures-66a490d2d5b7420d.rlib --extern notify=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libnotify-fc77df9dec8745ab.rlib --extern tempfile=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtempfile-1471f78b48ce87be.rlib --extern thiserror=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libthiserror-706f3ab6cee5dba6.rlib --extern tokio=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libtokio-a3e2005ea5a8fad6.rlib --extern wrkflw_executor=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_executor-1cc94b4cd15ae3f8.rlib --extern wrkflw_logging=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_logging-53d1530353436447.rlib --extern wrkflw_parser=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_parser-7a4531a8f9c509f0.rlib --extern wrkflw_trigger_filter=/build/source/target/aarch64-unknown-linux-gnu/release/deps/libwrkflw_trigger_filter-d27c642c82c7d9ce.rlib -Cforce-frame-pointers=yes -L native=/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-4d2971bde74663de/out` (exit status: 101)</pre>
