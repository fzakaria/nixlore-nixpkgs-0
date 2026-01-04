From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-artifacts-credprovider: add multi-platform support
Date: Sun, 04 Jan 2026 17:07:12 +0000
Message-ID: <475397.c3708256028@nixpkgs.nixlore.dev>
In-Reply-To: <475397@nixpkgs.nixlore.dev>
References: <475397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475397#issuecomment-3708256028
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475397`
Commit: [`64f7d1140537f29fa61d933cf9fb7dff522a2fa9`](https://github.com/NixOS/nixpkgs/commit/64f7d1140537f29fa61d933cf9fb7dff522a2fa9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64f7d1140537f29fa61d933cf9fb7dff522a2fa9..pull/475397/head))
Merge: [`c4efc1e779f062d201a076436515096e6e5b05d9`](https://github.com/NixOS/nixpkgs/commit/c4efc1e779f062d201a076436515096e6e5b05d9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696115215

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475397-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rxw729mc9zga119y6gvrl8rdpq6qmldy-azure-artifacts-credprovider-1.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475397-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6kwg5xywr0jwgfvyx7v5gw5vy12ag918-azure-artifacts-credprovider-1.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475397-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/iyj4ac41vz2vgv71clgalwgrl0fnf4cq-azure-artifacts-credprovider-1.4.1
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-artifacts-credprovider

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- azure-artifacts-credprovider

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- azure-artifacts-credprovider
