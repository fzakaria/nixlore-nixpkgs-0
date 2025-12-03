From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-linguist: use dependency nokogiri with patched libxml2
Date: Wed, 03 Dec 2025 00:38:26 +0000
Message-ID: <467322.c3604528854@nixpkgs.nixlore.dev>
In-Reply-To: <467322@nixpkgs.nixlore.dev>
References: <467322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467322#issuecomment-3604528854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467322`
Commit: [`8e0c975c7c6381aef5b4bcaa199f328e3044469e`](https://github.com/NixOS/nixpkgs/commit/8e0c975c7c6381aef5b4bcaa199f328e3044469e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e0c975c7c6381aef5b4bcaa199f328e3044469e..pull/467322/head))
Merge: [`7011eee88d3fc351cdf6ea0dc6dce970b6838312`](https://github.com/NixOS/nixpkgs/commit/7011eee88d3fc351cdf6ea0dc6dce970b6838312)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19878057684

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467322-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lxdmwm0lwji287ifk7v9iplzm3jqiwiv-github-linguist-9.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467322-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7p5h2l1p6g638xyi83sn2ybc8d8hq4fa-github-linguist-9.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467322-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vb6ddb4i59sc3pzh6ggij3dkfgdx2m0p-github-linguist-9.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467322-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hvkndfwwvcv80j0kaynfivrmf2dnyrgb-github-linguist-9.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- github-linguist

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- github-linguist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-linguist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- github-linguist
