From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-t32: 9.0.3 -> 10.0.0
Date: Sat, 14 Nov 2026 23:33:06 +0000
Message-ID: <588303.c6885949607@nixpkgs.nixlore.dev>
In-Reply-To: <588303@nixpkgs.nixlore.dev>
References: <588303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588303#issuecomment-6885949607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588303`
Commit: [`a2785a7609862fbf818bd66a04588e7d3cf9b4a5`](https://github.com/NixOS/nixpkgs/commit/a2785a7609862fbf818bd66a04588e7d3cf9b4a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2785a7609862fbf818bd66a04588e7d3cf9b4a5..pull/588303/head))
Merge: [`e1732ca370378412248ae5033eba32030306d181`](https://github.com/NixOS/nixpkgs/commit/e1732ca370378412248ae5033eba32030306d181)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43651179356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w2p20jm6byd6ii9q4nd433ixz63mj714-python3.13-tree-sitter-t32-10.0.0 \
  /nix/store/p7z32zzs18vw6jyp9v0mkmbhnvl0h2nm-diffsitter-0.8.4 \
  /nix/store/v8crrfp7clpnmhyqb864as62xfnbnwk7-python3.14-tree-sitter-t32-10.0.0-dist \
  /nix/store/wcjpm0xycp3jlbi4cj1svkpx82h87427-python3.14-tree-sitter-t32-10.0.0 \
  /nix/store/2qsp2w4if9drybqw3c2g338kj6mlmmqp-evil-helix-20250915 \
  /nix/store/jq8hq0adjafcgksp74xacjk141mqr39i-steelix-0-unstable-2026-10-22 \
  /nix/store/n25spsvcdq4g18ipvaxkm5g0ffxhd57p-python3.13-tree-sitter-t32-10.0.0-dist \
  /nix/store/xcsckpalgykvmw03fq984322cvvhfy2p-helix-25.07.1 \
  /nix/store/8yfrrs8hd51hfzaap89dpy3ij0bjsxdz-tree-sitter-t32-10.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lvx7yvgaw3dp3zy2gkzsk0n8ryxg0wgl-helix-25.07.1 \
  /nix/store/hs4jn6h3l3cy7r4iw9ww3ymdi8b4w81p-evil-helix-20250915 \
  /nix/store/wfvlkh28b5sllz27l6635r0xb4j78z0p-steelix-0-unstable-2026-10-22 \
  /nix/store/3c6g7r3rzczmd3cwlzxdp89830jkzn79-python3.14-tree-sitter-t32-10.0.0 \
  /nix/store/2gxx0vb4sylxy8vif3dlnj7cmak41l6y-diffsitter-0.8.4 \
  /nix/store/ksfwbdzybc7yx5drkm4nac25z9a4widw-python3.13-tree-sitter-t32-10.0.0-dist \
  /nix/store/fpm5qx77zgjr3yf22r3h7nav4gyfpk11-tree-sitter-t32-10.0.0 \
  /nix/store/h0dkcvvxwkja0kln6fz3vnfbkbwmpakg-python3.13-tree-sitter-t32-10.0.0 \
  /nix/store/6gizikz2gm22n2rifhnfhwfxfjzy3xgm-python3.14-tree-sitter-t32-10.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fks0qywkkp45rbs9rggkdzrjfrj4kilg-helix-25.07.1 \
  /nix/store/hmf59zwrzrkykibb3qsjg884ffn1gch5-steelix-0-unstable-2026-10-22 \
  /nix/store/alxzwblj35qpkwqshgzflgjqk1jmz5p9-evil-helix-20250915 \
  /nix/store/nqnmiqcj7dykj4iilbksap5jv9fa04dd-diffsitter-0.8.4 \
  /nix/store/rz9qiwy6bx8x37xmyvz6psglh6ldvxx8-python3.13-tree-sitter-t32-10.0.0 \
  /nix/store/06i1q5zc8n6z33419q2k6sllxmvsjx6f-tree-sitter-t32-10.0.0 \
  /nix/store/3w37yy3w9y682dn43xabr36wppl7p6pm-python3.14-tree-sitter-t32-10.0.0-dist \
  /nix/store/128kcl8qa391ss3q0fkkg34zd9wnfzlz-python3.13-tree-sitter-t32-10.0.0-dist \
  /nix/store/zgjfidlhlhb6zf49f4y2q025rqa5qrp8-python3.14-tree-sitter-t32-10.0.0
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

- helix
- evil-helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-t32
- python313Packages.tree-sitter-grammars.tree-sitter-t32
- python314Packages.tree-sitter-grammars.tree-sitter-t32

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-t32
- python314Packages.tree-sitter-grammars.tree-sitter-t32
- steelix
- tree-sitter-grammars.tree-sitter-t32
