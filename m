From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-knots: fix signature hash mismatch
Date: Mon, 23 Feb 2026 02:43:16 +0000
Message-ID: <493168.c3942225342@nixpkgs.nixlore.dev>
In-Reply-To: <493168@nixpkgs.nixlore.dev>
References: <493168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493168#issuecomment-3942225342
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493168`
Commit: [`42914e9c26f95a1d5e65b71f8cf5d4f0bf9f333b`](https://github.com/NixOS/nixpkgs/commit/42914e9c26f95a1d5e65b71f8cf5d4f0bf9f333b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42914e9c26f95a1d5e65b71f8cf5d4f0bf9f333b..pull/493168/head))
Merge: [`c443ca449d00deb6a106564897e320e096859bab`](https://github.com/NixOS/nixpkgs/commit/c443ca449d00deb6a106564897e320e096859bab)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22289319728

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493168-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gw40064l1i0fn3bfnx0p2kk5n9m8wrg5-bitcoin-knots-29.3.knots20260210 \
  /nix/store/qm8kr2jap4mb58yx6l2zyp66q7lk5ayj-bitcoind-knots-29.3.knots20260210
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493168-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/13qgdmzihc59cvh782a8q17ypjhpzw7l-bitcoin-knots-29.3.knots20260210 \
  /nix/store/d876v3h8zxwaj55b4cgqgkld5i128jxr-bitcoind-knots-29.3.knots20260210
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493168-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i8vvlwf6xx2zh070x37i5v5x1z6my4q9-bitcoin-knots-29.3.knots20260210 \
  /nix/store/nqyyc0rxihfi4f62ip8bs1f6hw2fkbf1-bitcoind-knots-29.3.knots20260210
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493168-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/afccqb8gc6g1bjj9z35w54xid3ajfwnb-bitcoin-knots-29.3.knots20260210 \
  /nix/store/s3yy8g6siif7af4bq8y9l03iqcsyhmqn-bitcoind-knots-29.3.knots20260210
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bitcoin-knots
- bitcoind-knots

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bitcoin-knots
- bitcoind-knots

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- bitcoin-knots
- bitcoind-knots

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- bitcoin-knots
- bitcoind-knots
