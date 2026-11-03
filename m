From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 5.7.4 -> 5.9.0
Date: Tue, 03 Nov 2026 09:41:34 +0000
Message-ID: <581550.c6600251587@nixpkgs.nixlore.dev>
In-Reply-To: <581550@nixpkgs.nixlore.dev>
References: <581550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581550#issuecomment-6600251587
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581550`
Commit: [`ca270494c32488777d7782256e798cc730d96e41`](https://github.com/NixOS/nixpkgs/commit/ca270494c32488777d7782256e798cc730d96e41) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca270494c32488777d7782256e798cc730d96e41..pull/581550/head))
Merge: [`3393cab25ec5382ac1b14295526ba111803023cf`](https://github.com/NixOS/nixpkgs/commit/3393cab25ec5382ac1b14295526ba111803023cf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41607436839/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nkn8xymllgl1l59k8vds48vamgwy9hkv-skim-5.9.0 \
  /nix/store/5w4rl9vl797la0mx76xvl0qq4gq792is-skim-5.9.0-vim \
  /nix/store/qk74dykzk26khn5b6wa2gfl259pdpkd4-skim-5.9.0-man \
  /nix/store/wwi9wir41wdcd7d3isrhbrrf0mp9r1ka-vimplugin-skim-5.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mx5sndni2kwgs64jypxq72pr3bg9ivc4-skim-5.9.0-man \
  /nix/store/y4dwxjybmv77qih5dqxi764fs6gnwdrr-skim-5.9.0-vim \
  /nix/store/zhcxv2dab7ykjjmpbz2n1yv8gk834c59-skim-5.9.0 \
  /nix/store/vz7bby6kdrgncw8bh5d4lrz8604vxm42-vimplugin-skim-5.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nj88ws43rpni9swhnsnda7p90zk7x67-skim-5.9.0 \
  /nix/store/mafwjcnkqh6rswfxhpz9g9n6m7iv425d-skim-5.9.0-man \
  /nix/store/q4n3nykn410gyj3h5xdmwdljyihxj9c8-skim-5.9.0-vim \
  /nix/store/35688aqz41pfzrg9madx7yngjmpn62mw-vimplugin-skim-5.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- skim
- vimPlugins.skim

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- skim
- vimPlugins.skim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- skim
- vimPlugins.skim
