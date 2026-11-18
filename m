From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netmaker: 1.7.0 -> 1.8.0
Date: Wed, 18 Nov 2026 21:28:23 +0000
Message-ID: <589656.c6992156111@nixpkgs.nixlore.dev>
In-Reply-To: <589656@nixpkgs.nixlore.dev>
References: <589656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589656#issuecomment-6992156111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589656`
Commit: [`fe5274a495e70404bb7d7e128e4b8d285271ad88`](https://github.com/NixOS/nixpkgs/commit/fe5274a495e70404bb7d7e128e4b8d285271ad88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe5274a495e70404bb7d7e128e4b8d285271ad88..pull/589656/head))
Merge: [`74e5062ac030b694d1adf5ad6ab004efdb72abe8`](https://github.com/NixOS/nixpkgs/commit/74e5062ac030b694d1adf5ad6ab004efdb72abe8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44399664108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gj2bfja2c87i8bx7yqbhb9pz7zj0689x-netmaker-1.8.0 \
  /nix/store/c1xzfj22z084wgn7jhggfqi13ssknll2-netmaker-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydasc8s4fdgrjwh1q201bgcqn1fj31qs-netmaker-1.8.0 \
  /nix/store/gdcksf8kz6y8ihkhdn6l4dlff07662sb-netmaker-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjrk6z2254hs2jik4c0vm4clmn4c16rq-netmaker-1.8.0 \
  /nix/store/ksbaafimqif62ishn65ddqxglcqjjmkf-netmaker-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- netmaker-full
- netmaker

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- netmaker-full
- netmaker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- netmaker
- netmaker-full
