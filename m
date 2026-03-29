From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwal: 0.7.0 -> 0.8.2
Date: Sun, 29 Mar 2026 14:17:15 +0000
Message-ID: <504615.c4150248435@nixpkgs.nixlore.dev>
In-Reply-To: <504615@nixpkgs.nixlore.dev>
References: <504615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504615#issuecomment-4150248435
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504615`
Commit: [`8ec9d015d5fc0b66bcabfb3cf001b1f24d23157f`](https://github.com/NixOS/nixpkgs/commit/8ec9d015d5fc0b66bcabfb3cf001b1f24d23157f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ec9d015d5fc0b66bcabfb3cf001b1f24d23157f..pull/504615/head))
Merge: [`af58d6431ddb5932864e47e860999b9d6952ac3a`](https://github.com/NixOS/nixpkgs/commit/af58d6431ddb5932864e47e860999b9d6952ac3a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23710940152

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504615-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gx36b9czm8wkfdqs09ba0jgg4nb3p613-cwal-0.8.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504615-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zvl9s775m0yg7pvf4bfbzrjlqk59j83z-cwal-0.8.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504615-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s869dwiazq05id2ldfh5gxhp5f482gg6-cwal-0.8.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504615-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/423arlraazgj2hpbmnr27266rcyq9779-cwal-0.8.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cwal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cwal

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cwal

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cwal
