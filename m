From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: 0.4.10 -> 0.5.2; update meta
Date: Thu, 01 Oct 2026 05:53:28 +0000
Message-ID: <568892.c5925604810@nixpkgs.nixlore.dev>
In-Reply-To: <568892@nixpkgs.nixlore.dev>
References: <568892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568892#issuecomment-5925604810
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568892`
Commit: [`464cd27f9ba7a6e6ec5ea3001bf255eb89b02334`](https://github.com/NixOS/nixpkgs/commit/464cd27f9ba7a6e6ec5ea3001bf255eb89b02334) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/464cd27f9ba7a6e6ec5ea3001bf255eb89b02334..pull/568892/head))
Merge: [`9482776df30f258c274d76f7f2a047cd039f6282`](https://github.com/NixOS/nixpkgs/commit/9482776df30f258c274d76f7f2a047cd039f6282)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/36820242863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/qqiq8wmks4qzvmm0x031swvhzcgik78g-fresh-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/l5397bi8902xz2fizy6h4grcqsq1v88d-fresh-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/bxjsimmj12b6i6h0676qhnaflprxfbzn-fresh-0.5.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- fresh-editor
