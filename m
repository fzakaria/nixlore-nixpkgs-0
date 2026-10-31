From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-d: 0.8.2-unstable-2025-06-29 -> 0.9.1-unstable-2026-06-19
Date: Sat, 31 Oct 2026 04:56:21 +0000
Message-ID: <519256.c6539273407@nixpkgs.nixlore.dev>
In-Reply-To: <519256@nixpkgs.nixlore.dev>
References: <519256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519256#issuecomment-6539273407
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 519256 --eval local`
Commit: [`f9d58300191ed7d50fcee6a7b9c6abab6ee77e94`](https://github.com/NixOS/nixpkgs/commit/f9d58300191ed7d50fcee6a7b9c6abab6ee77e94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f9d58300191ed7d50fcee6a7b9c6abab6ee77e94..pull/519256/head))
Merge: [`a2129c18ab5acea0c2b0be9fd232d28cc094e1cb`](https://github.com/NixOS/nixpkgs/commit/a2129c18ab5acea0c2b0be9fd232d28cc094e1cb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41168331851/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kaaqaw0slsdrfhpw62avch9i4q0k2ply-diffsitter-0.8.4 \
  /nix/store/527h1klf14arpjkamq48lc60qrkjkgvs-steelix-0-unstable-2026-10-18 \
  /nix/store/7c0v1filkccj21dfcr6z3zpdgfmmnw25-python3.14-tree-sitter-d-0.9.1+unstable20260619-dist \
  /nix/store/g88l8l941hd3895xfnwkbchdzp70fijz-python3.13-tree-sitter-d-0.9.1+unstable20260619-dist \
  /nix/store/45qg52n2qgvmy0vz5ja4af5rz3bhcssm-evil-helix-20250915 \
  /nix/store/4d2cnrd0crzkq56kc5aigmips0xly31i-python3.14-tree-sitter-d-0.9.1+unstable20260619 \
  /nix/store/300fvikxinfsd298n2aj77z80xgvy3by-helix-25.07.1 \
  /nix/store/yx3ww5bq5wd7g3acw2a02cggkjzynwvz-tree-sitter-d-0.9.1-unstable-2026-06-19 \
  /nix/store/bxqrmmjpjkj5dbkmajbvhaaiqgm7lgc7-python3.13-tree-sitter-d-0.9.1+unstable20260619
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bg3w2pqgj3jjbxkwazdji2nr1vkz53h3-python3.13-tree-sitter-d-0.9.1+unstable20260619 \
  /nix/store/nrrrbqw3f72mpfxga39qr8n23zhppxay-tree-sitter-d-0.9.1-unstable-2026-06-19 \
  /nix/store/1b7k9li72iaa43mx4grlry0faw5a7q6m-python3.14-tree-sitter-d-0.9.1+unstable20260619-dist \
  /nix/store/4cf3jhd77kmq99ray84gxbwyamwjfbky-steelix-0-unstable-2026-10-18 \
  /nix/store/1hb33zwc9ggrbyl8gfg7r5jqj7r9ifw8-evil-helix-20250915 \
  /nix/store/m2vqdb1sw5pqwkw11q10wp6w4wfjry0v-helix-25.07.1 \
  /nix/store/a46ah58fi4crkzivq5hbff5cx9wfhylq-python3.13-tree-sitter-d-0.9.1+unstable20260619-dist \
  /nix/store/f9h5abnj0f2qmc9pzzxici1parprvq0v-python3.14-tree-sitter-d-0.9.1+unstable20260619 \
  /nix/store/3glvwlsxi1gyzalj4spnq7mqfar6ijaa-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3r15kqfi9knixs625xy6pnvfph1g5bhs-python3.13-tree-sitter-d-0.9.1+unstable20260619 \
  /nix/store/hl8z8x49rs6j3bhh41jbxxdq4jhzhqv6-helix-25.07.1 \
  /nix/store/9xb47cxg3j440l19rlyc87k99rn8dn46-steelix-0-unstable-2026-10-18 \
  /nix/store/crc89lcwfvbpr4md0hcq4pi91h6s2kil-evil-helix-20250915 \
  /nix/store/h4swka1v4c1d9rgcib0jcwk4zi2ad8lf-diffsitter-0.8.4 \
  /nix/store/3g0hxsfxxd216qcygkz8lxpagyrkskfn-tree-sitter-d-0.9.1-unstable-2026-06-19 \
  /nix/store/ashlhmaz1i9smh0psw366lmcjkw8sfkr-python3.14-tree-sitter-d-0.9.1+unstable20260619 \
  /nix/store/1hkw5pb0mnvk7mwbb3c0mlxjp9jskrlq-python3.14-tree-sitter-d-0.9.1+unstable20260619-dist \
  /nix/store/9bzabqy18vsc54fgj4w90dfah46zlw3y-python3.13-tree-sitter-d-0.9.1+unstable20260619-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-d
- python313Packages.tree-sitter-grammars.tree-sitter-d
- python314Packages.tree-sitter-grammars.tree-sitter-d

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-d
- python314Packages.tree-sitter-grammars.tree-sitter-d
- python313Packages.tree-sitter-grammars.tree-sitter-d

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-d
- python314Packages.tree-sitter-grammars.tree-sitter-d
- steelix
- tree-sitter-grammars.tree-sitter-d
