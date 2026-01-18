From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] dioxus-cli: 0.7.2 -> 0.7.3
Date: Sun, 18 Jan 2026 20:09:23 +0000
Message-ID: <481388.c3765695796@nixpkgs.nixlore.dev>
In-Reply-To: <481388@nixpkgs.nixlore.dev>
References: <481388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481388#issuecomment-3765695796
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481388`
Commit: [`2b2ac9157cf331760a3c25918722041f13e00477`](https://github.com/NixOS/nixpkgs/commit/2b2ac9157cf331760a3c25918722041f13e00477) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b2ac9157cf331760a3c25918722041f13e00477..pull/481388/head))
Merge: [`9eac67e8dba4ffc4878d1f410e5f724ecbc7ba86`](https://github.com/NixOS/nixpkgs/commit/9eac67e8dba4ffc4878d1f410e5f724ecbc7ba86)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21117097701

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481388-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/almnzdqh141rdz4kb588wvy1nkchnx3c-dioxus-cli-0.7.3 \
  /nix/store/p70aw9xbgyp1nddnx3vjzdzjx9lx8917-wasm-bindgen-cli-0.2.108
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481388-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bnwm4bic1m18c23xda4ijdjglcx0z0mx-dioxus-cli-0.7.3 \
  /nix/store/lhg8qx3l0yppv6qb0mqnz9974sxxnpcl-wasm-bindgen-cli-0.2.108
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481388-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dnsm822q23nc2rlb227n9xaa4rf45lz7-dioxus-cli-0.7.3 \
  /nix/store/axr8r8krzmjwffw5v49rll7cm8p4apxl-wasm-bindgen-cli-0.2.108
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481388-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/22agjvrijhqwqm2xm8cjhkjiphqmb5cc-dioxus-cli-0.7.3 \
  /nix/store/9krqn1ggk2lcrc2rwgfl5wyfnqq8mz2f-wasm-bindgen-cli-0.2.108
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dioxus-cli
- wasm-bindgen-cli_0_2_108

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dioxus-cli
- wasm-bindgen-cli_0_2_108

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- dioxus-cli
- wasm-bindgen-cli_0_2_108

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- dioxus-cli
- wasm-bindgen-cli_0_2_108
