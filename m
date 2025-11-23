From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terracotta: 0.3.13 -> 0.3.14
Date: Sun, 23 Nov 2025 04:57:04 +0000
Message-ID: <464142.c3567483938@nixpkgs.nixlore.dev>
In-Reply-To: <464142@nixpkgs.nixlore.dev>
References: <464142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464142#issuecomment-3567483938
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464142`
Commit: [`c7f8b2df24652d2ab23027d5e89414473de47a78`](https://github.com/NixOS/nixpkgs/commit/c7f8b2df24652d2ab23027d5e89414473de47a78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7f8b2df24652d2ab23027d5e89414473de47a78..pull/464142/head))
Merge: [`c35f5aa6cde1214680c8e86b5eba7a98ea99eb4c`](https://github.com/NixOS/nixpkgs/commit/c35f5aa6cde1214680c8e86b5eba7a98ea99eb4c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19605959539

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464142-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rqpk4cj8l49vb3xz46pnz4340nfssjw3-terracotta-0.3.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464142-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w3sci8fvwig913dqalzjh8g9wwa7j8r9-terracotta-0.3.14
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464142-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/agsvkn3g28f2ifq19yicp9hg80hagw6h-terracotta-0.3.14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464142-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rc7f4vdmds1z7yxwbfx55hpzhkr3wvxk-terracotta-0.3.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terracotta

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terracotta

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terracotta

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terracotta
