From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatcable: 1.2.1 -> 1.5.0
Date: Tue, 13 Oct 2026 14:39:03 +0000
Message-ID: <573607.c6148078650@nixpkgs.nixlore.dev>
In-Reply-To: <573607@nixpkgs.nixlore.dev>
References: <573607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573607#issuecomment-6148078650
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573607`
Commit: [`4a124e82e280fcf20f78379c176ab9550ab6ee8b`](https://github.com/NixOS/nixpkgs/commit/4a124e82e280fcf20f78379c176ab9550ab6ee8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a124e82e280fcf20f78379c176ab9550ab6ee8b..pull/573607/head))
Merge: [`07584043cf14bbde18bf7ba11836f6464ba58ebe`](https://github.com/NixOS/nixpkgs/commit/07584043cf14bbde18bf7ba11836f6464ba58ebe)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/38414583467/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/j34znn41av7in2aaqk1s69lmgjw2c580-whatcable-1.5.0
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- whatcable
