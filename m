From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: add parallel to allow use of '-j' flag
Date: Sun, 14 Dec 2025 15:49:47 +0000
Message-ID: <470747.c3651542040@nixpkgs.nixlore.dev>
In-Reply-To: <470747@nixpkgs.nixlore.dev>
References: <470747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470747#issuecomment-3651542040
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470747`
Commit: [`f0270cd1a8c7ccc36fe0dd999ca5cc5a77c68ef5`](https://github.com/NixOS/nixpkgs/commit/f0270cd1a8c7ccc36fe0dd999ca5cc5a77c68ef5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0270cd1a8c7ccc36fe0dd999ca5cc5a77c68ef5..pull/470747/head))
Merge: [`a5e67c22b1373bbfb7769d59b0f49ffc2fba7a27`](https://github.com/NixOS/nixpkgs/commit/a5e67c22b1373bbfb7769d59b0f49ffc2fba7a27)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20210356641

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470747-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qa8np0sdnw9kkrmr9dhj3j2x5kaszdp9-linux-firmware-20251125 \
  /nix/store/b5n1n6rvbyp4q4prjd296b4lm95m5ygw-amd-ucode-20251125
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470747-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6440zqdnxbp5ry6kg1x3lk31mjjab2d3-linux-firmware-20251125
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- linux-firmware
- microcode-amd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- linux-firmware
