From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localproxy: fix build with cmake 4
Date: Mon, 20 Oct 2025 03:17:24 +0000
Message-ID: <453693.c3420392817@nixpkgs.nixlore.dev>
In-Reply-To: <453693@nixpkgs.nixlore.dev>
References: <453693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453693#issuecomment-3420392817
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453693`
Commit: [`bfa8487e98c4f70ed354f3c914d0544594ece905`](https://github.com/NixOS/nixpkgs/commit/bfa8487e98c4f70ed354f3c914d0544594ece905) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfa8487e98c4f70ed354f3c914d0544594ece905..pull/453693/head))
Merge: [`259330135ecf010a67a484ffba1aeb9de07e545e`](https://github.com/NixOS/nixpkgs/commit/259330135ecf010a67a484ffba1aeb9de07e545e)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18640815476

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453693-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/q5404s3jz69p30rn0z18fg1zfs18g7wg-localproxy-3.1.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453693-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8nqdnpyz5gmr5d11z4h6sd74m9vc2zp8-localproxy-3.1.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453693-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i4zbsghk2fx1bhzrn96i8fh2415c1v23-localproxy-3.1.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453693-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fz01vd69zyvlz5k5yl1aiip2aqd6jzgl-localproxy-3.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- localproxy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- localproxy

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- localproxy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- localproxy
