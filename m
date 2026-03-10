From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] wasm-bindgen-cli_0_2_114: init at 0.2.114
Date: Tue, 10 Mar 2026 02:02:58 +0000
Message-ID: <498416.c4028091854@nixpkgs.nixlore.dev>
In-Reply-To: <498416@nixpkgs.nixlore.dev>
References: <498416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498416#issuecomment-4028091854
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498416`
Commit: [`9cf68348a96023bf2cf9d8aee6e400a7f91e3dea`](https://github.com/NixOS/nixpkgs/commit/9cf68348a96023bf2cf9d8aee6e400a7f91e3dea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cf68348a96023bf2cf9d8aee6e400a7f91e3dea..pull/498416/head))
Merge: [`a4faca0b05b7656637b7888286eeb81fb4b5625a`](https://github.com/NixOS/nixpkgs/commit/a4faca0b05b7656637b7888286eeb81fb4b5625a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22883345069

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498416-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f3f06fgnl7kshli2n69s09qvasrpi9d7-wasm-bindgen-cli-0.2.114
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-498416-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kmzvk34hsxbaxf4fdika0zz5x182slpk-wasm-bindgen-cli-0.2.114
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498416-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p3ldkv2rhdr13757kwl821papczjlgf6-wasm-bindgen-cli-0.2.114
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-498416-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cw7778hxinchyhmxzfd5cpjzib85fkps-wasm-bindgen-cli-0.2.114
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasm-bindgen-cli_0_2_114

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasm-bindgen-cli_0_2_114

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wasm-bindgen-cli_0_2_114

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wasm-bindgen-cli_0_2_114
