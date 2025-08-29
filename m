From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mousai: 0.7.8 -> 0.7.9
Date: Fri, 29 Aug 2025 01:45:12 +0000
Message-ID: <438040.c3235442077@nixpkgs.nixlore.dev>
In-Reply-To: <438040@nixpkgs.nixlore.dev>
References: <438040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438040#issuecomment-3235442077
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438040`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17312270131

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mousai

---

Error logs: `x86_64-linux`

mousai
<pre>328 | |             .as_ref()
329 | |             .and_then(|(player, _)| player.upgrade())
    | |_____________________________________________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/window/song_tile.rs:330:16
    |
330 |             && let Some(song) = self.song()
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `mousai` (bin "mousai") due to 13 previous errors
[47/48] Merging translations for data/io.github.seadve.Mousai.metainfo.xml
FAILED: src/mousai
/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/hjyjij6hgk4xn9k6i66c79a3h9cpcs0j-cargo-1.86.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/mousai src/mousai
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mousai

---

Error logs: `aarch64-linux`

mousai
<pre>328 | |             .as_ref()
329 | |             .and_then(|(player, _)| player.upgrade())
    | |_____________________________________________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/window/song_tile.rs:330:16
    |
330 |             && let Some(song) = self.song()
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `mousai` (bin "mousai") due to 13 previous errors
[47/48] Merging translations for data/io.github.seadve.Mousai.metainfo.xml
FAILED: src/mousai
/nix/store/s97n05hni342dsj7sibh556mqgvxpvy5-coreutils-9.7/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/x8qy669ivsyvlqdawidwxy3hagzxw97v-cargo-1.86.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/mousai src/mousai
ninja: build stopped: subcommand failed.</pre>
