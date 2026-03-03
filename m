From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeekscript: 1.3.2-61 -> 1.3.2-75
Date: Tue, 03 Mar 2026 22:32:09 +0000
Message-ID: <496317.c3993975490@nixpkgs.nixlore.dev>
In-Reply-To: <496317@nixpkgs.nixlore.dev>
References: <496317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496317#issuecomment-3993975490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496317`
Commit: [`fa0850f6be8801863249f060e17e2834aca06c81`](https://github.com/NixOS/nixpkgs/commit/fa0850f6be8801863249f060e17e2834aca06c81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa0850f6be8801863249f060e17e2834aca06c81..pull/496317/head))
Merge: [`d421b2386d2ea3e06836224e0117e0df7d3d93b7`](https://github.com/NixOS/nixpkgs/commit/d421b2386d2ea3e06836224e0117e0df7d3d93b7)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22645626152

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496317-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hln18ji8drr6vdsm17dla3898mnvb9d8-zeekscript-1.3.2-75 \
  /nix/store/dwd4f90kkabfkdq0s44smnxdwlf8jp40-zeekscript-1.3.2-75-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496317-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xb637k9ajhwi4jcznzc2idpyngxkwnrr-zeekscript-1.3.2-75 \
  /nix/store/sajbzv37ay38hy7llwwc63y4ndwps4pz-zeekscript-1.3.2-75-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496317-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n9s1jjcr1g4b7knxrp83igb5v2jr0kcn-zeekscript-1.3.2-75 \
  /nix/store/nchb60cq6fl9xmm0acsdgk62bycp13sd-zeekscript-1.3.2-75-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496317-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q8qdhbkf98gslf3ymcrrlwal7icl33ka-zeekscript-1.3.2-75 \
  /nix/store/5np9c08gdgxpbacxv6n8qn0zygmdxra8-zeekscript-1.3.2-75-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist
