From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] click: modernize
Date: Mon, 08 Jun 2026 02:42:25 +0000
Message-ID: <528930.c4645017583@nixpkgs.nixlore.dev>
In-Reply-To: <528930@nixpkgs.nixlore.dev>
References: <528930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528930#issuecomment-4645017583
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528930`
Commit: [`f69ebf763ce9dd38b07fc0d89ceffa13423b60d0`](https://github.com/NixOS/nixpkgs/commit/f69ebf763ce9dd38b07fc0d89ceffa13423b60d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f69ebf763ce9dd38b07fc0d89ceffa13423b60d0..pull/528930/head))
Merge: [`c65c267954ef46de2bd969cbab026fced3906745`](https://github.com/NixOS/nixpkgs/commit/c65c267954ef46de2bd969cbab026fced3906745)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27112696526

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528930-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y5yyhfkdmzfpsjr5fhcxmiwf9w91mp58-click-0.6.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528930-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/r0x4r7dgxdp8ww7rjdxi71n1h6pmzkzh-click-0.6.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528930-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/7h8m8lyni6dxms3gic886ki47925kdaz-click-0.6.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528930-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fr85xm0p6g8n8ss4rg9lz0f2bl2s9gb5-click-0.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- click

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- click

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- click

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- click
