From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.bezier: fix executable stack import error on linux
Date: Mon, 25 May 2026 02:23:38 +0000
Message-ID: <523834.c4531047965@nixpkgs.nixlore.dev>
In-Reply-To: <523834@nixpkgs.nixlore.dev>
References: <523834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523834#issuecomment-4531047965
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523834`
Commit: [`7d28e0e202e95e75611623a8ba3f8b20a6175689`](https://github.com/NixOS/nixpkgs/commit/7d28e0e202e95e75611623a8ba3f8b20a6175689) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d28e0e202e95e75611623a8ba3f8b20a6175689..pull/523834/head))
Merge: [`eb22dce19c1e26cb2121a808a16c4fb007e451e1`](https://github.com/NixOS/nixpkgs/commit/eb22dce19c1e26cb2121a808a16c4fb007e451e1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26379864779

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523834-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3zjqpb2nwzjj75kkgb5yavxgywwbbglm-python3.13-bezier-2024.6.20 \
  /nix/store/zrwc9i8xi109l6x1r9dlpxf4fq8qr14n-python3.13-bezier-2024.6.20-dist \
  /nix/store/iq19dgyyq1fq3w6bw4q9hc1khwzkm5ib-python3.14-bezier-2024.6.20 \
  /nix/store/0s39bf1g0yjm6j2mfbb8q5k4vx18gcax-python3.14-bezier-2024.6.20-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523834-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ah1zs4cdvp9a9xppzm5590p3gyn03wwr-python3.13-bezier-2024.6.20 \
  /nix/store/vibrd659mb8c4bbgqm1zjgmxxyvfh9n9-python3.13-bezier-2024.6.20-dist \
  /nix/store/f9fdn8ymsnl5a0sbsk2m5b1qw5k1hy20-python3.14-bezier-2024.6.20 \
  /nix/store/x82jiff8y0kn7a225ijwlbs8s0c55d69-python3.14-bezier-2024.6.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bezier
- python314Packages.bezier

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bezier
- python314Packages.bezier
