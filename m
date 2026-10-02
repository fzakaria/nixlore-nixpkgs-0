From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kelivo: 1.2.3 -> 1.3.0
Date: Fri, 02 Oct 2026 08:00:32 +0000
Message-ID: <568980.c5947815058@nixpkgs.nixlore.dev>
In-Reply-To: <568980@nixpkgs.nixlore.dev>
References: <568980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568980#issuecomment-5947815058
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568980`
Commit: [`1542b5534f294fbc07b9f2c7bf3d0b343ec691b2`](https://github.com/NixOS/nixpkgs/commit/1542b5534f294fbc07b9f2c7bf3d0b343ec691b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1542b5534f294fbc07b9f2c7bf3d0b343ec691b2..pull/568980/head))
Merge: [`c933079f8da1600e06f5e7a07363b4e63859d4cd`](https://github.com/NixOS/nixpkgs/commit/c933079f8da1600e06f5e7a07363b4e63859d4cd)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/36981118121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/mm7z69zjb0yifchmcjl5sn7kg63jiadp-kelivo-1.3.0-pubcache \
  /nix/store/37vbwk19p1wmb5mi0allk9f20g1g3ybi-kelivo-1.3.0-debug \
  /nix/store/7j4pykidmn1825rvsbv2v7j7w46i4g08-kelivo-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/ry66jlshvdp8gc7j706ni90aqib7i48s-kelivo-1.3.0 \
  /nix/store/a6m2wpcqkn6safwywjqsn1bjai4csar8-kelivo-1.3.0-pubcache \
  /nix/store/ixx4r9zafa2gipwcbx5n05vc7k6c83xi-kelivo-1.3.0-debug
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kelivo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kelivo
