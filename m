From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: fix flaky build
Date: Wed, 17 Dec 2025 23:11:43 +0000
Message-ID: <471830.c3667546012@nixpkgs.nixlore.dev>
In-Reply-To: <471830@nixpkgs.nixlore.dev>
References: <471830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471830#issuecomment-3667546012
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471830`
Commit: [`551be48ccd65d995b9ae377b35d328185613d411`](https://github.com/NixOS/nixpkgs/commit/551be48ccd65d995b9ae377b35d328185613d411) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/551be48ccd65d995b9ae377b35d328185613d411..pull/471830/head))
Merge: [`7b1270ca8075fe7c7ec53848c9b469ec37cba8f9`](https://github.com/NixOS/nixpkgs/commit/7b1270ca8075fe7c7ec53848c9b469ec37cba8f9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20319721596

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471830-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/43qhwlwyrgb6nd6dql0s1xhpqzvnj52g-bitwarden-desktop-2025.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471830-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c9lxcbq9lf09xa6a73pmcd28fssid007-bitwarden-desktop-2025.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471830-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a71v92wjq2hlr4025r4gyg04zn2dnmm2-bitwarden-desktop-2025.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471830-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pbgnng2vvz62m535phj14vvyabnzm09b-bitwarden-desktop-2025.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bitwarden-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bitwarden-desktop
