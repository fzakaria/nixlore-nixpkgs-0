From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyff: 1.11.3 -> 1.11.4
Date: Sun, 26 Apr 2026 20:14:38 +0000
Message-ID: <513539.c4322906703@nixpkgs.nixlore.dev>
In-Reply-To: <513539@nixpkgs.nixlore.dev>
References: <513539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513539#issuecomment-4322906703
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513539`
Commit: [`087e4a043e0d7288fad266598872afa10d38c30c`](https://github.com/NixOS/nixpkgs/commit/087e4a043e0d7288fad266598872afa10d38c30c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/087e4a043e0d7288fad266598872afa10d38c30c..pull/513539/head))
Merge: [`52bbdea6a2bd0df78df9314939193a4b0af272b1`](https://github.com/NixOS/nixpkgs/commit/52bbdea6a2bd0df78df9314939193a4b0af272b1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965730285

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513539-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wjj9iv17dddxh0vnxqv1lb7sn9xgrvgg-dyff-1.11.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513539-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ybvmvi84269jfxmndm7c6gfha8i6wxzd-dyff-1.11.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513539-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pv2sqrm2jdq64f3456a5x8s6mrn633vq-dyff-1.11.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513539-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qrkwzqnw99m2ixprc43933jl1xqg29zk-dyff-1.11.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dyff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dyff

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dyff

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dyff
