From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netmaker-full: 1.7.0 -> 1.8.0
Date: Wed, 18 Nov 2026 21:27:44 +0000
Message-ID: <589652.c6992141940@nixpkgs.nixlore.dev>
In-Reply-To: <589652@nixpkgs.nixlore.dev>
References: <589652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589652#issuecomment-6992141940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589652`
Commit: [`c8791b9b262177f61150835ab91be970c1f39079`](https://github.com/NixOS/nixpkgs/commit/c8791b9b262177f61150835ab91be970c1f39079) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8791b9b262177f61150835ab91be970c1f39079..pull/589652/head))
Merge: [`d251e540f67a00358a4b91218d77c5668da4fbd4`](https://github.com/NixOS/nixpkgs/commit/d251e540f67a00358a4b91218d77c5668da4fbd4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44399909604/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1xzfj22z084wgn7jhggfqi13ssknll2-netmaker-1.8.0 \
  /nix/store/gj2bfja2c87i8bx7yqbhb9pz7zj0689x-netmaker-1.8.0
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

- netmaker
- netmaker-full

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- netmaker
- netmaker-full
