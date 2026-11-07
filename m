From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-check-deps: 0-unstable-2025-04-09 -> 0-unstable-2026-08-17
Date: Sat, 07 Nov 2026 02:58:44 +0000
Message-ID: <584036.c6701345385@nixpkgs.nixlore.dev>
In-Reply-To: <584036@nixpkgs.nixlore.dev>
References: <584036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584036#issuecomment-6701345385
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 584036`
Commit: [`e9e5479678edeba7a031e1d1c73e47ead6efdcae`](https://github.com/NixOS/nixpkgs/commit/e9e5479678edeba7a031e1d1c73e47ead6efdcae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9e5479678edeba7a031e1d1c73e47ead6efdcae..pull/584036/head))
Merge: [`1f8254ca73ef022dd07566c9025880cf2d3ad3d2`](https://github.com/NixOS/nixpkgs/commit/1f8254ca73ef022dd07566c9025880cf2d3ad3d2)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/42331145748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m7qcmqgqggd4j1nmp1g8if8rzyigc1zf-nix-check-deps-0-unstable-2026-08-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lfi44n4fp6r1bxlzgkrhfs330pshrr9d-nix-check-deps-0-unstable-2026-08-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pzci38dwhjsc99asnzqnipm0y00vdx0j-nix-check-deps-0-unstable-2026-08-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nix-check-deps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nix-check-deps

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nix-check-deps
