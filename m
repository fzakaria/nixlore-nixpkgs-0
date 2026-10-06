From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Vendored copies of libgit2 in Rust crates
Date: Tue, 06 Oct 2026 17:10:48 +0000
Message-ID: <570939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570939
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**The checklists in this issue are *not* actively being maintained. Updating them is fine, but these fixes are primarily being tracked as build failures. It is okay if your PR is not linked to a given checkbox.**

Tracking issue for pre-active fixing of packages affected by https://github.com/NixOS/nixpkgs/pull/537108

This list might contain false-positives, because cargo-auditable is not 100% accurate at recording dependencies.

# Packages

* [ ] `aiken`
* [ ] `amber-lang`
* [ ] `amp`
* [ ] `autokuma`
* [ ] `av1an-unwrapped`
* [x] `bat` https://github.com/NixOS/nixpkgs/pull/570952
* [x] `bleur` https://github.com/NixOS/nixpkgs/pull/571105
* [ ] `blightmud`
* [ ] `blightmud-tts`
* [ ] `buckle`
* [ ] `cargo`
* [ ] `cargo-bisect-rustc`
* [ ] `cargo-bitbake`
* [ ] `cargo-c`
* [ ] `cargo-cache`
* [x] `cargo-clone` https://github.com/NixOS/nixpkgs/pull/571115
* [x] `cargo-crev` https://github.com/NixOS/nixpkgs/pull/571127
* [x] `cargo-geiger` https://github.com/NixOS/nixpkgs/pull/585825
* [ ] `cargo-leptos` https://github.com/NixOS/nixpkgs/pull/571136
* [x] `cargo-outdated` https://github.com/NixOS/nixpkgs/pull/571129
* [ ] `cargo-plumbing`
* [ ] `cargo-preflight`
* [ ] `cargo-shuttle`
* [ ] `cargo-tarpaulin`
* [x] `cargo-udeps` https://github.com/NixOS/nixpkgs/pull/571130
* [ ] `clipcat`
* [ ] `code2prompt`
* [ ] `codeberg-cli` https://github.com/NixOS/nixpkgs/pull/570965
* [ ] `committed`
* [ ] `convco`
* [ ] `couchbase-shell`
* [ ] `crates-tui`
* [x] `delta` https://github.com/NixOS/nixpkgs/pull/570990
* [ ] `dioxionary`
* [x] `dioxus-cli` https://github.com/NixOS/nixpkgs/pull/571033
* [ ] `dura`
* [x] `eza` https://github.com/NixOS/nixpkgs/pull/570980
* [ ] `finalfrontier`
* [ ] `framework-tool`
* [ ] `framework-tool-tui`
* [ ] `fselect`
* [ ] `genpass`
* [ ] `gfold`
* [ ] `git-absorb`
* [ ] `git-branchless`
* [ ] `git-chain`
* [ ] `git-cliff`
* [x] `git-graph` https://github.com/NixOS/nixpkgs/pull/571106
* [ ] `git-interactive-rebase-tool`
* [ ] `git-metrics`
* [ ] `git-ps-rs`
* [ ] `git-quickfix`
* [ ] `git-stack`
* [ ] `git-statuses`
* [ ] `git-together`
* [ ] `git-workspace`
* [x] `git-xet` https://github.com/NixOS/nixpkgs/pull/571004
* [ ] `gitpulsar`
* [ ] `gitrs`
* [x] `gitui` https://github.com/NixOS/nixpkgs/pull/583764
* [ ] `goldboot`
* [ ] `greptimedb`
* [ ] `hayabusa-sec`
* [ ] `heatseeker`
* [ ] `himalaya`
* [ ] `http-nu`
* [ ] `iay`
* [ ] `ironbar`
* [ ] `joshuto`
* [ ] `kftray`
* [ ] `klipper-estimator`
* [ ] `koji`
* [x] `krankerl`: dependency too old to force system library usage
* [ ] `lan-mouse`
* [ ] `lapce`
* [ ] `leftwm-theme`
* [ ] `lsd`
* [ ] `lstr`
* [ ] `lua51Packages.lux-lua`
* [ ] `lua52Packages.lux-lua`
* [ ] `lua53Packages.lux-lua`
* [ ] `lua54Packages.lux-lua`
* [ ] `lua55Packages.lux-lua`
* [ ] `luaPackages.lux-lua`
* [ ] `luajitPackages.lux-lua`
* [ ] `lux-cli`
* [ ] `maa-cli`
* [ ] `mdbook-plugins`
* [ ] `nbted`
* [x] `nushell` https://github.com/NixOS/nixpkgs/pull/580557
* [ ] `nushellPlugins.gstat`
* [ ] `oci2git`
* [ ] `openapi-tui`
* [ ] `packetry`
* [ ] `passless`
* [ ] `pesde`
* [x] `pls` https://github.com/NixOS/nixpkgs/pull/571116
* [ ] `prr`
* [ ] `radicle-artifact`
* [ ] `radicle-httpd`
* [x] `rainfrog` https://github.com/NixOS/nixpkgs/pull/571121
* [ ] `reindeer`
* [ ] `release-plz`
* [ ] `reth`
* [ ] `ripasso-cursive`
* [ ] `rover`
* [ ] `rq`
* [ ] `rsonpath`
* [ ] `rucola`
* [x] `sail` https://github.com/NixOS/nixpkgs/pull/571131
* [ ] `schemamap`
* [ ] `selfci`
* [ ] `sentry-cli`
* [ ] `sequoia-git`
* [x] `sheldon` https://github.com/NixOS/nixpkgs/pull/585043
* [x] `smeagol` #571265
* [ ] `snowemu`
* [x] `spr` https://github.com/NixOS/nixpkgs/pull/571113
* [x] `starship-jj` https://github.com/NixOS/nixpkgs/pull/571101
* [ ] `static-web-server`
* [ ] `stax` https://github.com/NixOS/nixpkgs/pull/571102
* [ ] `steel-language-server`
* [ ] `tenere`
* [x] `terminal-typeracer` https://github.com/NixOS/nixpkgs/pull/584467
* [ ] `tests.importCargoLock.gitDependencyRevNonWorkspaceNestedCrate`
* [ ] `tuicr`
* [ ] `unftp`
* [ ] `utpm`
* [x] `wallust` https://github.com/NixOS/nixpkgs/pull/571110
* [ ] `wally`
* [ ] `weave`
* [ ] `workset`
* [ ] `yek`
* [ ] `zed-discord-presence`
* [x] `zee` https://github.com/NixOS/nixpkgs/pull/571112

---
GitHub: https://github.com/NixOS/nixpkgs/issues/570939
