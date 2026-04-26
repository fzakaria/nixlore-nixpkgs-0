From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.15.0 -> 1.15.1
Date: Sun, 26 Apr 2026 20:21:20 +0000
Message-ID: <513310.c4322918713@nixpkgs.nixlore.dev>
In-Reply-To: <513310@nixpkgs.nixlore.dev>
References: <513310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513310#issuecomment-4322918713
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513310`
Commit: [`82f3bc09afaf1a324b14bda88caaa40dbf69f49e`](https://github.com/NixOS/nixpkgs/commit/82f3bc09afaf1a324b14bda88caaa40dbf69f49e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82f3bc09afaf1a324b14bda88caaa40dbf69f49e..pull/513310/head))
Merge: [`026f9c34f018f9afe7c976c925a9b4505f4d73d4`](https://github.com/NixOS/nixpkgs/commit/026f9c34f018f9afe7c976c925a9b4505f4d73d4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965980260

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513310-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dfpp1p2qn4ajrgg1pvxh7w9cphdqqs20-fwup-1.15.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513310-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/z3sdivvg3dxzh8dd4g59s5c7gxyyxqdf-fwup-1.15.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513310-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/48rsww9g30hm8w03zpklg732bgw3xa66-fwup-1.15.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513310-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hpw2w5s8bjj6j7xy81qbpyxhzrc27bg8-fwup-1.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fwup

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fwup

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fwup

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fwup
