From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.18.1 -> 1.19.1
Date: Fri, 08 May 2026 19:19:04 +0000
Message-ID: <518154.c4409191998@nixpkgs.nixlore.dev>
In-Reply-To: <518154@nixpkgs.nixlore.dev>
References: <518154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518154#issuecomment-4409191998
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518154`
Commit: [`26f9094d7ca7ee7acdee201a415465ed297869bb`](https://github.com/NixOS/nixpkgs/commit/26f9094d7ca7ee7acdee201a415465ed297869bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26f9094d7ca7ee7acdee201a415465ed297869bb..pull/518154/head))
Merge: [`d9c30f606d8de34be349409aade28106dcb3b965`](https://github.com/NixOS/nixpkgs/commit/d9c30f606d8de34be349409aade28106dcb3b965)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25573222526

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518154-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f36xrmvpgsgfiqn56zbzs4lirm2zpqvx-cargo-binstall-1.19.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518154-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/az217pxqb0dqhkn8q0ka7l5jxsg7sikr-cargo-binstall-1.19.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518154-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y4wwvrkl7rjg43c3g84gpjgz65asbblq-cargo-binstall-1.19.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518154-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/drzly70ankpa77b3cy72m2jbj02c7hki-cargo-binstall-1.19.1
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-binstall
