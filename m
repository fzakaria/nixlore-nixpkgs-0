From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlogue: 0.9.0 -> 0.10.0
Date: Tue, 04 Aug 2026 22:56:49 +0000
Message-ID: <549326.c5185522375@nixpkgs.nixlore.dev>
In-Reply-To: <549326@nixpkgs.nixlore.dev>
References: <549326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549326#issuecomment-5185522375
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549326`
Commit: [`54db7c68359a454d66e0c1625fe1634794820884`](https://github.com/NixOS/nixpkgs/commit/54db7c68359a454d66e0c1625fe1634794820884) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54db7c68359a454d66e0c1625fe1634794820884..pull/549326/head))
Merge: [`decd73e9045864ecc6d45fabe8e53560ebe2ffe4`](https://github.com/NixOS/nixpkgs/commit/decd73e9045864ecc6d45fabe8e53560ebe2ffe4)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/30957840840/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/ficfrm4n09z81ifrppz013klxdxg68br-gitlogue-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/nakb5040354ykigaz160z3ik6c88pify-gitlogue-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/sc3c3sfbnjlwivs9vh89adzkwpismi4d-gitlogue-0.10.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitlogue

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gitlogue

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gitlogue
