From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] koboldcpp: 1.102.2 -> 1.103
Date: Sun, 07 Dec 2025 14:30:08 +0000
Message-ID: <468689.c3622224994@nixpkgs.nixlore.dev>
In-Reply-To: <468689@nixpkgs.nixlore.dev>
References: <468689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468689#issuecomment-3622224994
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468689`
Commit: [`4ebf4ca851b92c46047538921d29e35f15ad4ac8`](https://github.com/NixOS/nixpkgs/commit/4ebf4ca851b92c46047538921d29e35f15ad4ac8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ebf4ca851b92c46047538921d29e35f15ad4ac8..pull/468689/head))
Merge: [`a0f695a04096a8e480680ced2bc594963e7126e5`](https://github.com/NixOS/nixpkgs/commit/a0f695a04096a8e480680ced2bc594963e7126e5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20005620656

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468689-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0bfl9x7ip3364dp676r1jx9cyl8dx3zy-koboldcpp-1.103
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468689-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jm25by19l3wq8d7j2gyywlxknl8gi0ky-koboldcpp-1.103
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468689-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a3s1iy70gk1iingqbaawzhq5h7ic77lq-koboldcpp-1.103
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468689-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qjvwadgfbd3hdf00jbm5spckf8zbfq2q-koboldcpp-1.103
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- koboldcpp
