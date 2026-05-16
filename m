From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taskbook: regenerate lockfile
Date: Sat, 16 May 2026 00:35:17 +0000
Message-ID: <520664.c4464756449@nixpkgs.nixlore.dev>
In-Reply-To: <520664@nixpkgs.nixlore.dev>
References: <520664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520664#issuecomment-4464756449
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520664`
Commit: [`49e59516c620d32eafb649d2d9eb7b91aa17c89c`](https://github.com/NixOS/nixpkgs/commit/49e59516c620d32eafb649d2d9eb7b91aa17c89c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49e59516c620d32eafb649d2d9eb7b91aa17c89c..pull/520664/head))
Merge: [`eaa4187b4f8b1928fea40b3afd9c0319bf396966`](https://github.com/NixOS/nixpkgs/commit/eaa4187b4f8b1928fea40b3afd9c0319bf396966)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25947864849

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520664-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fwvmkzay8af8y76x7rcbdb75rqgv0ly0-taskbook-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520664-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/27myr330v4dfz0bm6qzw7195clr9n1yq-taskbook-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520664-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zhlag2z41ikxiy4kxkx3r97lid190aw1-taskbook-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520664-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y9r3j53n6skfxypdn8ipnmcx9vyd134v-taskbook-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- taskbook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- taskbook

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- taskbook

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- taskbook
