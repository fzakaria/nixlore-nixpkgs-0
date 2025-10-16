From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.09.27.post4 -> 2025.10.16
Date: Thu, 16 Oct 2025 23:09:37 +0000
Message-ID: <452707.c3413189674@nixpkgs.nixlore.dev>
In-Reply-To: <452707@nixpkgs.nixlore.dev>
References: <452707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452707#issuecomment-3413189674
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452707`
Commit: [`d2f566e5ccca01bbecd8d474b55eb04bc0ecab6b`](https://github.com/NixOS/nixpkgs/commit/d2f566e5ccca01bbecd8d474b55eb04bc0ecab6b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2f566e5ccca01bbecd8d474b55eb04bc0ecab6b..pull/452707/head))
Merge: [`828de572a271221b7751f23b42c4dd261f6d696e`](https://github.com/NixOS/nixpkgs/commit/828de572a271221b7751f23b42c4dd261f6d696e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18576896371

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452707-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/41cibz3wvgw7r0g4l1hl8b1mnq7qw2js-pkgs-lib-formats-tests \
  /nix/store/xlgj0c3av12si2yz57j0wrdmrq5qjmj8-ytdl-sub-2025.10.16 \
  /nix/store/3j7mb82ggrp4pwy615z08xz6gyzn62f2-ytdl-sub-2025.10.16-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452707-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ppj1bfvj86vcdpfir6cdzk001nbs2npg-pkgs-lib-formats-tests \
  /nix/store/svcjdabj9qyix5pr471jh2xk755wb09v-ytdl-sub-2025.10.16 \
  /nix/store/51jm4z8jr7kp9xwlpwwb7i87alagv7ll-ytdl-sub-2025.10.16-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452707-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1q74nd4n0q2l969wmz6inpgsrqc478yd-pkgs-lib-formats-tests \
  /nix/store/albs0gfv7apbvswb8i4h4s6wkkjljdpn-ytdl-sub-2025.10.16 \
  /nix/store/4s4k6h8s2p5rlfid0x73sc59ls57l05j-ytdl-sub-2025.10.16-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452707-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g656l5bybv3hwvbpc78y974d93qy8w5n-pkgs-lib-formats-tests \
  /nix/store/y1zxdj9fpwpp4cj5hq9s12ny4240zk3p-ytdl-sub-2025.10.16 \
  /nix/store/72mmid1f5wrfb6w5fac7vdj0x8m230dv-ytdl-sub-2025.10.16-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tests.pkgs-lib
- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tests.pkgs-lib
- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- tests.pkgs-lib
- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- tests.pkgs-lib
- ytdl-sub
- ytdl-sub.dist
