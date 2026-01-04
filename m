From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] telepresence2: fix build process
Date: Sun, 04 Jan 2026 17:27:44 +0000
Message-ID: <476904.c3708271941@nixpkgs.nixlore.dev>
In-Reply-To: <476904@nixpkgs.nixlore.dev>
References: <476904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476904#issuecomment-3708271941
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476904`
Commit: [`21b7848bb23e32e8bea68b321ed61e812fa6ce60`](https://github.com/NixOS/nixpkgs/commit/21b7848bb23e32e8bea68b321ed61e812fa6ce60) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21b7848bb23e32e8bea68b321ed61e812fa6ce60..pull/476904/head))
Merge: [`66995ecbc46313a065130a0caa5f923260590f8e`](https://github.com/NixOS/nixpkgs/commit/66995ecbc46313a065130a0caa5f923260590f8e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696272034

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476904-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x24pxc83v2n0wnyda2inkb50w025s27v-telepresence2-2.25.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476904-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ia75pl7ymqw6n8a0p6np9kms86xksmmm-telepresence2-2.25.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476904-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c7l374w9xwkmmwhlpqj2dh3pl58k581q-telepresence2-2.25.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476904-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ahxby3rhjzzalfmk3i0a2z47js3lx9yq-telepresence2-2.25.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- telepresence2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- telepresence2

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- telepresence2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- telepresence2
