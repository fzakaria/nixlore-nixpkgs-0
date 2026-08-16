From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: support darwin
Date: Sun, 16 Aug 2026 07:20:47 +0000
Message-ID: <553228.c5306296673@nixpkgs.nixlore.dev>
In-Reply-To: <553228@nixpkgs.nixlore.dev>
References: <553228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553228#issuecomment-5306296673
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 553228`
Commit: [`73088aa63bfcb25bfa38a9f129613b40c0932699`](https://github.com/NixOS/nixpkgs/commit/73088aa63bfcb25bfa38a9f129613b40c0932699) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73088aa63bfcb25bfa38a9f129613b40c0932699..pull/553228/head))
Merge: [`eb51a1edd9a058a1d83b9b20a6fdc4a1ad416056`](https://github.com/NixOS/nixpkgs/commit/eb51a1edd9a058a1d83b9b20a6fdc4a1ad416056)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31933262451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/nhrx7ab9fal01za052hq8nyq384p42ms-folia-major-0.6.15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/hnw5x14hmahlz4kkp0g90zxylmhz5srn-folia-major-0.6.15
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
