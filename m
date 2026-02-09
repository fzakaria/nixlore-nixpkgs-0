From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yo: 5.1.0 -> 7.0.0; adopted
Date: Mon, 09 Feb 2026 03:58:06 +0000
Message-ID: <488571.c3869148112@nixpkgs.nixlore.dev>
In-Reply-To: <488571@nixpkgs.nixlore.dev>
References: <488571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488571#issuecomment-3869148112
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#488571](https://github.com/NixOS/nixpkgs/pull/488571)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488571`
Commit: [`699129a8f1c37cb448485f5055da959c60398017`](https://github.com/NixOS/nixpkgs/commit/699129a8f1c37cb448485f5055da959c60398017) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/699129a8f1c37cb448485f5055da959c60398017..pull/488571/head))
Merge: [`e4eb2e01160e61cb1c3e04a987af258a002f082c`](https://github.com/NixOS/nixpkgs/commit/e4eb2e01160e61cb1c3e04a987af258a002f082c)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/21810988519

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/pzpvlh9aa7cy59kwr1y166k1rrnr2daz-yo-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8agx3ad5qylcca2aspqj2g2h8piz2p81-yo-6.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488571-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/s6jrddfl92r462wx02cmpagq392ncynb-yo-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488571-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/21r898s6vkg7dz8n8ca4jch1f3gy7wmf-yo-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yo

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- yo
