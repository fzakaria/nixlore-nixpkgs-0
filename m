From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libytnef: 2.1.2 -> 2.1.5
Date: Fri, 20 Nov 2026 20:37:48 +0000
Message-ID: <590913.c7050054163@nixpkgs.nixlore.dev>
In-Reply-To: <590913@nixpkgs.nixlore.dev>
References: <590913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590913#issuecomment-7050054163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590913`
Commit: [`c54a5332d31cd901d1c0ec39df8c7764f41e704d`](https://github.com/NixOS/nixpkgs/commit/c54a5332d31cd901d1c0ec39df8c7764f41e704d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c54a5332d31cd901d1c0ec39df8c7764f41e704d..pull/590913/head))
Merge: [`a819a217a1d18f6ccf67c1ad0e491ee70fb02506`](https://github.com/NixOS/nixpkgs/commit/a819a217a1d18f6ccf67c1ad0e491ee70fb02506)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811497759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v8xwj9r2vh7w12h3pvdf65v0rmxg8hs1-claws-mail-4.4.0 \
  /nix/store/n9f8r5qnb8bqjjqc6z255gbqzq4ri707-convey-51.0 \
  /nix/store/7vda9msgd8bbdv4x3qpyf94js2chccjh-geary-46.0 \
  /nix/store/mssqbvfr8gfxra27f04mpv1nlbkymfyc-libytnef-2.1.3 \
  /nix/store/gsg175par9hrwplp4x337ckgrn1kgnki-sogo-5.12.13 \
  /nix/store/2d46j5vqwgrmbyfgxgklgrca1w9106wr-claws-mail-4.4.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/652qixh557svqyq8fbwbvsfskm790ikw-convey-51.0 \
  /nix/store/6dy57ijhd3c78m7psjpq5r3x136hz5qh-claws-mail-4.4.0-dev \
  /nix/store/9ag5h9ls5ny8m8yjv5lfy96z8cg311yy-claws-mail-4.4.0 \
  /nix/store/mw9fzr60i9xlc8ry9c9v0144afivk31d-sogo-5.12.13 \
  /nix/store/c76d50hrlr1rr3gjlxl362jhjycicx0k-geary-46.0 \
  /nix/store/59piy44kms1dsmdym4g51z03s27ddgli-libytnef-2.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrs1a5nrd9jyc97yb1acm4rwmxp9vawr-libytnef-2.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- claws-mail
- libytnef
- sogo
- convey
- geary

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- claws-mail
- libytnef
- sogo
- geary
- convey

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libytnef
