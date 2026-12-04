From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 3.0.3 -> 3.1.0
Date: Fri, 04 Dec 2026 07:48:08 +0000
Message-ID: <597351.c7405103943@nixpkgs.nixlore.dev>
In-Reply-To: <597351@nixpkgs.nixlore.dev>
References: <597351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597351#issuecomment-7405103943
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 597351 --tests`
Commit: [`19230553567f7268d3d00594a10954b403f8bd40`](https://github.com/NixOS/nixpkgs/commit/19230553567f7268d3d00594a10954b403f8bd40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19230553567f7268d3d00594a10954b403f8bd40..pull/597351/head))
Merge: [`3d23240f93486a522c9a9085c8605745e8c1290e`](https://github.com/NixOS/nixpkgs/commit/3d23240f93486a522c9a9085c8605745e8c1290e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47290025722/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6b755nylvb1xyqby3ba8g2lnqimr63zd-dua-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5hcp13xm36d3wjfjnr9q7d6nvxdk53a7-dua-3.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqz6nj5skwf1g7rybwanrl31vxhx828k-dua-3.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dua
