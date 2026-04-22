From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 147.0.7727.101 -> 147.0.7727.116
Date: Wed, 22 Apr 2026 21:12:55 +0000
Message-ID: <512530.c4300004291@nixpkgs.nixlore.dev>
In-Reply-To: <512530@nixpkgs.nixlore.dev>
References: <512530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512530#issuecomment-4300004291
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512530`
Commit: [`6c9382d7daba48382e60908fe657eea30ff5656b`](https://github.com/NixOS/nixpkgs/commit/6c9382d7daba48382e60908fe657eea30ff5656b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c9382d7daba48382e60908fe657eea30ff5656b..pull/512530/head))
Merge: [`32f3c25d9b59cb7028a82aa6f9efb66fbd5e02f6`](https://github.com/NixOS/nixpkgs/commit/32f3c25d9b59cb7028a82aa6f9efb66fbd5e02f6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24802676291

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512530-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xgy3n3f9swdz23vgnmkkzw4r5rk56d4x-google-chrome-147.0.7727.116 \
  /nix/store/56s93zbdlnkp5q5hhl47y3fqxd26ghan-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512530-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j6jcjyd8q7z2rmx8q3vzq005nmyr2p73-google-chrome-147.0.7727.117 \
  /nix/store/01cxqbz2vm54h922lcmfjnybn2879xpq-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512530-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jaw6mjnn7i04zg5f6szn9h10yhki1aa9-google-chrome-147.0.7727.117 \
  /nix/store/swh7ah7qr0s8x4cr1mkhwn176r0nml6m-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
