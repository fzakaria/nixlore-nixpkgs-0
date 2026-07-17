From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teehee: modernize slightly
Date: Fri, 17 Jul 2026 02:16:53 +0000
Message-ID: <542780.c4998339540@nixpkgs.nixlore.dev>
In-Reply-To: <542780@nixpkgs.nixlore.dev>
References: <542780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542780#issuecomment-4998339540
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542780`
Commit: [`cf40341cfab320a5ecee477acf7dedf405005bcd`](https://github.com/NixOS/nixpkgs/commit/cf40341cfab320a5ecee477acf7dedf405005bcd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf40341cfab320a5ecee477acf7dedf405005bcd..pull/542780/head))
Merge: [`73c8cd53432fc98c25dec4814475c36a284c3e78`](https://github.com/NixOS/nixpkgs/commit/73c8cd53432fc98c25dec4814475c36a284c3e78)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/29549328374/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/6lx0ljcagwmmmmljbjfy0bcdm8d2a1ch-teehee-0.2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7zkq8ay0rhvq3dz1y7990skp49lqqm4p-teehee-0.2.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/s240zsbglnhk0y8wmdb7zplibsp5r7ml-teehee-0.2.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- teehee

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- teehee

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- teehee
