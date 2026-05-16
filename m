From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomarkdoc: disable tests
Date: Sat, 16 May 2026 02:55:23 +0000
Message-ID: <516792.c4465257062@nixpkgs.nixlore.dev>
In-Reply-To: <516792@nixpkgs.nixlore.dev>
References: <516792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516792#issuecomment-4465257062
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#516792](https://github.com/NixOS/nixpkgs/pull/516792)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516792`
Commit: [`186b35965dfe1efe35718490f4405ce24593b97c`](https://github.com/NixOS/nixpkgs/commit/186b35965dfe1efe35718490f4405ce24593b97c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/186b35965dfe1efe35718490f4405ce24593b97c..pull/516792/head))
Merge: [`a7676d85284eab4ad8758242a24f49e1d9a6a600`](https://github.com/NixOS/nixpkgs/commit/a7676d85284eab4ad8758242a24f49e1d9a6a600)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25950525997

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516792-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2z6pn9i0hhnp6ccv7v8nq6rymjq0d9cz-gomarkdoc-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516792-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gmyqmy2dz5xy2g63gyk3ydjzyqg1wg2x-gomarkdoc-1.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516792-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rpgs8rap0chirivdri5ky75nbq416drc-gomarkdoc-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516792-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9kmv4nr5370q0wj4xhz9qs8sal98bl9h-gomarkdoc-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gomarkdoc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gomarkdoc

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gomarkdoc

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gomarkdoc
