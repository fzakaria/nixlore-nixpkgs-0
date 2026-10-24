From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anyzls: init
Date: Sat, 24 Oct 2026 15:20:06 +0000
Message-ID: <578341.c6385933810@nixpkgs.nixlore.dev>
In-Reply-To: <578341@nixpkgs.nixlore.dev>
References: <578341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578341#issuecomment-6385933810
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 578341 --tests`
Commit: [`e7faeeacc0e168f5110dd481810e18a3d0222f4c`](https://github.com/NixOS/nixpkgs/commit/e7faeeacc0e168f5110dd481810e18a3d0222f4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7faeeacc0e168f5110dd481810e18a3d0222f4c..pull/578341/head))
Merge: [`2f2d81da2c16a7db1ddc986601278ecef27c52ba`](https://github.com/NixOS/nixpkgs/commit/2f2d81da2c16a7db1ddc986601278ecef27c52ba)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40104699843/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r5pvd9ilgzxmd2xkwd2qswxcb88rfgrg-anyzig-2026_10_23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fbji2b0i7rkd6rd81qlhlc9j3qn0sprd-anyzig-2026_10_23
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anyzig

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- anyzig
