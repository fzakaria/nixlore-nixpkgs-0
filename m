From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.10.0 -> 17.12.0
Date: Mon, 21 Sep 2026 04:47:08 +0000
Message-ID: <565412.c5755536643@nixpkgs.nixlore.dev>
In-Reply-To: <565412@nixpkgs.nixlore.dev>
References: <565412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565412#issuecomment-5755536643
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565412`
Commit: [`c14fea2479a91d5126819545186b58b0db2adf54`](https://github.com/NixOS/nixpkgs/commit/c14fea2479a91d5126819545186b58b0db2adf54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c14fea2479a91d5126819545186b58b0db2adf54..pull/565412/head))
Merge: [`95c49d797f4d12afb4bdf45a2c4eacb0643b517c`](https://github.com/NixOS/nixpkgs/commit/95c49d797f4d12afb4bdf45a2c4eacb0643b517c)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/35561656243/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/rsk6p0azfpsx9vijjqz19wly75r0ij2f-topgrade-17.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8cym3ldynpvlk4368p7kbcwp9c900f3m-topgrade-17.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pvzjgq84vjsx99kaxm43zqnvb37ijr60-topgrade-17.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
