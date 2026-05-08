From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leptosfmt: add nix-update-script
Date: Fri, 08 May 2026 15:57:15 +0000
Message-ID: <513030.c4407831640@nixpkgs.nixlore.dev>
In-Reply-To: <513030@nixpkgs.nixlore.dev>
References: <513030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513030#issuecomment-4407831640
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513030`
Commit: [`8cceb8ad510f6267d0a957dd7a805935bc9b5c3d`](https://github.com/NixOS/nixpkgs/commit/8cceb8ad510f6267d0a957dd7a805935bc9b5c3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cceb8ad510f6267d0a957dd7a805935bc9b5c3d..pull/513030/head))
Merge: [`782ecd1772a84d1a5786a932dba6de659acab276`](https://github.com/NixOS/nixpkgs/commit/782ecd1772a84d1a5786a932dba6de659acab276)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25564916401

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513030-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9pi86m7a08jinh8qcw97523dhbc32a9i-leptosfmt-0.1.33
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513030-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zbs1wczsfz4x626rhpcxcf2rb590lxsm-leptosfmt-0.1.33
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513030-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a6k9sfbz9ky6r172kb0ykm20r86p8ggp-leptosfmt-0.1.33
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513030-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1ikacmya3asylzp3dlxqf532m4axna3k-leptosfmt-0.1.33
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- leptosfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- leptosfmt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- leptosfmt

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- leptosfmt
