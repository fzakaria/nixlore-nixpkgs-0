From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdash: 1.0.0 -> 1.1.1
Date: Sun, 26 Apr 2026 21:49:22 +0000
Message-ID: <513250.c4323078098@nixpkgs.nixlore.dev>
In-Reply-To: <513250@nixpkgs.nixlore.dev>
References: <513250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513250#issuecomment-4323078098
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513250`
Commit: [`40f7fe91bcc814a6bd69ebf1e9f65d90c12c3c5a`](https://github.com/NixOS/nixpkgs/commit/40f7fe91bcc814a6bd69ebf1e9f65d90c12c3c5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40f7fe91bcc814a6bd69ebf1e9f65d90c12c3c5a..pull/513250/head))
Merge: [`48ac2f2cf037a2aad298df61f206893b7029a51d`](https://github.com/NixOS/nixpkgs/commit/48ac2f2cf037a2aad298df61f206893b7029a51d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24967513555

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513250-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/86pldcm4015820zm42928yfwwvcm8a3h-kdash-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513250-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fn4d5mdqnflm5cfxdcn3i540mh28k22n-kdash-1.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513250-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1wj9zb6l3h00c5vrf17fqh0jvk531h15-kdash-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513250-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q9gi9y10n3f25cvgjzkbv6x36wfkr4cc-kdash-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdash

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdash

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- kdash

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- kdash
