From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.citeproc-py: 0.12.1 -> 0.12.3
Date: Sat, 14 Nov 2026 08:49:40 +0000
Message-ID: <587759.c6874779749@nixpkgs.nixlore.dev>
In-Reply-To: <587759@nixpkgs.nixlore.dev>
References: <587759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587759#issuecomment-6874779749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587759`
Commit: [`6b7381503ae8f67f61e3291dab914110c4e4e263`](https://github.com/NixOS/nixpkgs/commit/6b7381503ae8f67f61e3291dab914110c4e4e263) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b7381503ae8f67f61e3291dab914110c4e4e263..pull/587759/head))
Merge: [`9e046286494626ecbffb3569d9459980adbf450a`](https://github.com/NixOS/nixpkgs/commit/9e046286494626ecbffb3569d9459980adbf450a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43577277060/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iq6vyjwwpqgp6vnam5chhcid8k6lk7hy-python3.14-citeproc-py-0.12.3-dist \
  /nix/store/w82bvrhrzaqmq00a2ai2rw0qj0fdcisg-python3.13-citeproc-py-0.12.3 \
  /nix/store/aqky018jpcs9cm1yayl55yh4i1farwkh-python3.13-citeproc-py-0.12.3-dist \
  /nix/store/r63rxmi7sqgjsd8hxlb4nyjd351lc5sq-python3.14-citeproc-py-0.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmzdlf2kv4i08p7nl26rxvyv3gxdkk1a-python3.13-citeproc-py-0.12.3-dist \
  /nix/store/mkjxfh2bh4b3qhmsik1azqmirz8qy0yz-python3.14-citeproc-py-0.12.3-dist \
  /nix/store/vn7r5q3dzbwpa0a0njn9f3bmkw6lqs5f-python3.13-citeproc-py-0.12.3 \
  /nix/store/sq5k4qcx8fngfzlg59aim57rmg3d8f4d-python3.14-citeproc-py-0.12.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xabs81pb90zm5kmmgdb3f9wvrb845gd7-python3.13-citeproc-py-0.12.3-dist \
  /nix/store/p5k1djvc022xsap2mhjm4jqc8za3yhfk-python3.14-citeproc-py-0.12.3-dist \
  /nix/store/jkq0mls9h2czwi8br6r13hjknybrxrxp-python3.13-citeproc-py-0.12.3 \
  /nix/store/vn92485xx5fd6sz0qp1g0rs2c28gyc6d-python3.14-citeproc-py-0.12.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.duecredit
- python313Packages.duecredit

  :white_check_mark: 2 packages built:

- python314Packages.citeproc-py
- python313Packages.citeproc-py

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.duecredit
- python313Packages.duecredit

  :white_check_mark: 2 packages built:

- python314Packages.citeproc-py
- python313Packages.citeproc-py

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.duecredit
- python314Packages.duecredit

  :white_check_mark: 2 packages built:

- python313Packages.citeproc-py
- python314Packages.citeproc-py
