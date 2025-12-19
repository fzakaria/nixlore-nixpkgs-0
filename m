From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.frama-c-luncov: init at 0.2.4
Date: Fri, 19 Dec 2025 22:56:48 +0000
Message-ID: <471623.c3676940285@nixpkgs.nixlore.dev>
In-Reply-To: <471623@nixpkgs.nixlore.dev>
References: <471623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471623#issuecomment-3676940285
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471623`
Commit: [`34753541806660435922b5f7fe2273ec59c55b73`](https://github.com/NixOS/nixpkgs/commit/34753541806660435922b5f7fe2273ec59c55b73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34753541806660435922b5f7fe2273ec59c55b73..pull/471623/head))
Merge: [`88ec1373b2a1d17015d10fb4acac905eaa266c7e`](https://github.com/NixOS/nixpkgs/commit/88ec1373b2a1d17015d10fb4acac905eaa266c7e)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20383570633

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471623-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lzyw1pivajsdiqbv15z80dp0x14kz3g2-ocaml5.3.0-frama-c-luncov-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471623-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gsgybsf8mkh0wfcq12w5ry2mxrbsmvvs-ocaml5.3.0-frama-c-luncov-0.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471623-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mn390kyx3py8hqdigijrqqsc2vrqxrg0-ocaml5.3.0-frama-c-luncov-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.frama-c-luncov

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.frama-c-luncov

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.frama-c-luncov

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ocamlPackages.frama-c-luncov
