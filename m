From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] cargo-binstall: 1.16.1 -> 1.16.2
Date: Sat, 29 Nov 2025 00:11:11 +0000
Message-ID: <466106.c3590729177@nixpkgs.nixlore.dev>
In-Reply-To: <466106@nixpkgs.nixlore.dev>
References: <466106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466106#issuecomment-3590729177
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466106`
Commit: [`ae287d37f6a784cdb092605e8622e08110134fb2`](https://github.com/NixOS/nixpkgs/commit/ae287d37f6a784cdb092605e8622e08110134fb2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae287d37f6a784cdb092605e8622e08110134fb2..pull/466106/head))
Merge: [`ea9110bab233754d49f4159c6f602fef4c8ebffb`](https://github.com/NixOS/nixpkgs/commit/ea9110bab233754d49f4159c6f602fef4c8ebffb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19776109941

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466106-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h94li3bn72s8kww9yc5235pbjx937lrk-cargo-binstall-1.16.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466106-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/avfj40lh60aglac57wqccsg53biwyx7p-cargo-binstall-1.16.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466106-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i3xpd6n1bbdfyq5c3vdr18vaaqzrasr9-cargo-binstall-1.16.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466106-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lwy20pwa4zf42x25r47qqigdr6ap4vky-cargo-binstall-1.16.2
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall
