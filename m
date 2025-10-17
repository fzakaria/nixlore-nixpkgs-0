From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devbox: modernize
Date: Fri, 17 Oct 2025 04:55:55 +0000
Message-ID: <452712.c3413885025@nixpkgs.nixlore.dev>
In-Reply-To: <452712@nixpkgs.nixlore.dev>
References: <452712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452712#issuecomment-3413885025
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452712`
Commit: [`b45f1ad676635ff4bf9f72997ed42a056418e4af`](https://github.com/NixOS/nixpkgs/commit/b45f1ad676635ff4bf9f72997ed42a056418e4af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b45f1ad676635ff4bf9f72997ed42a056418e4af..pull/452712/head))
Merge: [`23b472a8493ee0f832b6e1243a54bd768893990d`](https://github.com/NixOS/nixpkgs/commit/23b472a8493ee0f832b6e1243a54bd768893990d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18582744136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452712-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rnwg98ixi2fp8k0ag8lmvssvb6vashl4-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452712-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/b4bc9dng7sqpaa8paylmrvfl1jgjhvaw-pkgs-lib-formats-tests
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452712-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ii8h111qha123nsd2cq47jjl6qkripxy-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452712-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8z1cbcpklpsz0yxwzzz89nk78h2nz8iy-pkgs-lib-formats-tests
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tests.pkgs-lib
