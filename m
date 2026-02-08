From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: 1.14.3 -> 1.15.0
Date: Sun, 08 Feb 2026 02:10:31 +0000
Message-ID: <486837.c3865946339@nixpkgs.nixlore.dev>
In-Reply-To: <486837@nixpkgs.nixlore.dev>
References: <486837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486837#issuecomment-3865946339
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486837`
Commit: [`626b6c1daaff4dab88a9028a19e55392a84fefea`](https://github.com/NixOS/nixpkgs/commit/626b6c1daaff4dab88a9028a19e55392a84fefea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/626b6c1daaff4dab88a9028a19e55392a84fefea..pull/486837/head))
Merge: [`6ad7bbd71e63dbf8edc9fd7f8ebbcb3ea6028b52`](https://github.com/NixOS/nixpkgs/commit/6ad7bbd71e63dbf8edc9fd7f8ebbcb3ea6028b52)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21790478183

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486837-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/af58f3i7j0ffbc3p239z8kdc80f6g37m-packer-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486837-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9hdh6phxd9xzxpjw55cy8mrsq176qhmz-packer-1.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486837-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/67bkn5312p5nwkzjzkbl1a5gaa4bq65z-packer-1.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486837-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a7db82ksfpsrgxdbwi2amqcj93rynpra-packer-1.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- packer

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- packer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- packer
