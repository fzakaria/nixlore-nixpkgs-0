From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: 1.27.0 -> 1.29.1
Date: Fri, 17 Jul 2026 22:48:03 +0000
Message-ID: <542971.c5008232462@nixpkgs.nixlore.dev>
In-Reply-To: <542971@nixpkgs.nixlore.dev>
References: <542971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542971#issuecomment-5008232462
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542971`
Commit: [`7edccb9a5404cf11e3465f9af6d24718372481be`](https://github.com/NixOS/nixpkgs/commit/7edccb9a5404cf11e3465f9af6d24718372481be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7edccb9a5404cf11e3465f9af6d24718372481be..pull/542971/head))
Merge: [`2bc815f7121db76230ae1096310fb45f2c063875`](https://github.com/NixOS/nixpkgs/commit/2bc815f7121db76230ae1096310fb45f2c063875)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/29589110719/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/kkl1vklxzjadwwdqxdq66jzfqy00ga4a-aube-1.29.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5wb7907b4pdn45iv79iibdwidz8n0bjc-aube-1.29.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/vx8arvdpk2sa44vs8cn5wbd82p6awkpl-aube-1.29.1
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
