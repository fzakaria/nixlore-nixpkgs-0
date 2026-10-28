From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cirrus-cli: modernize
Date: Wed, 28 Oct 2026 13:47:59 +0000
Message-ID: <565401.c6470731822@nixpkgs.nixlore.dev>
In-Reply-To: <565401@nixpkgs.nixlore.dev>
References: <565401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565401#issuecomment-6470731822
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 565401`
Commit: [`d71eb6be6aaebaf35796ab281cb8dcf397704a4c`](https://github.com/NixOS/nixpkgs/commit/d71eb6be6aaebaf35796ab281cb8dcf397704a4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d71eb6be6aaebaf35796ab281cb8dcf397704a4c..pull/565401/head))
Merge: [`a3716d2e3f54b56da98d867462b0a5a4778bfb2a`](https://github.com/NixOS/nixpkgs/commit/a3716d2e3f54b56da98d867462b0a5a4778bfb2a)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/40698272512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fygrsbbr940fazmlcwk6spgysygjcacl-cirrus-cli-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rf6i8sd3zl4lwxsyzsqxqaygiabiqp10-cirrus-cli-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jcksc8r8w2mi5w1d9692j4hw38l6xr2y-cirrus-cli-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cirrus-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cirrus-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cirrus-cli
