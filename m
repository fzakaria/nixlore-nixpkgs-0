From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] little_boxes: modernize
Date: Thu, 20 Aug 2026 04:45:43 +0000
Message-ID: <554571.c5351477205@nixpkgs.nixlore.dev>
In-Reply-To: <554571@nixpkgs.nixlore.dev>
References: <554571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554571#issuecomment-5351477205
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 554571`
Commit: [`9ffb8ab656805b7e0696aad9ddf8f0cd31502a84`](https://github.com/NixOS/nixpkgs/commit/9ffb8ab656805b7e0696aad9ddf8f0cd31502a84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ffb8ab656805b7e0696aad9ddf8f0cd31502a84..pull/554571/head))
Merge: [`fb1fde1e6d4d65ee74a0b5238389ab47c406c77b`](https://github.com/NixOS/nixpkgs/commit/fb1fde1e6d4d65ee74a0b5238389ab47c406c77b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/32332467284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vdyn9wany7v80apas51vifbivg9in2fx-little_boxes-1.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/46qjmmq9i6pzp54gzpg2c5k1iw9da4fn-little_boxes-1.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wry68fqgnh0y22ps4lk2q3rmkn4kmrnb-little_boxes-1.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- little_boxes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- little_boxes

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- little_boxes
