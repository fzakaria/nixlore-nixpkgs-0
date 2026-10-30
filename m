From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-yaml: 1.9.1 -> 1.9.3
Date: Fri, 30 Oct 2026 21:09:20 +0000
Message-ID: <552073.c6533511166@nixpkgs.nixlore.dev>
In-Reply-To: <552073@nixpkgs.nixlore.dev>
References: <552073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552073#issuecomment-6533511166
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 552073`
Commit: [`a892f76eb8710eb0cb5baca08840348926af333c`](https://github.com/NixOS/nixpkgs/commit/a892f76eb8710eb0cb5baca08840348926af333c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a892f76eb8710eb0cb5baca08840348926af333c..pull/552073/head))
Merge: [`874b81a6f819fe928331bca44b2b1d130ea2def3`](https://github.com/NixOS/nixpkgs/commit/874b81a6f819fe928331bca44b2b1d130ea2def3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41127776523/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfgbxnmdzyl92nl9yrnmsfgmkmd43fkn-coc-yaml-1.9.3 \
  /nix/store/jix7jawk2pw03bsysj3fjbvfa1z193l2-vimplugin-coc-yaml-1.9.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vj7lpqmx3vqn36csj1bp0dafxh993nb-vimplugin-coc-yaml-1.9.3 \
  /nix/store/v5bahfdqm609zz1z3mgm96835zvwanh7-coc-yaml-1.9.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zr0pnpf44lvwn33f5crpw9j64kf5a6g3-vimplugin-coc-yaml-1.9.3 \
  /nix/store/df7jbkimmrlvbkiy4y8nd1bc6g4hrl0z-coc-yaml-1.9.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-yaml
- vimPlugins.coc-yaml

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-yaml
- vimPlugins.coc-yaml

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-yaml
- vimPlugins.coc-yaml
