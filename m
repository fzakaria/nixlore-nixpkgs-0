From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pikpaktui: init at 0.0.56
Date: Sat, 04 Jul 2026 10:35:50 +0000
Message-ID: <538325.c4881635026@nixpkgs.nixlore.dev>
In-Reply-To: <538325@nixpkgs.nixlore.dev>
References: <538325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538325#issuecomment-4881635026
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538325`
Commit: [`9e63aebf0747ba9e4e20beb0235e4e0bb2c2e7a9`](https://github.com/NixOS/nixpkgs/commit/9e63aebf0747ba9e4e20beb0235e4e0bb2c2e7a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e63aebf0747ba9e4e20beb0235e4e0bb2c2e7a9..pull/538325/head))
Merge: [`3ec701c1e2ac6e45b83dfb5622769543ea929dba`](https://github.com/NixOS/nixpkgs/commit/3ec701c1e2ac6e45b83dfb5622769543ea929dba)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/28703274419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/ky3y24hbg3d8ha41dy8j1hqx8wmai9b5-pikpaktui-0.0.56
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/mhykch8dxp0h4dnv9vj4i0qszcyy55k6-pikpaktui-0.0.56
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- pikpaktui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- pikpaktui

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- pikpaktui
