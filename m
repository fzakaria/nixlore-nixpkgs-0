From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: 3.94.2 -> 3.95.1
Date: Fri, 24 Apr 2026 02:09:38 +0000
Message-ID: <511023.c4309951701@nixpkgs.nixlore.dev>
In-Reply-To: <511023@nixpkgs.nixlore.dev>
References: <511023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511023#issuecomment-4309951701
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511023`
Commit: [`42e23ca8c8fcf693fd274eef386f1c208d809d41`](https://github.com/NixOS/nixpkgs/commit/42e23ca8c8fcf693fd274eef386f1c208d809d41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42e23ca8c8fcf693fd274eef386f1c208d809d41..pull/511023/head))
Merge: [`34408dc9c2aa1e8398ded290d7fce8177305a3a0`](https://github.com/NixOS/nixpkgs/commit/34408dc9c2aa1e8398ded290d7fce8177305a3a0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24868470363

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511023-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6n957nbaa1vgsi7lrahh2wq6q6hrvbd1-php-cs-fixer-3.95.1 \
  /nix/store/lsz8xjz5i7pp96grav57nsyvalsikcb7-php-cs-fixer-3.95.1 \
  /nix/store/5cfl4kisyaxnbr9bk0dvzb6w0p5izvv1-php-cs-fixer-3.95.1 \
  /nix/store/sg8hgzwqk6fxz4plv2xq1qpvl6jfdacv-php-cs-fixer-3.95.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511023-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/aamyvm3cinaxg8gjzg242x66114l743s-php-cs-fixer-3.95.1 \
  /nix/store/2g58fmc0gsviip3ymbnw980jyf812nrd-php-cs-fixer-3.95.1 \
  /nix/store/i6a6zqmrrazhpjqyb1dwipam13di5qiz-php-cs-fixer-3.95.1 \
  /nix/store/5c2iz6a9dydas6drrpssavcsla3zrf2j-php-cs-fixer-3.95.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511023-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qki0n283f58q9g8llhnilv52rr5mjfap-php-cs-fixer-3.95.1 \
  /nix/store/d6g8hzbk8w9cxslhch2j76iclf7gx0ql-php-cs-fixer-3.95.1 \
  /nix/store/jxhclx6j0sj5bv5kv0vaj822c9prchi7-php-cs-fixer-3.95.1 \
  /nix/store/v1491hadf680n0l7jbfrc2px8gxzhz2r-php-cs-fixer-3.95.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511023-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r8rrdb9cip4im3yb2z5brnsxfsjp13m0-php-cs-fixer-3.95.1 \
  /nix/store/hmsfdlr9yzkd0kaap7qpnns3ixdavpa8-php-cs-fixer-3.95.1 \
  /nix/store/d5zzbm7g5ckszbdgaa4fjy0vhjm7kzsk-php-cs-fixer-3.95.1 \
  /nix/store/apm7j6qjfxfxzcqm6als2lw4f05hdcgd-php-cs-fixer-3.95.1
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- php85Packages.php-cs-fixer

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- php85Packages.php-cs-fixer

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- php85Packages.php-cs-fixer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- php82Packages.php-cs-fixer
- php83Packages.php-cs-fixer
- phpPackages.php-cs-fixer (php84Packages.php-cs-fixer)
- php85Packages.php-cs-fixer
