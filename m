From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: 0.2.5 -> 0.2.9
Date: Thu, 26 Feb 2026 00:49:15 +0000
Message-ID: <494155.c3963176640@nixpkgs.nixlore.dev>
In-Reply-To: <494155@nixpkgs.nixlore.dev>
References: <494155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494155#issuecomment-3963176640
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#494155](https://github.com/NixOS/nixpkgs/pull/494155)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494155`
Commit: [`bd8da7866bf1db899c2e9196d2e7eb3f24955f69`](https://github.com/NixOS/nixpkgs/commit/bd8da7866bf1db899c2e9196d2e7eb3f24955f69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd8da7866bf1db899c2e9196d2e7eb3f24955f69..pull/494155/head))
Merge: [`bbe8eb7eefc9d2aa3445ea040b03ad8b75cc546c`](https://github.com/NixOS/nixpkgs/commit/bbe8eb7eefc9d2aa3445ea040b03ad8b75cc546c)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/22421855745

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494155-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/c9dw68c18fb9xq97cggplajyqbjzjdhg-fresh-0.2.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494155-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/2v1z5fkci4nsm71rcgd26h032i93gwwj-fresh-0.2.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494155-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/vrx7i00z62gk64j0yybwz54rcszz2d87-fresh-0.2.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494155-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/b9zq0bsw868rjk2423nxaqg9ix03id9b-fresh-0.2.9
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fresh-editor

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fresh-editor
