From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Vendored copies of system libraries in Rust crates
Date: Tue, 06 Oct 2026 17:19:00 +0000
Message-ID: <570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570943
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**The checklists in this issue are *not* actively being maintained. Updating them is fine, but these fixes are primarily being tracked as build failures. It is okay if your PR is not linked to a given checkbox.**

Tracking issue for pre-active fixing of packages affected by https://github.com/NixOS/nixpkgs/pull/537108

This list might contain false-positives, because cargo-auditable is not 100% accurate at recording dependencies.

# aws-lc ([aws-lc-sys](https://crates.io/crates/aws-lc-sys))
See https://github.com/NixOS/nixpkgs/issues/570938

# libgit2 ([libgit2-sys](https://crates.io/crates/libgit2-sys))
See https://github.com/NixOS/nixpkgs/issues/570939

# sqlite ([libsqlite3-sys](https://crates.io/crates/libsqlite3-sys))
See https://github.com/NixOS/nixpkgs/issues/570940

# zstd ([zstd-sys](https://crates.io/crates/zstd-sys))
See https://github.com/NixOS/nixpkgs/issues/570944

# libz ([libz-sys](https://crates.io/crates/libz-sys))
See https://github.com/NixOS/nixpkgs/issues/570946

# OpenSSL ([openssl-sys](https://crates.io/crates/openssl-sys))

* [ ] `brush-splat`
* [ ] `cairo-lang`
* [ ] `cargo-binstall`
* [x] ~~`cargo-nextest`~~
* [ ] `datadog-pup`
* [x] `deno`
* [ ] `easytier`
* [ ] `fluvio`
* [x] `fnox` #571125
* [ ] `gephgui-wry`
* [ ] `handlr`
* [ ] `handlr-regex`
* [ ] `hl-log-viewer`
* [ ] `llm-ls`
* [ ] `managarr`
* [ ] `oniux`
* [ ] `oxigraph`
* [ ] `prefetch-npm-deps`
* [ ] `proto`
* [ ] `rauthy`
* [ ] `rustdesk-server`
* [ ] `samloader-rs`
* [ ] `sandhole`
* [ ] `scalable-cli`
* [x] `steel-language-server` #571148
* [ ] `stgit`
* [ ] `syncstorage-rs`
* [ ] `syncstorage-rs-mysql`
* [x] `tabiew` #570281
* [ ] `tuicr`
* [ ] `veilid`
* [ ] `yarn-zpm`
* [ ] `zapfast`

# libsodium ([libsodium-sys](https://crates.io/crates/libsodium-sys))
* [x] `garage` #571119
* [x] `garage_1` #571119
* [x] `garage_1_x` #571119
* [x] `garage_2` #571119
* [ ] `libetebase`

# DuckDB ([libduckdb-sys](https://crates.io/crates/libduckdb-sys))
* [ ] `rainfrog`
* [ ] `sql-studio`

# Oniguruma ([onig_sys](https://crates.io/crates/onig_sys))
* [ ] `adrs`
* [ ] `aichat`
* [ ] `amazon-q-cli`
* [ ] `anchor`
* [ ] `bat`
* [ ] `blightmud`
* [ ] `blightmud-tts`
* [ ] `bmputil`
* [ ] `bugstalker`
* [ ] `bulletty`
* [ ] `cargo-spellcheck`
* [ ] `cargo-v5`
* [ ] `code`
* [ ] `codex`
* [ ] `comrak`
* [x] `cosmic-edit` #571166
* [ ] `eilmeldung`
* [ ] `fermyon-spin`
* [ ] `fresh-editor`
* [ ] `fzf-make`
* [ ] `gitpulsar`
* [ ] `goose-cli`
* [ ] `greptimedb`
* [ ] `hgrep`
* [ ] `hongdown`
* [ ] `http-nu`
* [ ] `hyprwhspr-rs`
* [ ] `icm`
* [ ] `igrep`
* [ ] `mcat-unwrapped`
* [ ] `meilisearch`
* [ ] `neocmakelsp`
* [ ] `nickel`
* [ ] `octorus`
* [ ] `omnix`
* [ ] `openspeedrun`
* [ ] `oyui`
* [ ] `polarity`
* [ ] `presenterm`
* [ ] `rio`
* [ ] `rune`
* [ ] `rune-languageserver`
* [ ] `rusty-man`
* [ ] `scooter`
* [ ] `semtools`
* [ ] `shore`
* [ ] `tenere`
* [ ] `treemd`
* [ ] `tuicr`
* [ ] `uutils-findutils`
* [ ] `voxtype-onnx`
* [ ] `windmill`
* [ ] `xh`
* [ ] `xq`
* [x] `yazi-unwrapped` #571211

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570943
