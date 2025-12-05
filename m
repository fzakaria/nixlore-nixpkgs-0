From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] cargo-binstall: 1.16.2 -> 1.16.3
Date: Fri, 05 Dec 2025 23:18:53 +0000
Message-ID: <468253.c3618938095@nixpkgs.nixlore.dev>
In-Reply-To: <468253@nixpkgs.nixlore.dev>
References: <468253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468253#issuecomment-3618938095
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468253`
Commit: [`ba609a6b4bde1f8f9dd68909fd944b922dfa7dfb`](https://github.com/NixOS/nixpkgs/commit/ba609a6b4bde1f8f9dd68909fd944b922dfa7dfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba609a6b4bde1f8f9dd68909fd944b922dfa7dfb..pull/468253/head))
Merge: [`2fd6dfa55e74942aeb0e953aeab3a1f2f090b9d8`](https://github.com/NixOS/nixpkgs/commit/2fd6dfa55e74942aeb0e953aeab3a1f2f090b9d8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19978622548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468253-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ccnw5h51bgjqc1p25hjf1b181lgck2ai-cargo-binstall-1.16.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468253-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mnmbddy2g4glphplrffjamch7njm4fpz-cargo-binstall-1.16.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468253-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/znpjcxgs215j9pr0hm4l9nxq4snnklq6-cargo-binstall-1.16.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468253-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d5pxsbip9xzm4xnvagshb8rznwyv84xm-cargo-binstall-1.16.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall
