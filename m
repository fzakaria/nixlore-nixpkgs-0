From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.getjump: 2.10.2 -> 3.0.2
Date: Sun, 25 Oct 2026 02:41:59 +0000
Message-ID: <576799.c6392574895@nixpkgs.nixlore.dev>
In-Reply-To: <576799@nixpkgs.nixlore.dev>
References: <576799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576799#issuecomment-6392574895
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576799`
Commit: [`dc2fba14eb356cfcf5782391f121cf41d8f71c57`](https://github.com/NixOS/nixpkgs/commit/dc2fba14eb356cfcf5782391f121cf41d8f71c57) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc2fba14eb356cfcf5782391f121cf41d8f71c57..pull/576799/head))
Merge: [`54b48339e2fb423d7e87edd3ae344390ec0e6729`](https://github.com/NixOS/nixpkgs/commit/54b48339e2fb423d7e87edd3ae344390ec0e6729)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155207710/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxm3jf1z3b1jlp8vk30d6fbjf00p66zx-python3.14-getjump-3.0.2-dist \
  /nix/store/8izi3h3dms9mnvnkvaxra86c248w6lg9-python3.13-getjump-3.0.2-dist \
  /nix/store/qghh9z73fq6lj2mvjdp563xh9g011wb4-python3.14-getjump-3.0.2 \
  /nix/store/x16hsqqhh0c98g2dnhvs9nmr33x9cc0s-python3.13-getjump-3.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ac6b48srf5d67zm523whwcc7mmpxsqi-python3.13-getjump-3.0.2 \
  /nix/store/mqac3vgllwmmif1xpdp3v7iz8qq1ks6q-python3.14-getjump-3.0.2-dist \
  /nix/store/f77mka6x3r309nbrk2v0ppyvawphzpgl-python3.14-getjump-3.0.2 \
  /nix/store/r1sa6yzmcdbwai5h5pr933b57kzad2cv-python3.13-getjump-3.0.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywpjwi9is5d4y2jrx5kgnib8d4hasxdr-python3.14-getjump-3.0.2-dist \
  /nix/store/kmza947fk10dsss3kicd234kpks94nsf-python3.13-getjump-3.0.2 \
  /nix/store/y2bnlx1rvfk3gqfx022bzlyk54qlgqq6-python3.14-getjump-3.0.2 \
  /nix/store/9swf71sqxzgy7n995h5f9j6fxyc5mmws-python3.13-getjump-3.0.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.getjump
- python313Packages.getjump

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.getjump
- python314Packages.getjump

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.getjump
- python314Packages.getjump
