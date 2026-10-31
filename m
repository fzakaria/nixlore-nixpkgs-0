From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hpccm: 26.1.0 -> 26.5.0
Date: Sat, 31 Oct 2026 02:44:24 +0000
Message-ID: <525788.c6537956957@nixpkgs.nixlore.dev>
In-Reply-To: <525788@nixpkgs.nixlore.dev>
References: <525788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525788#issuecomment-6537956957
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 525788 --eval local`
Commit: [`0bcdf608078114f9de64df54231be9c49f661a17`](https://github.com/NixOS/nixpkgs/commit/0bcdf608078114f9de64df54231be9c49f661a17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bcdf608078114f9de64df54231be9c49f661a17..pull/525788/head))
Merge: [`ae5f8004e37b59242daa2744e3a1a10de458703c`](https://github.com/NixOS/nixpkgs/commit/ae5f8004e37b59242daa2744e3a1a10de458703c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41158755718/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4a6lfjj8bpapvhgnsfrv7gdd5ngdar4k-python3.14-hpccm-26.5.0-dist \
  /nix/store/gi0vs4lz79w5ciqcz6a3l880k037ny2m-python3.13-hpccm-26.5.0-dist \
  /nix/store/syxap9d35hsz9d146z8h4cbv33w4b5zp-python3.14-hpccm-26.5.0 \
  /nix/store/mj8nzj502hlsp9b13vi7xakldb5yw84y-python3.14-hpccm-26.5.0-dist \
  /nix/store/c7r4nlwsk0rqdm20s5p5nq2ndw3nm3x3-python3.14-hpccm-26.5.0 \
  /nix/store/g2yd1wb8pjk14h1b7y4n0rm344y6j6q9-python3.13-hpccm-26.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- hpccm
- python314Packages.hpccm
- python313Packages.hpccm

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
