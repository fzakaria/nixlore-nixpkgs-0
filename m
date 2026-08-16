From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: support darwin
Date: Sun, 16 Aug 2026 06:42:56 +0000
Message-ID: <553228.c5306166203@nixpkgs.nixlore.dev>
In-Reply-To: <553228@nixpkgs.nixlore.dev>
References: <553228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553228#issuecomment-5306166203
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 553228`
Commit: [`b2005ad7f3adb0aa1f6d6da314deb6ebaa1df561`](https://github.com/NixOS/nixpkgs/commit/b2005ad7f3adb0aa1f6d6da314deb6ebaa1df561) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2005ad7f3adb0aa1f6d6da314deb6ebaa1df561..pull/553228/head))
Merge: [`31686557a7ba4b731277162da6dde4ebf26374b5`](https://github.com/NixOS/nixpkgs/commit/31686557a7ba4b731277162da6dde4ebf26374b5)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31931820226/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/f7g6cf7h0cq03nsg3ppk9qmz44gqn8fy-folia-major-0.6.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/rl4l4v2fprql5n7skyql8qndaxm34dxg-folia-major-0.6.15
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- folia-major
