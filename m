From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libkrun-efi: 1.18.0 -> 1.19.0
Date: Mon, 15 Jun 2026 22:35:13 +0000
Message-ID: <528610.c4713023852@nixpkgs.nixlore.dev>
In-Reply-To: <528610@nixpkgs.nixlore.dev>
References: <528610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528610#issuecomment-4713023852
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528610 --package snouty`
Commit: `b9fb78fae740e61df5a50ccf8783e67eb4a407c3`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snouty

---
### `aarch64-linux`

  :x: 1 package failed to build:

- snouty

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- snouty

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- snouty

---

snouty
<pre>
error: could not compile `serde_json` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `icu_normalizer_data` (build script) due to 1 previous error
error: could not compile `icu_properties_data` (build script) due to 1 previous error
error: could not compile `zmij` (build script) due to 1 previous error
error: could not compile `quote` (build script) due to 1 previous error
error: could not compile `serde_core` (build script) due to 1 previous error
error: could not compile `proc-macro2` (build script) due to 1 previous error
error: could not compile `serde_core` (build script) due to 1 previous error
error: could not compile `serde` (build script) due to 1 previous error
error: could not compile `serde` (build script) due to 1 previous error
error: could not compile `thiserror` (build script) due to 1 previous error
error: could not compile `libc` (build script) due to 1 previous error
error: could not compile `httparse` (build script) due to 1 previous error
error: could not compile `schemars` (build script) due to 1 previous error
error: could not compile `native-tls` (build script) due to 1 previous error
error: could not compile `openssl` (build script) due to 1 previous error
error: could not compile `rustix` (build script) due to 1 previous error
error: command `/nix/store/f8rxcxfwk1qhazprqnfji401x08xp9dr-cargo-1.95.0/bin/cargo test --no-run --message-format json-render-diagnostics --profile release --target aarch64-unknown-linux-gnu --offline` exited with code 101</pre>
