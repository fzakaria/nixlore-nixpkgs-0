From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] djot-js: 0.3.1 -> 0.3.2, adopt
Date: Fri, 14 Nov 2025 13:58:01 +0000
Message-ID: <461044.c3532932248@nixpkgs.nixlore.dev>
In-Reply-To: <461044@nixpkgs.nixlore.dev>
References: <461044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461044#issuecomment-3532932248
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461044`
Commit: [`bbc72440900417e3f7c41060acddb2c0f9fbe02e`](https://github.com/NixOS/nixpkgs/commit/bbc72440900417e3f7c41060acddb2c0f9fbe02e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbc72440900417e3f7c41060acddb2c0f9fbe02e..pull/461044/head))
Merge: [`3bf32c32c54bc6856e1367c8b16cd7596596770e`](https://github.com/NixOS/nixpkgs/commit/3bf32c32c54bc6856e1367c8b16cd7596596770e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19366528903

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461044-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j2g1vhhdylms3fb6ghk6azn7nf70pkk9-djot-js-0.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461044-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5bmsl6lbs3fmivvl0bdml5mz5nrgx8gi-djot-js-0.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461044-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pydb1qqad79cbd6g1chwxjxiy1wgs7ds-djot-js-0.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461044-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xd7icd1hbnc9gmk23p80f90vaifgvrh1-djot-js-0.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- djot-js

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- djot-js

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djot-js

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- djot-js
