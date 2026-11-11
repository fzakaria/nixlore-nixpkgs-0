From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mochi: 26.9.2 -> 26.10.1
Date: Wed, 11 Nov 2026 10:43:59 +0000
Message-ID: <586557.c6793701684@nixpkgs.nixlore.dev>
In-Reply-To: <586557@nixpkgs.nixlore.dev>
References: <586557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586557#issuecomment-6793701684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586557`
Commit: [`1e58c1497f1da67a67fb08fbfcff50cddd671870`](https://github.com/NixOS/nixpkgs/commit/1e58c1497f1da67a67fb08fbfcff50cddd671870) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e58c1497f1da67a67fb08fbfcff50cddd671870..pull/586557/head))
Merge: [`96a4bbd553d189afa5eacd0313eeb8e7933c5e7c`](https://github.com/NixOS/nixpkgs/commit/96a4bbd553d189afa5eacd0313eeb8e7933c5e7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43005022646/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gx167dr16m7skv1crzry9w60nn444p84-mochi-26.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r8rkvmf6qvhv7sqvjpjdm1sn1d59rix-mochi-26.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y10l7jbki27wxaip5sc9jl1maafp3bz4-mochi-26.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mochi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mochi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mochi
