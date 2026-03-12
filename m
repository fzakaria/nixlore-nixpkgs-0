From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yo: 5.1.0 -> 7.0.0; adopted
Date: Thu, 12 Mar 2026 08:14:06 +0000
Message-ID: <488571.c4044811767@nixpkgs.nixlore.dev>
In-Reply-To: <488571@nixpkgs.nixlore.dev>
References: <488571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488571#issuecomment-4044811767
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#488571](https://github.com/NixOS/nixpkgs/pull/488571)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488571`
Commit: [`3ffa4a0ec1a20f9af86f9c0095d70afaaef0d263`](https://github.com/NixOS/nixpkgs/commit/3ffa4a0ec1a20f9af86f9c0095d70afaaef0d263) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ffa4a0ec1a20f9af86f9c0095d70afaaef0d263..pull/488571/head))
Merge: [`0605e836e2a448e1a4e600f9e2dd2aad5dccde02`](https://github.com/NixOS/nixpkgs/commit/0605e836e2a448e1a4e600f9e2dd2aad5dccde02)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/22986679563

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488571-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/y31ss6h9g5m3ma7mb4v6qzr7cc0861bs-yo-7.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488571-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/w8qjblj8vq5c3h0rsx2psjnjfpksk6i0-yo-7.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488571-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/pgzlqzwf2x90xdc15zhaiwnx4bcfiv0v-yo-7.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488571-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/gb2k8209wyc1k41h237ggfr20jvw136w-yo-7.0.0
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
