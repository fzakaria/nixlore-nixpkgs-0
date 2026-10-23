From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyytlounge: 3.2.0 -> 3.4.0
Date: Fri, 23 Oct 2026 15:50:47 +0000
Message-ID: <547298.c6368911747@nixpkgs.nixlore.dev>
In-Reply-To: <547298@nixpkgs.nixlore.dev>
References: <547298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547298#issuecomment-6368911747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 547298`
Commit: [`9f5ffb03f0194115d81529c9c3b09e24bfbb350a`](https://github.com/NixOS/nixpkgs/commit/9f5ffb03f0194115d81529c9c3b09e24bfbb350a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f5ffb03f0194115d81529c9c3b09e24bfbb350a..pull/547298/head))
Merge: [`a2800b2614d9ad3a3c5b5a91c1b60c07f50d27e3`](https://github.com/NixOS/nixpkgs/commit/a2800b2614d9ad3a3c5b5a91c1b60c07f50d27e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39977735236/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8d4c99c4i1gp0wn76xk3b20rh89agjs-isponsorblocktv-2.11.0-dist \
  /nix/store/dc204h06p10xbqf5jldnxdrq3cmw6yx3-isponsorblocktv-2.11.0 \
  /nix/store/vaw04af7g4qqn5apdssk6qd6mqy3sqci-python3.14-pyytlounge-3.4.0 \
  /nix/store/5sbl2g7nx0irl11adhymzh85mavg7nz4-python3.13-pyytlounge-3.4.0-dist \
  /nix/store/rxy6pyvk9nhl73vf3qflhr2ynqqv018r-python3.13-pyytlounge-3.4.0 \
  /nix/store/fa1qpbz4l8m34ikq7px5m4h84k8cmm71-python3.14-pyytlounge-3.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c6mr3k3ks1p01m5aq0r199gxczhpz8a6-isponsorblocktv-2.11.0-dist \
  /nix/store/18fbpv3jrhk2xmq1aayg5z79rvlj3mii-python3.14-pyytlounge-3.4.0-dist \
  /nix/store/aa5ndd6kmvaw441xif9a5yyydj1k6pwv-python3.13-pyytlounge-3.4.0 \
  /nix/store/4ji9x98pnv3ma3fj50m9bhvql7bcndmw-isponsorblocktv-2.11.0 \
  /nix/store/5f8kwr2lf0i3nzn7j91852kjvf91nhf8-python3.14-pyytlounge-3.4.0 \
  /nix/store/mmwydq97izj0hp5cr5hkmxvd4n0via71-python3.13-pyytlounge-3.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/323rm2cixpafz533dlkr269kybqz9gm6-python3.13-pyytlounge-3.4.0 \
  /nix/store/2yb0jxjca6h0dxcqph6z3rf64y34363b-isponsorblocktv-2.11.0-dist \
  /nix/store/wv7r7zgx1mzhyrb60qh1mi82bhvs2fjp-python3.13-pyytlounge-3.4.0-dist \
  /nix/store/4ckj4v6llnvl002vija4gdzy8babsa2r-python3.14-pyytlounge-3.4.0 \
  /nix/store/708l4jhfs148ab51k2lf0afndbmp2pyg-python3.14-pyytlounge-3.4.0-dist \
  /nix/store/jx7nip08aqpw833fcs1992pw5zdjm67q-isponsorblocktv-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyytlounge
- python313Packages.pyytlounge
- isponsorblocktv

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pyytlounge
- python314Packages.pyytlounge
- isponsorblocktv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- isponsorblocktv
- python313Packages.pyytlounge
- python314Packages.pyytlounge
