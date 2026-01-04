From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfeed: 2.2 -> 2.3
Date: Sun, 04 Jan 2026 17:00:16 +0000
Message-ID: <475189.c3708250330@nixpkgs.nixlore.dev>
In-Reply-To: <475189@nixpkgs.nixlore.dev>
References: <475189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475189#issuecomment-3708250330
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475189`
Commit: [`8cebce12ceb59190f7b3e2e8bc014a24f7f84a97`](https://github.com/NixOS/nixpkgs/commit/8cebce12ceb59190f7b3e2e8bc014a24f7f84a97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cebce12ceb59190f7b3e2e8bc014a24f7f84a97..pull/475189/head))
Merge: [`a34a959dc7eb4f192c0fcf7019f3ee1fafc50e06`](https://github.com/NixOS/nixpkgs/commit/a34a959dc7eb4f192c0fcf7019f3ee1fafc50e06)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696077421

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475189-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3p94y7i2a36ab7fpx6z5g81hjzwsf3zj-sfeed-2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475189-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b9vwabh0ra34p1xc5vvslk156zk5zqhx-sfeed-2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475189-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lzw0xmr6im13qicrfq2q3api7kri20rn-sfeed-2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475189-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wpz7m1acgvv5x7dd13hb8qb0ss12ch0j-sfeed-2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sfeed

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sfeed

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sfeed

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sfeed
