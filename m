From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittype: 0.10.0 -> 0.10.1
Date: Wed, 05 Aug 2026 00:46:57 +0000
Message-ID: <549349.c5186232828@nixpkgs.nixlore.dev>
In-Reply-To: <549349@nixpkgs.nixlore.dev>
References: <549349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549349#issuecomment-5186232828
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549349`
Commit: [`17cf2314f836890baa3cb0e42550c03744c0c3f6`](https://github.com/NixOS/nixpkgs/commit/17cf2314f836890baa3cb0e42550c03744c0c3f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17cf2314f836890baa3cb0e42550c03744c0c3f6..pull/549349/head))
Merge: [`348a80dbf242255fdd7483ebc76cebc6add45ca1`](https://github.com/NixOS/nixpkgs/commit/348a80dbf242255fdd7483ebc76cebc6add45ca1)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/30963847745/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/x1m0gdjj38kx2w5d8h1l63bjb9ddjfmc-gittype-0.10.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gittype

---
### `aarch64-linux`
:x: 1 package failed to build:

- gittype

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- gittype
