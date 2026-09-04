From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junkie: build with guile 3
Date: Fri, 04 Sep 2026 07:52:03 +0000
Message-ID: <557866.c5537444391@nixpkgs.nixlore.dev>
In-Reply-To: <557866@nixpkgs.nixlore.dev>
References: <557866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557866#issuecomment-5537444391
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557866`
Commit: [`7fcde896aaf832465516a6bbeaf4195db2ceb27f`](https://github.com/NixOS/nixpkgs/commit/7fcde896aaf832465516a6bbeaf4195db2ceb27f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fcde896aaf832465516a6bbeaf4195db2ceb27f..pull/557866/head))
Merge: [`c4343bb62447c6483e44226baf31d2c698279666`](https://github.com/NixOS/nixpkgs/commit/c4343bb62447c6483e44226baf31d2c698279666)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33850231356/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/zwa41c1rni7kdzn20vg8s5cvcnrx2cra-junkie-2.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/pqwajx7fx5f33g1d6ww33da22x1rinzd-junkie-2.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/amhpbh70whczhv6s65abffzk58p4ki58-junkie-2.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- junkie

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- junkie

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- junkie
