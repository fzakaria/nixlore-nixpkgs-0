From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 147.0.7727.116 -> 147.0.7727.137
Date: Wed, 29 Apr 2026 21:36:53 +0000
Message-ID: <514864.c4347680787@nixpkgs.nixlore.dev>
In-Reply-To: <514864@nixpkgs.nixlore.dev>
References: <514864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514864#issuecomment-4347680787
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514864`
Commit: [`b79689652e4b78696a26bf3ffa9d8d991af0b3d8`](https://github.com/NixOS/nixpkgs/commit/b79689652e4b78696a26bf3ffa9d8d991af0b3d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b79689652e4b78696a26bf3ffa9d8d991af0b3d8..pull/514864/head))
Merge: [`ed9aa51b7b327e2d32caef57ef9f5e9f19a11b3d`](https://github.com/NixOS/nixpkgs/commit/ed9aa51b7b327e2d32caef57ef9f5e9f19a11b3d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25134932104

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514864-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dqvrb8ybqygsd0cgk5jchvzq4hvm6szx-google-chrome-147.0.7727.137 \
  /nix/store/fp09x0f44py2hximxx433yf0l7yphwr0-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514864-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4qycb2wk77sxmq393nv3xf6akm89jghy-google-chrome-147.0.7727.138 \
  /nix/store/bq9fafk0wwdq17lx0fa6zj2kbv4hiwz5-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514864-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zi53ikh6cwlj5205hc2giv1lcq1hxfl9-google-chrome-147.0.7727.138 \
  /nix/store/ispj0y54ad9psiwxqpwb10n2h2fvvd8m-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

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
