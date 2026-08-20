From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kool: modernize
Date: Thu, 20 Aug 2026 04:53:36 +0000
Message-ID: <554576.c5351527861@nixpkgs.nixlore.dev>
In-Reply-To: <554576@nixpkgs.nixlore.dev>
References: <554576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554576#issuecomment-5351527861
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554576`
Commit: [`d39cc31312006ac9d39472c98f82b86aaadce06d`](https://github.com/NixOS/nixpkgs/commit/d39cc31312006ac9d39472c98f82b86aaadce06d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d39cc31312006ac9d39472c98f82b86aaadce06d..pull/554576/head))
Merge: [`5d95ed51d8ebc780554c28c94c59f39dd748598c`](https://github.com/NixOS/nixpkgs/commit/5d95ed51d8ebc780554c28c94c59f39dd748598c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332460685/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nqf6l55x5dsqzl7bq0ycihvvckhbb9si-kool-3.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/yw2f91rpdgwbqkzjr8kvsbqr8fp9ssqd-kool-3.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/cvb5z4fb60isxqz3x00spwjr3cf8zaxl-kool-3.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kool

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kool
