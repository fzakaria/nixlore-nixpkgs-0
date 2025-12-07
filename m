From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nps: 0.2.9 -> 0.2.12; add mdaniels5757 as co-maintainer; set updateScript
Date: Sun, 07 Dec 2025 19:04:07 +0000
Message-ID: <468748.c3622915857@nixpkgs.nixlore.dev>
In-Reply-To: <468748@nixpkgs.nixlore.dev>
References: <468748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468748#issuecomment-3622915857
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468748`
Commit: [`cfdead038ff77623aa04bb8b276b1a7724ccae48`](https://github.com/NixOS/nixpkgs/commit/cfdead038ff77623aa04bb8b276b1a7724ccae48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfdead038ff77623aa04bb8b276b1a7724ccae48..pull/468748/head))
Merge: [`4b26516ca6497cb79ef52483387ddf09b689fd29`](https://github.com/NixOS/nixpkgs/commit/4b26516ca6497cb79ef52483387ddf09b689fd29)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20008419367

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468748-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qpybz2v31kdf92cvlhzbjwaf7cpshrqd-nps-0.2.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468748-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j9gg8fr7jrcib2m79i2clmwg6g8l7774-nps-0.2.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468748-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nq6g9fzazav3a1qlv33wbdwx9whgkh9f-nps-0.2.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468748-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lzclqw165dw974r31snw22rmarj6s351-nps-0.2.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nps

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nps

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nps
