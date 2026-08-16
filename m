From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparkle: support darwin; update sparkle-service
Date: Sun, 16 Aug 2026 06:31:05 +0000
Message-ID: <553224.c5306128537@nixpkgs.nixlore.dev>
In-Reply-To: <553224@nixpkgs.nixlore.dev>
References: <553224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553224#issuecomment-5306128537
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 553224`
Commit: [`b771bc967309063d4925e2d4b3b0635d1c348238`](https://github.com/NixOS/nixpkgs/commit/b771bc967309063d4925e2d4b3b0635d1c348238) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b771bc967309063d4925e2d4b3b0635d1c348238..pull/553224/head))
Merge: [`04c02bdb12e414f8c93704329139d7ad62bcd45f`](https://github.com/NixOS/nixpkgs/commit/04c02bdb12e414f8c93704329139d7ad62bcd45f)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31931311759/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/81d4v9rhk4y5bkvg2cyrldxa90whmxri-sparkle-1.26.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/13iqhccm8zhydx120lb900wlvcxsnpk5-sparkle-1.26.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/x1qrw4a8i0k339wr9pypmciv1lxflzvp-sparkle-1.26.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sparkle

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sparkle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sparkle
