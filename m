From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Backport 468703 to release 25.11
Date: Mon, 08 Dec 2025 03:20:27 +0000
Message-ID: <468792.c3624446651@nixpkgs.nixlore.dev>
In-Reply-To: <468792@nixpkgs.nixlore.dev>
References: <468792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468792#issuecomment-3624446651
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468792`
Commit: [`156a202b5f6e943e600be11bb5ff2d7fdde78369`](https://github.com/NixOS/nixpkgs/commit/156a202b5f6e943e600be11bb5ff2d7fdde78369) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/156a202b5f6e943e600be11bb5ff2d7fdde78369..pull/468792/head))
Merge: [`b10aa033d13d188397540590ff554d6205f32507`](https://github.com/NixOS/nixpkgs/commit/b10aa033d13d188397540590ff554d6205f32507)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20015166427

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468792-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8a37z5303wwn841pk451jxr0a6x1bms6-mdns-scanner-0.26.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468792-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rbkvj3d6b9j26vj4sk88zmdkaqfc3irr-mdns-scanner-0.26.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468792-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/khw5g946mimwpifj818f3rm4jn3raxb6-mdns-scanner-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468792-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bpki84fhmkg8z3ghksmraaj0kh07b1ky-mdns-scanner-0.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mdns-scanner

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mdns-scanner
