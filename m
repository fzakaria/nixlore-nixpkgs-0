From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 10.10.1 -> 11.1.2
Date: Thu, 09 Jul 2026 00:42:40 +0000
Message-ID: <536573.c4920457735@nixpkgs.nixlore.dev>
In-Reply-To: <536573@nixpkgs.nixlore.dev>
References: <536573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536573#issuecomment-4920457735
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#536573](https://github.com/NixOS/nixpkgs/pull/536573)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 536573`
Commit: [`5f5338f4a6d225767f07f773157d77b7b7a2f3f6`](https://github.com/NixOS/nixpkgs/commit/5f5338f4a6d225767f07f773157d77b7b7a2f3f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f5338f4a6d225767f07f773157d77b7b7a2f3f6..pull/536573/head))
Merge: [`1e134091e862098acaeeafeb0aa2e27db336f2be`](https://github.com/NixOS/nixpkgs/commit/1e134091e862098acaeeafeb0aa2e27db336f2be)

Logs: https://github.com/bartoostveen/nixpkgs-review-gha/actions/runs/28974898114/attempts/1

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- autotier
- blockstream-electrs
- matrix-conduit
- polkadot
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

  :white_check_mark: 10 packages built:

- haskellPackages.haskoin-node
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- prometheus-kvrocks-exporter
- rocksdb
- solana-agave
- solana-cli

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- autotier
- blockstream-electrs
- matrix-conduit
- polkadot
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

  :white_check_mark: 10 packages built:

- haskellPackages.haskoin-node
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- prometheus-kvrocks-exporter
- rocksdb
- solana-agave
- solana-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- blockstream-electrs
- matrix-conduit
- polkadot
- solana-agave
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

  :white_check_mark: 9 packages built:

- haskellPackages.haskoin-node
- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- prometheus-kvrocks-exporter
- rocksdb
- solana-cli
