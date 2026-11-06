From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2-proxy: 7.15.5 -> 7.15.6
Date: Fri, 06 Nov 2026 01:24:20 +0000
Message-ID: <583771.c6674124932@nixpkgs.nixlore.dev>
In-Reply-To: <583771@nixpkgs.nixlore.dev>
References: <583771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583771#issuecomment-6674124932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583771`
Commit: [`d1b4347905688d9b2667757e95c9531dbbcded77`](https://github.com/NixOS/nixpkgs/commit/d1b4347905688d9b2667757e95c9531dbbcded77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1b4347905688d9b2667757e95c9531dbbcded77..pull/583771/head))
Merge: [`a38e547aac618e810fdaff0470ac9b2a26d28839`](https://github.com/NixOS/nixpkgs/commit/a38e547aac618e810fdaff0470ac9b2a26d28839)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141763241/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3vvlqw3sgjvrb2s28nsf6bmbsibw1a5q-oauth2-proxy-7.15.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rp38rix30iz3b29iipddjafxj4pxv96h-oauth2-proxy-7.15.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oauth2-proxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oauth2-proxy

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- oauth2-proxy
