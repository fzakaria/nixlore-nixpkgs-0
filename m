From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6Packages.drumstick: 2.11.0 -> 2.11.1
Date: Sun, 23 Aug 2026 20:45:50 +0000
Message-ID: <555718.c5388371438@nixpkgs.nixlore.dev>
In-Reply-To: <555718@nixpkgs.nixlore.dev>
References: <555718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555718#issuecomment-5388371438
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 555718`
Commit: [`e9c79cc7bdf5116cd0bc2fcf80a2fde1ffc0324b`](https://github.com/NixOS/nixpkgs/commit/e9c79cc7bdf5116cd0bc2fcf80a2fde1ffc0324b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9c79cc7bdf5116cd0bc2fcf80a2fde1ffc0324b..pull/555718/head))
Merge: [`d844dfd6b0659b01357baf62c1c27e4429ded17a`](https://github.com/NixOS/nixpkgs/commit/d844dfd6b0659b01357baf62c1c27e4429ded17a)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32665006813/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/6hk6nm9sw9v5fyygr6yij27pqalkrr96-kmidimon-1.4.1 \
  /nix/store/8awg0y4v34k5afia03ycakpzr3hb52v1-vmpk-0.9.2 \
  /nix/store/w2qmskxhr4grcc7cvrn7g883xbnjysw8-drumstick-2.11.1-dev \
  /nix/store/qiq0z7wnzlw3hrxy9m4w5dy9ag85nlgr-drumstick-2.11.1 \
  /nix/store/z7vnqbd85l3nal4mqh3ny5khdldlzy1a-drumstick-2.11.1-man \
  /nix/store/7iyacs12l74i03ygd49qlw4phg9jy64h-kmetronome-1.4.1 \
  /nix/store/da0kbk664y4920yl046p6chapxrn10c0-drumstick-2.11.1 \
  /nix/store/8cmhmlb3diw1fwn9kqmjwmbpy7crah2s-drumstick-2.11.1-dev \
  /nix/store/zqr1239kwmp40ib6rv03x3pcfkzi5y48-drumstick-2.11.1-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/cpag3hrwa5g3yf0k8yx5mlyk5p1iz51q-drumstick-2.11.1-dev \
  /nix/store/kamlb3g3f58vcwg40pdwjfr46g9zjm31-drumstick-2.11.1 \
  /nix/store/yc5ys0hk7iyw9x3bvzqg1vgfg5213h8l-kmidimon-1.4.1 \
  /nix/store/jhdzc8ss3wca8knlxvlwrvvqyia49nzm-drumstick-2.11.1-dev \
  /nix/store/4rwx1lq6dab7qk7ln8w2axb5ql229rg0-drumstick-2.11.1-man \
  /nix/store/qga4zc3s2p5khjcvk2f000mvvzdlddd3-drumstick-2.11.1 \
  /nix/store/2r5bykjfik5lfdlx4b671b92r546ly34-vmpk-0.9.2 \
  /nix/store/549afk7vc4xg9ivxymhjfrgqdpykl0vs-kmetronome-1.4.1 \
  /nix/store/6im2y6fcnc4dqzml3s4jfqzql6mg1i2z-drumstick-2.11.1-man
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- kdePackages.drumstick (qt6Packages.drumstick)
- kmetronome
- kmidimon
- libsForQt5.drumstick
- vmpk

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- kdePackages.drumstick (qt6Packages.drumstick)
- kmetronome
- kmidimon
- libsForQt5.drumstick
- vmpk
