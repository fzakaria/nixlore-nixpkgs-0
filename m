From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wal-g: 3.0.7 -> 3.0.9
Date: Fri, 13 Nov 2026 08:08:28 +0000
Message-ID: <587302.c6847612467@nixpkgs.nixlore.dev>
In-Reply-To: <587302@nixpkgs.nixlore.dev>
References: <587302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587302#issuecomment-6847612467
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587302`
Commit: [`a9f8b1399721402e311ed696d63977039d4227da`](https://github.com/NixOS/nixpkgs/commit/a9f8b1399721402e311ed696d63977039d4227da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a9f8b1399721402e311ed696d63977039d4227da..pull/587302/head))
Merge: [`20d5105d34b477f91401aa2031895541ebc5b1f1`](https://github.com/NixOS/nixpkgs/commit/20d5105d34b477f91401aa2031895541ebc5b1f1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43390167484/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdl9q75718gd6icvhrm0bmhk2v4yh0w3-wal-g-3.0.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/855q6qmjmvz2lwdgrlvl437qka0wa42x-wal-g-3.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wal-g

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wal-g

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- wal-g
