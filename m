From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uarray: 0.9.3 -> 0.9.4
Date: Thu, 11 Jun 2026 08:41:41 +0000
Message-ID: <530556.c4678756679@nixpkgs.nixlore.dev>
In-Reply-To: <530556@nixpkgs.nixlore.dev>
References: <530556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530556#issuecomment-4678756679
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530556`
Commit: [`eb4f1c629f97b1ac91b2c6d00289ee0fb1e8797a`](https://github.com/NixOS/nixpkgs/commit/eb4f1c629f97b1ac91b2c6d00289ee0fb1e8797a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb4f1c629f97b1ac91b2c6d00289ee0fb1e8797a..pull/530556/head))
Merge: [`b12d1534e09298e22535da1a0a495ec83c2b6ef5`](https://github.com/NixOS/nixpkgs/commit/b12d1534e09298e22535da1a0a495ec83c2b6ef5)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27334345692/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pviyffyf5nv78qy9pga63cm023cj1hin-python3.14-uarray-0.9.4 \
  /nix/store/yygzwwrcrrjsmc0v7dbmzpsg1wf9b3p5-python3.14-uarray-0.9.4-dist \
  /nix/store/69vw6khpbmzz4x4fl60qskzajzkainbv-python3.13-uarray-0.9.4-dist \
  /nix/store/5jc7m19bbymrnd6bd7l32bh7lbkbzl3y-python3.13-uarray-0.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3s7hvv4mwnv4l7x3p964174xzqkyjlk2-python3.14-uarray-0.9.4-dist \
  /nix/store/8nd6pjwi43kginwdw5cpawxfq7skw6rx-python3.13-uarray-0.9.4-dist \
  /nix/store/ga9i0bqj5v2krh172nwi04kq14xdllmv-python3.13-uarray-0.9.4 \
  /nix/store/078hwhpkfvpcdbhjp8kyadh3mlsd1w49-python3.14-uarray-0.9.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0vfpf422045v3fna4h0phyqrwjgfsg2n-python3.14-uarray-0.9.4 \
  /nix/store/k9x44a2nrbx3yv4z6h6gl1kynrcg8mjv-python3.13-uarray-0.9.4-dist \
  /nix/store/59ph6f8cyy4s8b0pmkns6zjbcarsvq8r-python3.13-uarray-0.9.4 \
  /nix/store/gx9nvfgici7lq6jjd2gvmb85c10b1kgx-python3.14-uarray-0.9.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7lqs18i7825k82cfdh7ix6yxnzk1yya8-python3.14-uarray-0.9.4 \
  /nix/store/qq60mjfn28ajlkdqwwsflh11w0gjlmzl-python3.13-uarray-0.9.4 \
  /nix/store/c9mp38ad84iyj4xc2yzih18w52i822rl-python3.13-uarray-0.9.4-dist \
  /nix/store/07fz0qs9rlsbzgcvbj23g9sc4m095lpd-python3.14-uarray-0.9.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.uarray
- python314Packages.uarray

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.uarray
- python314Packages.uarray

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.uarray
- python314Packages.uarray

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.uarray
- python314Packages.uarray
