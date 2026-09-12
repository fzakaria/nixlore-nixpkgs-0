From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexter: modernize
Date: Sat, 12 Sep 2026 22:51:33 +0000
Message-ID: <562412.c5649220981@nixpkgs.nixlore.dev>
In-Reply-To: <562412@nixpkgs.nixlore.dev>
References: <562412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562412#issuecomment-5649220981
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 562412`
Commit: [`78e582b99d3f26d98b298210e41c4fcc66f0a2bf`](https://github.com/NixOS/nixpkgs/commit/78e582b99d3f26d98b298210e41c4fcc66f0a2bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78e582b99d3f26d98b298210e41c4fcc66f0a2bf..pull/562412/head))
Merge: [`1958efde256bd4cddb8d4da9d835410b8f3212e1`](https://github.com/NixOS/nixpkgs/commit/1958efde256bd4cddb8d4da9d835410b8f3212e1)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/34723496081/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xa24j0dbdflzaakiqd831a443hr0j45i-dexter-0.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/pzi4giqs070qsyb8hjwvix6z0c5hqjq1-dexter-0.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p0x8w9fq1c8v5b7ix31h11gp8981myra-dexter-0.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dexter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dexter

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dexter
