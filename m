From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] projectable: add nix-update-script
Date: Fri, 08 May 2026 16:07:51 +0000
Message-ID: <513725.c4407899831@nixpkgs.nixlore.dev>
In-Reply-To: <513725@nixpkgs.nixlore.dev>
References: <513725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513725#issuecomment-4407899831
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513725`
Commit: [`08af88cd72d3fe745865c7305b581b5a2e1e47ab`](https://github.com/NixOS/nixpkgs/commit/08af88cd72d3fe745865c7305b581b5a2e1e47ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08af88cd72d3fe745865c7305b581b5a2e1e47ab..pull/513725/head))
Merge: [`e1076f08398fe79a664f9e7dbc8e7b774d1f1895`](https://github.com/NixOS/nixpkgs/commit/e1076f08398fe79a664f9e7dbc8e7b774d1f1895)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25565148346

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513725-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i8bbrm1s812rr7bm0l434mrfj0a4ln16-projectable-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513725-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j4vikca54gcklivzzvsaihhhk4pcyswy-projectable-1.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513725-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zqpi973gyw06g1ac6nml1qg8jr1m71bf-projectable-1.3.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513725-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fd95yw4cs7wqg4dszgbpf2lzjvlfqdz1-projectable-1.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- projectable

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- projectable

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- projectable

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- projectable
