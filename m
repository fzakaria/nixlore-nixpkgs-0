From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] fractal: 11.2 -> 12
Date: Wed, 13 Aug 2025 11:50:06 +0000
Message-ID: <433094.r3115524419@nixpkgs.nixlore.dev>
In-Reply-To: <433094@nixpkgs.nixlore.dev>
References: <433094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433094#pullrequestreview-3115524419
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs some work, can a maintainer take over?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433094`
Commit: `10a2a47c85b754b29fb454bbfda40d01137fee09`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fractal

---

Error logs: `x86_64-linux`

fractal
<pre>  matrix-sdk@0.13.0 requires rustc 1.88
  matrix-sdk@0.13.0 requires rustc 1.88
  matrix-sdk@0.13.0 requires rustc 1.88
  matrix-sdk-base@0.13.0 requires rustc 1.88
  matrix-sdk-common@0.13.0 requires rustc 1.88
  matrix-sdk-common@0.13.0 requires rustc 1.88
  matrix-sdk-common@0.13.0 requires rustc 1.88
  matrix-sdk-crypto@0.13.0 requires rustc 1.88
  matrix-sdk-qrcode@0.13.0 requires rustc 1.88
  matrix-sdk-sqlite@0.13.0 requires rustc 1.88
  matrix-sdk-store-encryption@0.13.0 requires rustc 1.88
  matrix-sdk-ui@0.13.0 requires rustc 1.88
Either upgrade rustc or select compatible dependency versions with
`cargo update <name>@<current-ver> --precise <compatible-ver>`
where `<compatible-ver>` is the latest version supporting rustc 1.86.0

[49/50] Merging translations for data/org.gnome.Fractal.metainfo.xml
FAILED: src/fractal
/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin/env CARGO_HOME=/build/source/build/cargo-home /nix/store/hjyjij6hgk4xn9k6i66c79a3h9cpcs0j-cargo-1.86.0/bin/cargo build --manifest-path /build/source/Cargo.toml --target-dir /build/source/build/src --release && cp src/release/fractal src/fractal
ninja: build stopped: subcommand failed.</pre>
