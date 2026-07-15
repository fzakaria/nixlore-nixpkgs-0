From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: 1.26.0 -> 1.27.0
Date: Wed, 15 Jul 2026 03:24:36 +0000
Message-ID: <542042.c4976555513@nixpkgs.nixlore.dev>
In-Reply-To: <542042@nixpkgs.nixlore.dev>
References: <542042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542042#issuecomment-4976555513
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 542042`
Commit: [`4793cf6ba4e35720f3a01da2b5a38ac3e1151566`](https://github.com/NixOS/nixpkgs/commit/4793cf6ba4e35720f3a01da2b5a38ac3e1151566) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4793cf6ba4e35720f3a01da2b5a38ac3e1151566..pull/542042/head))
Merge: [`3879d7c9156e79490c8bbe130df023dc9db3260a`](https://github.com/NixOS/nixpkgs/commit/3879d7c9156e79490c8bbe130df023dc9db3260a)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/29385093897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/9bvwic8gn3p9g9hl6pnii1lxd7h8qmhv-aube-1.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/iwqbrgwpcm82bk1090dhr2dkiiljdjln-aube-1.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/7lckyqlk8699jxjc74806lkgkdw9y38r-aube-1.27.0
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
