From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-tact: 1.6.0-unstable-2025-05-01 -> 1.6.0-unstable-2026-07-08
Date: Sat, 31 Oct 2026 04:55:52 +0000
Message-ID: <519247.c6539269342@nixpkgs.nixlore.dev>
In-Reply-To: <519247@nixpkgs.nixlore.dev>
References: <519247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519247#issuecomment-6539269342
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 519247 --eval local`
Commit: [`851c82a210b9720a71fb44aae1848ff615cb3dcb`](https://github.com/NixOS/nixpkgs/commit/851c82a210b9720a71fb44aae1848ff615cb3dcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/851c82a210b9720a71fb44aae1848ff615cb3dcb..pull/519247/head))
Merge: [`cb1bdd42ffee723872ae098b1fec3d39fa21390b`](https://github.com/NixOS/nixpkgs/commit/cb1bdd42ffee723872ae098b1fec3d39fa21390b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41168371270/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znz3pr8sj7ipix91sjkg5f0g9l7a9jly-python3.14-tree-sitter-tact-1.6.0+unstable20260708 \
  /nix/store/v2scvlqypbppb729bly1z4b891h9jlay-python3.13-tree-sitter-tact-1.6.0+unstable20260708 \
  /nix/store/v0hywxjky12qhkfi5jinvk57vw1iah79-diffsitter-0.8.4 \
  /nix/store/iyi1gjj90gawsg1b85q59hp5wr0pmvqv-steelix-0-unstable-2026-10-18 \
  /nix/store/rmy8q0sl8r9ja4glgl4f43wdqh3slr5i-python3.13-tree-sitter-tact-1.6.0+unstable20260708-dist \
  /nix/store/9akncnw7gl402048y1y44jn7wm92j9v8-evil-helix-20250915 \
  /nix/store/s68zbv4xs8aszmbn6vx433jxzczyads0-helix-25.07.1 \
  /nix/store/i3z3ih12v44g00fs9ghgr8rb05avzbqq-tree-sitter-tact-1.6.0-unstable-2026-07-08 \
  /nix/store/xb5dfgg74jqz92kv47d16gg7nls4y348-python3.14-tree-sitter-tact-1.6.0+unstable20260708-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8qca7ijcjbfrqmq28i16z65fa94g3qds-python3.13-tree-sitter-tact-1.6.0+unstable20260708 \
  /nix/store/dgn50nd3kw3lkxmnzrcv2lbmky1ivxx6-python3.14-tree-sitter-tact-1.6.0+unstable20260708 \
  /nix/store/n9iv9lqvyp65wchfrqdd29kxwia2d78q-steelix-0-unstable-2026-10-18 \
  /nix/store/8sf7qxyshvwz6j6q3ryqya3q1acssl3f-tree-sitter-tact-1.6.0-unstable-2026-07-08 \
  /nix/store/rrhl8yal1psyl3jb9w3c0ln6p0pj3gpl-evil-helix-20250915 \
  /nix/store/i4vx74qgd2572095z84wnldpxlyp007p-python3.13-tree-sitter-tact-1.6.0+unstable20260708-dist \
  /nix/store/3z01v8wf6p0vl95xxfihrwsr3mprw6gd-helix-25.07.1 \
  /nix/store/ga5hmd6bhm5jlgd6kq57i55d5qvc386i-python3.14-tree-sitter-tact-1.6.0+unstable20260708-dist \
  /nix/store/8dxvp08b3pih27ygcr6wpz4bp3kbl1ai-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/860g619i38acjjld2ryglqngi980pnan-helix-25.07.1 \
  /nix/store/z1x9nsbc9j6hs2xqpirq2rgnp12d3s79-steelix-0-unstable-2026-10-18 \
  /nix/store/0ic293k803lq2cfdvwg46h31jxh488xv-evil-helix-20250915 \
  /nix/store/59k7bsmynmkjcy8p6q020j40dd1i9wzs-python3.13-tree-sitter-tact-1.6.0+unstable20260708-dist \
  /nix/store/k6q1bm97wz18zqqaxnws56ll06rdjqvz-diffsitter-0.8.4 \
  /nix/store/xqzlax47bp3rk41l3sngyysqmj2ycfic-python3.14-tree-sitter-tact-1.6.0+unstable20260708-dist \
  /nix/store/7yw1r9h4d2r4ssxs9nqmihgnlijhsalz-python3.13-tree-sitter-tact-1.6.0+unstable20260708 \
  /nix/store/lwnk9n6bggaddpc6qid15rl02mcn9wig-tree-sitter-tact-1.6.0-unstable-2026-07-08 \
  /nix/store/a2x854lliw5apax7rhrajpmxxi09p27k-python3.14-tree-sitter-tact-1.6.0+unstable20260708
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-tact

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-tact

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- steelix
- tree-sitter-grammars.tree-sitter-tact
