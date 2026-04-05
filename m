From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-vet: 0.2.0 -> 0.3.0
Date: Sun, 05 Apr 2026 03:03:28 +0000
Message-ID: <506825.c4188162560@nixpkgs.nixlore.dev>
In-Reply-To: <506825@nixpkgs.nixlore.dev>
References: <506825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506825#issuecomment-4188162560
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506825`
Commit: [`593eb3a624c7d3c56eb02cb0a0f56d5e219c645d`](https://github.com/NixOS/nixpkgs/commit/593eb3a624c7d3c56eb02cb0a0f56d5e219c645d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/593eb3a624c7d3c56eb02cb0a0f56d5e219c645d..pull/506825/head))
Merge: [`6bd16eb7dfcc74cea7607babab7c08d796bef0ee`](https://github.com/NixOS/nixpkgs/commit/6bd16eb7dfcc74cea7607babab7c08d796bef0ee)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23992902243

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506825-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8386v5pg68ds3mflbwpbk857zfsz9ivy-nixpkgs-vet-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506825-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m0fq6sr4n8hfrih211anasxm62y31nxl-nixpkgs-vet-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506825-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/grr75y0pjakll8r6w8cgnmmpm6h1sjwl-nixpkgs-vet-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506825-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0ig0dijm8axizph0n4h1cjw8rdpi4g0q-nixpkgs-vet-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-vet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-vet

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-vet

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-vet
