From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.12.2 -> 17.12.3
Date: Mon, 12 Oct 2026 12:41:12 +0000
Message-ID: <573172.c6124460087@nixpkgs.nixlore.dev>
In-Reply-To: <573172@nixpkgs.nixlore.dev>
References: <573172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573172#issuecomment-6124460087
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573172`
Commit: [`ae29d7bc5d0b7a794526fd9a34eb127cf96a1d18`](https://github.com/NixOS/nixpkgs/commit/ae29d7bc5d0b7a794526fd9a34eb127cf96a1d18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae29d7bc5d0b7a794526fd9a34eb127cf96a1d18..pull/573172/head))
Merge: [`335621103b9dace1f0c1353b841fb03c7bfd190e`](https://github.com/NixOS/nixpkgs/commit/335621103b9dace1f0c1353b841fb03c7bfd190e)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/38249438360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/r8ya8djn3vi4gj5gw0pkm79l2vgfjnjb-topgrade-17.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/qc3y3lnd39yy1x83yp47fj8mmqgfd24b-topgrade-17.12.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/605a3wxbvnlqr5cbwqh094lzv0zbkz7z-topgrade-17.12.3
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
