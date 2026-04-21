From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] zvm: 0.8.8 -> 0.8.14
Date: Tue, 21 Apr 2026 00:28:19 +0000
Message-ID: <511909.c4285119923@nixpkgs.nixlore.dev>
In-Reply-To: <511909@nixpkgs.nixlore.dev>
References: <511909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511909#issuecomment-4285119923
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511909`
Commit: [`9b48751075e1f1198de127570d8c31e0b3df0179`](https://github.com/NixOS/nixpkgs/commit/9b48751075e1f1198de127570d8c31e0b3df0179) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b48751075e1f1198de127570d8c31e0b3df0179..pull/511909/head))
Merge: [`5cf3c98eb114804c62c17e065747b536255fafe5`](https://github.com/NixOS/nixpkgs/commit/5cf3c98eb114804c62c17e065747b536255fafe5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24697288959

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511909-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2h0b2dlz5f8204vqz4hicnxvfabwj80n-zvm-0.8.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511909-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1501mxl7v7pbycyak52hr7db5gwc1mwx-zvm-0.8.14
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511909-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7wk9n0q7906qlb1is6y9vsd27a41xh8b-zvm-0.8.14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511909-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dqbmz78vz6mb0v6hpfkjr29v60mb4m4y-zvm-0.8.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zvm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zvm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zvm
