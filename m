From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pingtunnel: 3.0 -> 3.1
Date: Fri, 06 Nov 2026 00:59:52 +0000
Message-ID: <583815.c6673745475@nixpkgs.nixlore.dev>
In-Reply-To: <583815@nixpkgs.nixlore.dev>
References: <583815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583815#issuecomment-6673745475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583815`
Commit: [`19d48bcdf6578080a91a1ae6cb85caad9873c9dc`](https://github.com/NixOS/nixpkgs/commit/19d48bcdf6578080a91a1ae6cb85caad9873c9dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19d48bcdf6578080a91a1ae6cb85caad9873c9dc..pull/583815/head))
Merge: [`184360bd4e5c60d43cc0a7dcd5edb905664d7995`](https://github.com/NixOS/nixpkgs/commit/184360bd4e5c60d43cc0a7dcd5edb905664d7995)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139848966/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dcffxjjcyvdq5fyqdq85mrl2hym72jik-pingtunnel-3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/majn0crb9d3jp88js2yckm914gxzhkdi-pingtunnel-3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pingtunnel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pingtunnel

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pingtunnel
