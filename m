From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueransim: backport `gcc-15` fix
Date: Sun, 01 Feb 2026 18:55:40 +0000
Message-ID: <485897.c3831759342@nixpkgs.nixlore.dev>
In-Reply-To: <485897@nixpkgs.nixlore.dev>
References: <485897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485897#issuecomment-3831759342
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485897`
Commit: [`0eadfd334f4f6b3f540db3db17e260644fd5ac9c`](https://github.com/NixOS/nixpkgs/commit/0eadfd334f4f6b3f540db3db17e260644fd5ac9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0eadfd334f4f6b3f540db3db17e260644fd5ac9c..pull/485897/head))
Merge: [`d3ed0da448f865e1462e9f8ed874f954fdcf8ae5`](https://github.com/NixOS/nixpkgs/commit/d3ed0da448f865e1462e9f8ed874f954fdcf8ae5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21568318503

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485897-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k111l2wxrghdafk20s4qpz4qvsgbx6iq-ueransim-3.2.6-unstable-2024-08-27
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-485897-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0aql1w3kl5xq52nrczr00a3l1swy3qx8-ueransim-3.2.6-unstable-2024-08-27
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ueransim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ueransim
