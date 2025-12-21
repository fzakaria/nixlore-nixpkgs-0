From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: Add `versionCheckHook`
Date: Sun, 21 Dec 2025 15:02:07 +0000
Message-ID: <472766.c3678871604@nixpkgs.nixlore.dev>
In-Reply-To: <472766@nixpkgs.nixlore.dev>
References: <472766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472766#issuecomment-3678871604
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472766`
Commit: [`67a98ca3c464248c76cc42d8db20272b42066f2f`](https://github.com/NixOS/nixpkgs/commit/67a98ca3c464248c76cc42d8db20272b42066f2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67a98ca3c464248c76cc42d8db20272b42066f2f..pull/472766/head))
Merge: [`7b3dd1959005f568ea841c796cf4c281ec431169`](https://github.com/NixOS/nixpkgs/commit/7b3dd1959005f568ea841c796cf4c281ec431169)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20411512701

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472766-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9w3sfxsq0889jkda3z9p3c8f7nw8pm46-hyperfine-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472766-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ls29qw0j43bgmgfqm9jyfg35cf2yzjcp-hyperfine-1.20.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472766-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lbis0b25c97q05z1x1xka3ivma36j2xr-hyperfine-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472766-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6f2h1676jmzrsgm772iahrsc56dgfnfy-hyperfine-1.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyperfine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyperfine

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperfine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperfine
