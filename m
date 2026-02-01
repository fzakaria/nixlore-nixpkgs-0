From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmpc: 0.10.0 -> 0.11.0
Date: Sun, 01 Feb 2026 19:34:47 +0000
Message-ID: <485924.c3831824089@nixpkgs.nixlore.dev>
In-Reply-To: <485924@nixpkgs.nixlore.dev>
References: <485924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485924#issuecomment-3831824089
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485924`
Commit: [`846f15b91079126b3fc00f1a09604693b0181a40`](https://github.com/NixOS/nixpkgs/commit/846f15b91079126b3fc00f1a09604693b0181a40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/846f15b91079126b3fc00f1a09604693b0181a40..pull/485924/head))
Merge: [`a10656eab1449630c2f5050d1076aa7d219dd1f8`](https://github.com/NixOS/nixpkgs/commit/a10656eab1449630c2f5050d1076aa7d219dd1f8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568327414

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485924-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bq1y4srb8nqr3yckhnvmxcv1qd6ihs7d-rmpc-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485924-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/g19nfv6g3pfb57hyydag3i1wxc842341-rmpc-0.11.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485924-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l4da4sz09i6amikxr125psixvzh3wdsa-rmpc-0.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-485924-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zjg4snxdl07dx61y73qk7crv1y3zzcpi-rmpc-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rmpc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rmpc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rmpc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rmpc
