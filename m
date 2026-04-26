From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] nh: 4.3.0 -> 4.3.2
Date: Sun, 26 Apr 2026 20:05:12 +0000
Message-ID: <513774.c4322890031@nixpkgs.nixlore.dev>
In-Reply-To: <513774@nixpkgs.nixlore.dev>
References: <513774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513774#issuecomment-4322890031
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513774`
Commit: [`4dc5ab978c53593001446f4fbbf7f729e2829f9c`](https://github.com/NixOS/nixpkgs/commit/4dc5ab978c53593001446f4fbbf7f729e2829f9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4dc5ab978c53593001446f4fbbf7f729e2829f9c..pull/513774/head))
Merge: [`ae8ae49e70636bd15d51ef7e2436d5b16b81f0a1`](https://github.com/NixOS/nixpkgs/commit/ae8ae49e70636bd15d51ef7e2436d5b16b81f0a1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965487604

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513774-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ryrn8yc5nbicdrp7bqb5q7aqzzgc6x0n-nh-4.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513774-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/43x270qx6cwc2mw58nkzl7vim3qqpzpd-nh-4.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513774-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bx32zh82xwhdh9g2v2rkm2g3qrh49dcx-nh-4.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513774-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s2pglj54v6jp81hab25qg6l7v9w7z63s-nh-4.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nh
