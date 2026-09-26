From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-t32: 9.0.1 -> 9.0.2
Date: Sat, 26 Sep 2026 12:17:55 +0000
Message-ID: <560641.c5846204590@nixpkgs.nixlore.dev>
In-Reply-To: <560641@nixpkgs.nixlore.dev>
References: <560641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560641#issuecomment-5846204590
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 560641`
Commit: [`a3af078d5e9ef3a2f4fa042cd63a790d5d96035c`](https://github.com/NixOS/nixpkgs/commit/a3af078d5e9ef3a2f4fa042cd63a790d5d96035c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3af078d5e9ef3a2f4fa042cd63a790d5d96035c..pull/560641/head))
Merge: [`e47be46ac752aa3aa7d4d181e6f685cd92c42729`](https://github.com/NixOS/nixpkgs/commit/e47be46ac752aa3aa7d4d181e6f685cd92c42729)

Logs: https://github.com/aciceri/nixpkgs-review-gha/actions/runs/36240218151/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/j7mdsixr056r1l852xddawgpwbryfjjy-evil-helix-20250915 \
  /nix/store/gn455ilii2n1m738zibjzw4g86bspgdn-python3.14-tree-sitter-t32-9.0.2 \
  /nix/store/4f18bshq07dxp2s52g8d40p3qmvy73a5-helix-25.07.1 \
  /nix/store/ypdiyrzwlxw4nmqyz6kbmwlfiz2gls81-tree-sitter-t32-9.0.2 \
  /nix/store/5vyl0i28n00i6n5rjh2g84s3yxhbbjlq-python3.13-tree-sitter-t32-9.0.2 \
  /nix/store/8cbcr4w7qyqli6s5b4rddvcr1wz336hk-python3.14-tree-sitter-t32-9.0.2-dist \
  /nix/store/b87fqz1vwsp9wkg8dscmyw2jz53x77jl-steelix-0-unstable-2026-05-21 \
  /nix/store/52iilvnpvskm020m6f4jzc0kk7jjx69c-python3.13-tree-sitter-t32-9.0.2-dist \
  /nix/store/kxn53pmypysj1q8ni56hma8mdnb54qk9-diffsitter-0.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/7p9p2wydh2pkd0x20pxjm17vwlrfkpif-python3.13-tree-sitter-t32-9.0.2 \
  /nix/store/5qhqydz7asq581kal4jl7kbr3cd7p5jn-python3.13-tree-sitter-t32-9.0.2-dist \
  /nix/store/yd7zijn5yj52gvbbv0pf62c7v7ajyzsc-steelix-0-unstable-2026-05-21 \
  /nix/store/by4hwj57r7lm7hrqa0x35givbvgdymz6-diffsitter-0.8.4 \
  /nix/store/3hc0jv0x30wp4g1nxzxc5qvcr3nx20qb-evil-helix-20250915 \
  /nix/store/gvv53rrabqyaxsrpyqa6qpyz0zhlzmyg-helix-25.07.1 \
  /nix/store/wspdx81vwvj7y6sxqhgpmy9piclslqqg-python3.14-tree-sitter-t32-9.0.2 \
  /nix/store/jgcsgbkh66p6g3zj9wmqjng4wy95sf2z-tree-sitter-t32-9.0.2 \
  /nix/store/qz8zdwd72qjjpy94a4y396fm4g8b25m5-python3.14-tree-sitter-t32-9.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-aciceri.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-aciceri.cachix.org-1:CqoyFuw7rx1E7hyeRE/lZCtBw4DnZxCylwz0LtTqa4o=
  ' \
  /nix/store/qswsylxk3fxyjzpgx1cz3rhmdkxx1ljb-helix-25.07.1 \
  /nix/store/5rwdxz212vkkawlf4yn1ky3nr94qr7f4-steelix-0-unstable-2026-05-21 \
  /nix/store/r1ixnwsvnxr8glsjm4r7z5p77hsjnyzj-evil-helix-20250915 \
  /nix/store/v4kih9lnpjd3brbzqak0cwsrs9hrczw8-diffsitter-0.8.4 \
  /nix/store/2nnmn90f0vphp7d17nf5yyx0kkclrp3w-python3.13-tree-sitter-t32-9.0.2 \
  /nix/store/bxsncmsmhlmrib2plivpgbrncajq09nv-tree-sitter-t32-9.0.2 \
  /nix/store/cpz0rslc292pbv18b5icmvlgl19zx2vr-python3.14-tree-sitter-t32-9.0.2-dist \
  /nix/store/x9h5y79aj8szz96dhxghdp0i7azkq1k4-python3.13-tree-sitter-t32-9.0.2-dist \
  /nix/store/nkzw1dw6s2fr6qsvq62695h3fpj0ic48-python3.14-tree-sitter-t32-9.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-t32
- python313Packages.tree-sitter-grammars.tree-sitter-t32
- python314Packages.tree-sitter-grammars.tree-sitter-t32

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-t32
- python314Packages.tree-sitter-grammars.tree-sitter-t32
- python313Packages.tree-sitter-grammars.tree-sitter-t32

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-t32
- python314Packages.tree-sitter-grammars.tree-sitter-t32
- steelix
- tree-sitter-grammars.tree-sitter-t32
