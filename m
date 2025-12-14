From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] dim: 0-unstable-2023-12-29 -> 0-unstable-2025-09-21
Date: Sun, 14 Dec 2025 23:04:42 +0000
Message-ID: <470850.c3652355557@nixpkgs.nixlore.dev>
In-Reply-To: <470850@nixpkgs.nixlore.dev>
References: <470850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470850#issuecomment-3652355557
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470850`
Commit: [`ae50965a47db91912d9e90edc0d8848492806437`](https://github.com/NixOS/nixpkgs/commit/ae50965a47db91912d9e90edc0d8848492806437) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae50965a47db91912d9e90edc0d8848492806437..pull/470850/head))
Merge: [`1353e559a62a27fa40619fca5fc00d8836bad261`](https://github.com/NixOS/nixpkgs/commit/1353e559a62a27fa40619fca5fc00d8836bad261)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20215288587

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470850-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8br4gakpsr64n47amxj0r2b4p5dzc6kh-dim-0-unstable-2025-09-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470850-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/40x250c93j3ia8vj8hxqr23ab1dp0rk6-dim-0-unstable-2025-09-21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470850-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8b0rlbk8q6pv50lfi55a6ldd2pln837r-dim-0-unstable-2025-09-21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470850-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ypg5i3lmr98zsy8g5agqgw106v6kp2a3-dim-0-unstable-2025-09-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dim
