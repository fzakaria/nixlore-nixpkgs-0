From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: 4.15.0 -> 4.15.1
Date: Wed, 18 Nov 2026 21:17:32 +0000
Message-ID: <589710.c6991911744@nixpkgs.nixlore.dev>
In-Reply-To: <589710@nixpkgs.nixlore.dev>
References: <589710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589710#issuecomment-6991911744
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589710`
Commit: [`6c4cc22b09b7ee3a0cc737bf8dee8c314aaab628`](https://github.com/NixOS/nixpkgs/commit/6c4cc22b09b7ee3a0cc737bf8dee8c314aaab628) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c4cc22b09b7ee3a0cc737bf8dee8c314aaab628..pull/589710/head))
Merge: [`f2a9b93ac7765a2f532f076d7b90a421e7af1ea0`](https://github.com/NixOS/nixpkgs/commit/f2a9b93ac7765a2f532f076d7b90a421e7af1ea0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44397169026/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dj1k1i8s048v5zv749sv2lcwfh23img5-python3.13-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/jvvfanf0ydjndcd102w36s2zh41idh2n-python3.14-pwntools-4.15.1-dist \
  /nix/store/knjzswpkywnnan4gwhjdirk32myyn76q-python3.13-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/4n4m72dw664g6ah1gb1yci31x1yq1s36-python3.14-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/ajs8s49qcvx22dibwb51c91wh80s90pb-python3.14-pwntools-4.15.1-dist \
  /nix/store/q8hnxbix2dp6v7ar3a6zgz01bvmip90h-python3.14-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/kff9w41pj27qy2gy9b4c1j97n6gigg0k-python3.13-pwntools-4.15.1 \
  /nix/store/dlyppgrp65lbh72zxgfzlq92f60zs8ga-python3.14-pwntools-4.15.1 \
  /nix/store/22j3f62qri3yyrnmq4bmnpqy85r34ar7-python3.13-pwntools-4.15.1-dist \
  /nix/store/kf99bkgs6dcb4xkfyxqj27z56wsdvjmg-python3.14-pwntools-4.15.1 \
  /nix/store/y5g5gg8avjndmsmraiicgqvkpwimdw7r-adenum-0-unstable-2022-04-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6m086bxz3jvk3xz9f2d8gwlrbng7rxz4-python3.14-pwntools-4.15.1-dist \
  /nix/store/n8pqqihld610kpaj5jw6qv4g5aqw027c-python3.13-pwntools-4.15.1-dist \
  /nix/store/wwby7gs22jaz0pcpx9cg5plraxv2sydm-adenum-0-unstable-2022-04-01 \
  /nix/store/rivsd1qdnd69qrhzfs80ii208bpmc9cf-python3.14-pwntools-4.15.1 \
  /nix/store/wf8ysyys8bjc3s0shmvhns6wq9l8dkbp-python3.14-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/xzlxma2cyirjkig3kn1h59cplb0wk634-python3.13-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/mgm1vq1py4zvrhkxyrbjcv9nkd7ns9fn-python3.13-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/43j6755d1dg325vhpvnvbky0m2cdn3bp-python3.13-pwntools-4.15.1 \
  /nix/store/0yxam3z786yr7rxxdp6d3xflxv3q637i-python3.14-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/sfz4vb6p57gl0fdgrv5q01nljqg2jf0d-python3.14-pwntools-4.15.1 \
  /nix/store/r3x3zsbi0ah22kihgqcz5hpqsa6zn3sv-python3.14-pwntools-4.15.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g6xbn54f6hcf1h1s2pwn56glb60hici6-adenum-0-unstable-2022-04-01 \
  /nix/store/kxmxkhm8n0azg456nr9qb97a2g8xkcz6-python3.14-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/k8rf6xr7qjxrsf4j3giil8bgqn2m4asz-python3.13-pwntools-4.15.1 \
  /nix/store/80r14glql670wcj6b7kaxcla667k9axq-python3.13-angrop-9.2.12.post3-unstable-2026-09-03-dist \
  /nix/store/yj2l3bz3n12v8f8v559qc4ff0nk793aa-python3.14-pwntools-4.15.1 \
  /nix/store/528483gjqa81sq70bmgvwq8jlbgyvazf-python3.14-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/gs77dy74q8v171lcww4bbxyz9lm9h9an-python3.13-pwntools-4.15.1-dist \
  /nix/store/pkkn5n8vb8pf9k800gpp9hgkbr2bfwwy-python3.14-pwntools-4.15.1-dist \
  /nix/store/2gsym8ybjjiza5qfyvfkkcfy8r6l1lcc-python3.14-pwntools-4.15.1-dist \
  /nix/store/fp1sq7fsz85988q2qlzhjh52y1n0kgrx-python3.13-angrop-9.2.12.post3-unstable-2026-09-03 \
  /nix/store/6xk0dz45fxrzw2w2yvrwdz9yrihbgkws-python3.14-pwntools-4.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- pwntools
- python313Packages.pwntools
- python314Packages.angrop
- python314Packages.pwntools
- python313Packages.angrop
- adenum

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- pwntools
- python313Packages.pwntools
- python313Packages.angrop
- python314Packages.pwntools
- python314Packages.angrop
- adenum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- adenum
- pwntools
- python313Packages.angrop
- python313Packages.pwntools
- python314Packages.angrop
- python314Packages.pwntools
