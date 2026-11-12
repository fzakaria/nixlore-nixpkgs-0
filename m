From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-pkl: 0.21.0-unstable-2026-10-01 -> 0.22.0-unstable-2026-11-05
Date: Thu, 12 Nov 2026 19:26:28 +0000
Message-ID: <586762.c6833707549@nixpkgs.nixlore.dev>
In-Reply-To: <586762@nixpkgs.nixlore.dev>
References: <586762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586762#issuecomment-6833707549
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586762`
Commit: [`4dea8c736775c7c148bcdb8c0f2619f8a8196ffb`](https://github.com/NixOS/nixpkgs/commit/4dea8c736775c7c148bcdb8c0f2619f8a8196ffb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4dea8c736775c7c148bcdb8c0f2619f8a8196ffb..pull/586762/head))
Merge: [`b35d6f7353a11a9aad7f7395dfc75658a957eb0a`](https://github.com/NixOS/nixpkgs/commit/b35d6f7353a11a9aad7f7395dfc75658a957eb0a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43287232618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a8vvznkrb607039lw4y1mdc5sjlhn2n4-tree-sitter-pkl-0.22.0-unstable-2026-11-05 \
  /nix/store/6brxnv0pdm1h2x516r9hdfsbkhn0rasl-diffsitter-0.8.4 \
  /nix/store/2nay7wrygb4b0d8yarpyn76iiz5g5rlv-evil-helix-20250915 \
  /nix/store/dzi7n61g7fdfvpcn60b1rv2mxwy8jjy9-python3.13-tree-sitter-pkl-0.22.0+unstable20261105-dist \
  /nix/store/gs82068licmcf0i5v23p6xn24y3qz9bm-python3.13-tree-sitter-pkl-0.22.0+unstable20261105 \
  /nix/store/nmlga3svpmab3ymzxn2b2kw9vbzm5hfp-steelix-0-unstable-2026-10-22 \
  /nix/store/0s6n8hh0bv6637b17idcii6l5g95z5w2-python3.14-tree-sitter-pkl-0.22.0+unstable20261105 \
  /nix/store/3kjvp0y9fkqg180m3pf4b7dd99f3c70l-helix-25.07.1 \
  /nix/store/70hcrydndga28jdj0szkmz6qjqi3rqxz-python3.14-tree-sitter-pkl-0.22.0+unstable20261105-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gh3xgr2w46hxrsphydh80knj9v2px81b-python3.14-tree-sitter-pkl-0.22.0+unstable20261105-dist \
  /nix/store/fjzfp9xpg3h6ygzgfmrpjnp1x5mxw86q-steelix-0-unstable-2026-10-22 \
  /nix/store/ynryi236hvcl6nvqnwv0w3m5pp891rh8-python3.13-tree-sitter-pkl-0.22.0+unstable20261105-dist \
  /nix/store/nmxn2z2d8wrxyz2i9cv8ipdd8jikfr2w-evil-helix-20250915 \
  /nix/store/fp8bibbi7191m5zay63nrylbbhz1y0jf-tree-sitter-pkl-0.22.0-unstable-2026-11-05 \
  /nix/store/gjh9r018z0qcq6bii1hl2ilzmcszqii2-python3.13-tree-sitter-pkl-0.22.0+unstable20261105 \
  /nix/store/zwpwh44rgwanxkp4wgy3fyqxmgxzkwi4-helix-25.07.1 \
  /nix/store/yjnspjlvmwhfjbn2kfrai81mgyl7hzly-python3.14-tree-sitter-pkl-0.22.0+unstable20261105 \
  /nix/store/fx6c8fa93y6q4wp3bbjwp5gw7lxsccn4-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2nkkncb7xgfx9zqvr04nz0ys35s2fmn1-helix-25.07.1 \
  /nix/store/qb4s4c8k7vzwpd945prqx2ydnnydlbff-tree-sitter-pkl-0.22.0-unstable-2026-11-05 \
  /nix/store/b1r6y2jrgb8nyljys8y21mmggisc9kv4-steelix-0-unstable-2026-10-22 \
  /nix/store/08smfmdn16bsfs25cxpiiph87znav79c-evil-helix-20250915 \
  /nix/store/x4q0yyzkq628msw6sp6w3qk3kakgk3yk-python3.13-tree-sitter-pkl-0.22.0+unstable20261105 \
  /nix/store/27ijn0xmwwnpj5xsvn8xfrlxvr700zs3-diffsitter-0.8.4 \
  /nix/store/x1c5i59m62fwbgi6fy5mj655226k5pl7-python3.13-tree-sitter-pkl-0.22.0+unstable20261105-dist \
  /nix/store/4bgxa0sysx59nj95bv3y20smyb15yzwv-python3.14-tree-sitter-pkl-0.22.0+unstable20261105 \
  /nix/store/dq2rviw7pwvvl4z35w0dzf4ka9zzq9fs-python3.14-tree-sitter-pkl-0.22.0+unstable20261105-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-pkl

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- python313Packages.tree-sitter-grammars.tree-sitter-pkl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-pkl
- python314Packages.tree-sitter-grammars.tree-sitter-pkl
- steelix
- tree-sitter-grammars.tree-sitter-pkl
