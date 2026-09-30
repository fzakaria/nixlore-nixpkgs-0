From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unxip: init at 3.3
Date: Wed, 30 Sep 2026 22:01:42 +0000
Message-ID: <509238.c5920489215@nixpkgs.nixlore.dev>
In-Reply-To: <509238@nixpkgs.nixlore.dev>
References: <509238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509238#issuecomment-5920489215
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 509238`
Commit: [`38dec44748436e84ff54f745a3ad5a84adfcad5a`](https://github.com/NixOS/nixpkgs/commit/38dec44748436e84ff54f745a3ad5a84adfcad5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38dec44748436e84ff54f745a3ad5a84adfcad5a..pull/509238/head))
Merge: [`88a6a2ddbd1579e7c6059fb4b6d1c3e2d3cd9f10`](https://github.com/NixOS/nixpkgs/commit/88a6a2ddbd1579e7c6059fb4b6d1c3e2d3cd9f10)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/36782022825/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/zfpmwlgpvgi81rxyfxc0max1hl5j4g8g-unxip-3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/aprhjpahvxcjq99p41qfyc2i7z848iyr-unxip-3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/p0vvk18m10p56d4mvlay737xf3n5znlw-unxip-3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unxip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unxip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unxip
