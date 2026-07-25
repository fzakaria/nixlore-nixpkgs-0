From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: 1.29.1 -> 1.32.0
Date: Sat, 25 Jul 2026 00:52:12 +0000
Message-ID: <545440.c5075934914@nixpkgs.nixlore.dev>
In-Reply-To: <545440@nixpkgs.nixlore.dev>
References: <545440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545440#issuecomment-5075934914
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 545440`
Commit: [`64cb9bd3610151febf1c2df774f24a5086b23a40`](https://github.com/NixOS/nixpkgs/commit/64cb9bd3610151febf1c2df774f24a5086b23a40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64cb9bd3610151febf1c2df774f24a5086b23a40..pull/545440/head))
Merge: [`e4b9cfe8ecb14d9d20be055dd782b1daa92e034e`](https://github.com/NixOS/nixpkgs/commit/e4b9cfe8ecb14d9d20be055dd782b1daa92e034e)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/30135062877/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/zva43fs2g6vn4bva0m32clgvb48ykxm1-aube-1.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/9g4vqm508s7jhqcmwkc1db27i7vhaz44-aube-1.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/s908llyapp5xvk25zymwfz1fj8d3r32f-aube-1.32.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aube
