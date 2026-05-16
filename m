From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-tools: Work around `xmlIndentTreeOutput` deprecation
Date: Sat, 16 May 2026 02:19:47 +0000
Message-ID: <509245.c4465159710@nixpkgs.nixlore.dev>
In-Reply-To: <509245@nixpkgs.nixlore.dev>
References: <509245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509245#issuecomment-4465159710
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509245`
Commit: [`26a1dbc1a4e12a232b4964c91812de503a4af5c1`](https://github.com/NixOS/nixpkgs/commit/26a1dbc1a4e12a232b4964c91812de503a4af5c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26a1dbc1a4e12a232b4964c91812de503a4af5c1..pull/509245/head))
Merge: [`4cc54b694fd4e28dd7fcd4835a61918ad19c87b0`](https://github.com/NixOS/nixpkgs/commit/4cc54b694fd4e28dd7fcd4835a61918ad19c87b0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25949967189

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509245-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/krbkqq7navl7gxfgxkharv9q53mf2cvl-gupnp-tools-0.12.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509245-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8416qfrjp14vhwkxf9zm67qfh4acalv1-gupnp-tools-0.12.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509245-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5d2hxn5qm6dlskwv16q4jhqf7mmhaln4-gupnp-tools-0.12.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509245-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/29kiqv0akmk1fifiry5hjcwzlirindr8-gupnp-tools-0.12.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gupnp-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gupnp-tools

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gupnp-tools

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gupnp-tools
