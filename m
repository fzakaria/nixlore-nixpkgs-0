From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: set ffmpeg version to 8 to fix build failure
Date: Wed, 26 Aug 2026 04:07:21 +0000
Message-ID: <556470.c5420435514@nixpkgs.nixlore.dev>
In-Reply-To: <556470@nixpkgs.nixlore.dev>
References: <556470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556470#issuecomment-5420435514
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 556470`
Commit: [`25fbfc928ff83f2e55fe473f30959ebd2629d48b`](https://github.com/NixOS/nixpkgs/commit/25fbfc928ff83f2e55fe473f30959ebd2629d48b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/25fbfc928ff83f2e55fe473f30959ebd2629d48b..pull/556470/head))
Merge: [`4aacd9baebf333fc289d595922ed3e258abd134d`](https://github.com/NixOS/nixpkgs/commit/4aacd9baebf333fc289d595922ed3e258abd134d)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/32927096755/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/9cx4v9l8baddynvcgqmlcg489simrvay-ovito-3.15.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/n4s630l71mk0v13klhb2wv3s4cnhr99m-ovito-3.15.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ovito

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ovito
