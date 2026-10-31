From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 10.10.1 -> 11.14.0
Date: Sat, 31 Oct 2026 00:47:19 +0000
Message-ID: <550391.c6536723447@nixpkgs.nixlore.dev>
In-Reply-To: <550391@nixpkgs.nixlore.dev>
References: <550391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550391#issuecomment-6536723447
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 550391`
Commit: [`e2311a873bce50dc0e36d38c41da8088e9ad3026`](https://github.com/NixOS/nixpkgs/commit/e2311a873bce50dc0e36d38c41da8088e9ad3026) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2311a873bce50dc0e36d38c41da8088e9ad3026..pull/550391/head))
Merge: [`19789b854516a20c29e003e5a046784f752e0f0f`](https://github.com/NixOS/nixpkgs/commit/19789b854516a20c29e003e5a046784f752e0f0f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41128727454/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ll83gslw39c2jkcaxn3p45sjlwvskjn-rocksdb-haskell-1.0.1-doc \
  /nix/store/idfl20lx52zq78js55qyknp2zf32xq9w-solana-cli-4.0.3 \
  /nix/store/hh89h4z155inr1diwx9dlrvbd2h3z2zc-rocksdb-query-0.4.3 \
  /nix/store/rcgf1pr0l4kpdxrbmha9rr3p1q52f97r-rocksdb-haskell-jprupp-2.1.7 \
  /nix/store/79ngfjvaa30185mwm25p02fs3y8q0cqx-rocksdb-haskell-1.0.1 \
  /nix/store/z2b1kx9j5dkqncack3r8l11akvqmnak9-rocksdb-haskell-jprupp-2.1.7-doc \
  /nix/store/bbpcfpcs0g5xvii0r2giyg796fsgvpm9-haskoin-store-1.5.16 \
  /nix/store/3p8pwrcrimwhgd0ka0nkwgw1f6r1bpxp-kvrocks-2.17.0 \
  /nix/store/80nkk98d11j17la8grv9k9rs5gwvgjpq-haskoin-store-1.5.16-doc \
  /nix/store/vr1klvrhk3f3z1xs7k06f6pf44113xgz-solana-agave-4.2.0 \
  /nix/store/yr4d02kwf01wq9074i656s7am7v3lphk-haskoin-node-1.1.4 \
  /nix/store/5n62433rljv1fxx174332ahcij427ma0-prometheus-kvrocks-exporter-1.0.11 \
  /nix/store/043naqx98vsmrwzbp2dikvf89kcc9p9i-polkadot-2606-2 \
  /nix/store/03rfjfga062h81ld65w4g7h0a2b2ssxh-rocksdb-11.12 \
  /nix/store/f98kkznp3gy42npc8r5kwk1ks4wsqx16-haskoin-node-1.1.4-doc \
  /nix/store/pnaagjhg7biq5218myr5534148wim766-rocksdb-query-0.4.3-doc \
  /nix/store/bq9d8h7am6vj5q5rylbh82kd67afrp9m-rocksdb-11.12-tools
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7sl24blri30rclvmyq2zx36yi1335nw-rocksdb-11.12 \
  /nix/store/jd0kbz9pfa9hxw1k416gv157rls9c1yk-rocksdb-query-0.4.3 \
  /nix/store/5w1bmagj59jgxd60wjri6f4z26sdbzv7-rocksdb-haskell-1.0.1-doc \
  /nix/store/mrlw7dvcr5xcz8gnynrgdgxbjlrz7hsk-haskoin-node-1.1.4-doc \
  /nix/store/rldgagm2kgkjccbmv6ihjqw877dk5za0-rocksdb-11.12-tools \
  /nix/store/lsfgmlcrjv4vrs234kmg7m2hjpdna7m6-kvrocks-2.17.0 \
  /nix/store/a9r293m4svbhzvqrs2ds1l3ik4hwfl4c-rocksdb-query-0.4.3-doc \
  /nix/store/v8vsdy3jqb4jl2l67ah3vld03q746qfn-prometheus-kvrocks-exporter-1.0.11 \
  /nix/store/km2jawlynxmx08rc0fvb4myr6m7n50j5-rocksdb-haskell-1.0.1 \
  /nix/store/wn9ysbbavw0p4dm9zjjmmrzydy8whyjg-solana-cli-4.0.3 \
  /nix/store/gmc7jbg4c0g43l4yq543agxpcgpzf97h-rocksdb-haskell-jprupp-2.1.7 \
  /nix/store/jp4ihigl2vi5q66q4wbcw9nfcjl1l7mr-solana-agave-4.2.0 \
  /nix/store/bjsrymnc5j9fgyl7kf3wb7hfv9akzd1c-haskoin-store-1.5.16 \
  /nix/store/kv6g9i03rm2nlyrrbgwhf38q0kjsc62x-polkadot-2606-2 \
  /nix/store/wmz1xkwm2l2i6mqk34hnci35hzkvzhsc-rocksdb-haskell-jprupp-2.1.7-doc \
  /nix/store/17h5ssxk3q2vq5a1rw5k9x3hjsq6bkh3-haskoin-node-1.1.4 \
  /nix/store/857ls912cci7w5qfsy16ban3mxw63j53-haskoin-store-1.5.16-doc
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0akjzb2lbrwjwxp16v7iawkxicawpalv-rocksdb-haskell-jprupp-2.1.7-doc \
  /nix/store/275w4mg1h6hzxd2rk0apx31ilcfm5xvg-rocksdb-11.12-tools \
  /nix/store/11hbkb9jcym4x2f87rl00c4jaw0fvqr1-rocksdb-haskell-1.0.1 \
  /nix/store/pybwwmwv85fmgss4dgmi4vxcnw2bl6s0-rocksdb-haskell-1.0.1-doc \
  /nix/store/n3314ywfdfqj7r6g8422f1c3zjn9bv2d-rocksdb-haskell-jprupp-2.1.7 \
  /nix/store/dr9ym898jinvdxzhgi8kajzagvfnamhm-haskoin-node-1.1.4-doc \
  /nix/store/9sv151bp5wlgz6g2wqqlpcrgh32lsp62-rocksdb-query-0.4.3 \
  /nix/store/zrvff9hjm16wjwr4pv6jjhnfyv80bxbs-haskoin-node-1.1.4 \
  /nix/store/sa209z5znciap73gl6i4v9bvdrsahlgg-rocksdb-query-0.4.3-doc \
  /nix/store/nbv4fclw8qi2jzp0c27sfab7rixd905v-rocksdb-11.12
```
---
### `x86_64-linux`

  :x: 10 packages failed to build:

- autotier
- matrix-conduit
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- stalwart_1_0
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb
- blockstream-electrs

  :white_check_mark: 11 packages built:

- haskellPackages.haskoin-node
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- kvrocks
- polkadot
- haskellPackages.haskoin-store
- rocksdb
- solana-agave
- solana-cli
- prometheus-kvrocks-exporter

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- autotier
- matrix-conduit
- blockstream-electrs
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- stalwart_1_0
- surrealdb
- zenoh-backend-rocksdb
- zenoh-backend-filesystem

  :white_check_mark: 11 packages built:

- haskellPackages.haskoin-store
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- haskellPackages.haskoin-node
- kvrocks
- rocksdb
- solana-agave
- solana-cli
- polkadot
- prometheus-kvrocks-exporter

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- blockstream-electrs
- haskellPackages.haskoin-store
- kvrocks
- matrix-conduit
- prometheus-kvrocks-exporter
- solana-agave
- solana-cli
- stalwart-enterprise
- stalwart_0_15
- stalwart_0_16
- stalwart_1_0
- surrealdb
- zenoh-backend-filesystem
- zenoh-backend-rocksdb

  :white_check_mark: 5 packages built:

- haskellPackages.haskoin-node
- haskellPackages.rocksdb-haskell
- haskellPackages.rocksdb-haskell-jprupp
- haskellPackages.rocksdb-query
- rocksdb
