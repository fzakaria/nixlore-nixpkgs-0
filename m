From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.iplotx: 1.7.1 -> 1.9.0
Date: Sun, 25 Oct 2026 04:31:42 +0000
Message-ID: <539815.c6393464780@nixpkgs.nixlore.dev>
In-Reply-To: <539815@nixpkgs.nixlore.dev>
References: <539815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539815#issuecomment-6393464780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025043142.fivtuLQjG6-AqJBxiHUA2gtGNpRkK5K-HF8PvFdbAWM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539815 --eval local`
Commit: [`1b0c6243ada31fedfdd899b14b76d5e0549ed5de`](https://github.com/NixOS/nixpkgs/commit/1b0c6243ada31fedfdd899b14b76d5e0549ed5de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b0c6243ada31fedfdd899b14b76d5e0549ed5de..pull/539815/head))
Merge: [`04b414fd3e64af7592c5ecf4b84d7c5b328df263`](https://github.com/NixOS/nixpkgs/commit/04b414fd3e64af7592c5ecf4b84d7c5b328df263)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40157209291/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7x8h36bzvn0izghgvi1jd784jll8inm-python3.14-iplotx-1.8.0-dist \
  /nix/store/fcv0bd0jchl5rnfk4m5zrhc4pqvz3zya-python3.14-iplotx-1.8.0 \
  /nix/store/vlbyd5dchrqi6wlr56izsjskpn4kmq0f-python3.13-iplotx-1.8.0 \
  /nix/store/h6xxbdqlvxlxzvxbqab3arqqx6wzqmxd-python3.13-iplotx-1.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dci2q9rs1z2l0vkcan591b64whwagzzx-python3.13-iplotx-1.8.0 \
  /nix/store/jwmydf6grc4zbmi46ihj2rhh5vs9g0pb-python3.14-iplotx-1.8.0 \
  /nix/store/6hz4j6zrgmv6f5s93kvpql144kn5xvd8-python3.13-iplotx-1.8.0-dist \
  /nix/store/gy0z1xy6ah2ishcbca17j7sg1idvkh58-python3.14-iplotx-1.8.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/721jqnaq3amciqn3bkp67qj15jzqcnr1-python3.13-iplotx-1.8.0-dist \
  /nix/store/799xa85xfanq2d5w03n7plr211cwcvj3-python3.13-iplotx-1.8.0 \
  /nix/store/jiqc13vf1knh2an27kgyxz2lwa2br76j-python3.14-iplotx-1.8.0 \
  /nix/store/zrp036i6y4nzix0q0b9qjlqknp55mgg2-python3.14-iplotx-1.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.iplotx
- python313Packages.iplotx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.iplotx
- python314Packages.iplotx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.iplotx
- python314Packages.iplotx
