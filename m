From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picard: fix eval & build on Darwin with avoiding unsupported dependencies
Date: Sun, 03 May 2026 23:15:04 +0000
Message-ID: <515936.c4367418234@nixpkgs.nixlore.dev>
In-Reply-To: <515936@nixpkgs.nixlore.dev>
References: <515936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515936#issuecomment-4367418234
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515936`
Commit: [`11b7ca89eea35475f7e972b95dfa0c1d163ac1e4`](https://github.com/NixOS/nixpkgs/commit/11b7ca89eea35475f7e972b95dfa0c1d163ac1e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/11b7ca89eea35475f7e972b95dfa0c1d163ac1e4..pull/515936/head))
Merge: [`4873f2598cab3cc8fe84bd4d5e1b43178f6c458a`](https://github.com/NixOS/nixpkgs/commit/4873f2598cab3cc8fe84bd4d5e1b43178f6c458a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25293420855

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515936-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6bqn6k3phw2pxmm303dkpm51wps7bc1k-picard-2.13.3 \
  /nix/store/sw60v5dv4kmr0vlz73145qi0i572kzxw-picard-2.13.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515936-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6xsj1q6cmclpni8lasaaax0fknv0j37m-picard-2.13.3 \
  /nix/store/gfmwma41kivav4fvxch742byq7s49n2p-picard-2.13.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- picard
- picard.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- picard
- picard.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- picard
- picard.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- picard
- picard.dist
