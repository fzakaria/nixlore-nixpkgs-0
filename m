From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-rescript: 6.0.0-unstable-2026-09-25 -> 6.0.0-unstable-2026-11-04
Date: Sat, 14 Nov 2026 08:21:24 +0000
Message-ID: <587891.c6874461158@nixpkgs.nixlore.dev>
In-Reply-To: <587891@nixpkgs.nixlore.dev>
References: <587891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587891#issuecomment-6874461158
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587891`
Commit: [`ad58a19f979ebff5ce2aab9de8891f2f29cbab7c`](https://github.com/NixOS/nixpkgs/commit/ad58a19f979ebff5ce2aab9de8891f2f29cbab7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad58a19f979ebff5ce2aab9de8891f2f29cbab7c..pull/587891/head))
Merge: [`f4fec1e038adac40d863ad9a9330ce3432d73197`](https://github.com/NixOS/nixpkgs/commit/f4fec1e038adac40d863ad9a9330ce3432d73197)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43574145392/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/69z6m5x475qi6fb423ivcqh960vllcpr-python3.13-tree-sitter-rescript-6.0.0+unstable20261104-dist \
  /nix/store/wzlkmd5xm8c9qkcvl5am5m1mxygsgm61-diffsitter-0.8.4 \
  /nix/store/bkivc85x96s0g1giwd6n4l3n7prs11lk-python3.13-tree-sitter-rescript-6.0.0+unstable20261104 \
  /nix/store/l2b39vzf53pidlwijxmywbmkxwrc8dkd-evil-helix-20250915 \
  /nix/store/01l29qc7wlgfyznpm9z23fsib45jw94c-python3.14-tree-sitter-rescript-6.0.0+unstable20261104-dist \
  /nix/store/96yz7r9nxcx159fq7yszyh3x2mwdm6sl-steelix-0-unstable-2026-10-22 \
  /nix/store/x3bis03qjqkkkry92a9dl8c829n9h86d-tree-sitter-rescript-6.0.0-unstable-2026-11-04 \
  /nix/store/9m8fvra75rjc1bsjpc5dailicvw9r61c-python3.14-tree-sitter-rescript-6.0.0+unstable20261104 \
  /nix/store/xfqwkmd2vvyjndvn7w5pyhpasq762g2q-helix-25.07.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg4mzjzf4amf3iqspi0b2zjk644xwq43-python3.13-tree-sitter-rescript-6.0.0+unstable20261104-dist \
  /nix/store/x6k8f1sv82bqgf349yylv55wgj1avv7h-helix-25.07.1 \
  /nix/store/kva6y7kx78vld3qh6q180f3fc13b336b-python3.13-tree-sitter-rescript-6.0.0+unstable20261104 \
  /nix/store/zikbarzv8yl7idqidli8kjhij5ampj9q-python3.14-tree-sitter-rescript-6.0.0+unstable20261104-dist \
  /nix/store/d4frllqg148l4bi8103nrl18b4lvnkbs-evil-helix-20250915 \
  /nix/store/gja4r5b8rzk7ahvp1x20m9qmc8qbivzr-steelix-0-unstable-2026-10-22 \
  /nix/store/kjq3902jfmif0akmm2n0z7ddflpxip6y-diffsitter-0.8.4 \
  /nix/store/5k3xcnwv0dga50qns89lrdk83migsmpv-tree-sitter-rescript-6.0.0-unstable-2026-11-04 \
  /nix/store/3xs3fk45cqkiwrghmz8xn49x1dg9bssb-python3.14-tree-sitter-rescript-6.0.0+unstable20261104
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdspg53np78k60paw1dg63qkpgmsn5ws-tree-sitter-rescript-6.0.0-unstable-2026-11-04 \
  /nix/store/y1iy2jz6j41ip277ac9xl93rbzgimr9g-helix-25.07.1 \
  /nix/store/mzaa6b1bafp1i1n3llnsbc0hlip7kpv4-steelix-0-unstable-2026-10-22 \
  /nix/store/qnxk090zaf0yq9ppmplnd5607rzmjw5z-evil-helix-20250915 \
  /nix/store/27i30l415d2n65szszjfbr1387r8h91w-python3.13-tree-sitter-rescript-6.0.0+unstable20261104-dist \
  /nix/store/slrm29j86vi30blb5wjsssixsiv0mf5g-diffsitter-0.8.4 \
  /nix/store/9ay89r08shd86fxl4lfgd4xj8dzzxywg-python3.14-tree-sitter-rescript-6.0.0+unstable20261104 \
  /nix/store/5zx5w7ry8bj2988fnrndmp5ks2m04ch5-python3.14-tree-sitter-rescript-6.0.0+unstable20261104-dist \
  /nix/store/5xy7z9fib5wi4rx3zxjrma2wax4bwhqf-python3.13-tree-sitter-rescript-6.0.0+unstable20261104
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-rescript
- python313Packages.tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-rescript

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-rescript
- python313Packages.tree-sitter-grammars.tree-sitter-rescript

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-rescript
- steelix
- tree-sitter-grammars.tree-sitter-rescript
