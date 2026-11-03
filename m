From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ockam: enable structuredAttrs
Date: Tue, 03 Nov 2026 14:25:08 +0000
Message-ID: <582564.c6606360604@nixpkgs.nixlore.dev>
In-Reply-To: <582564@nixpkgs.nixlore.dev>
References: <582564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582564#issuecomment-6606360604
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 582564`
Commit: [`8fd5d52f402ab1487e6fc84d34c23563b4a7b2e0`](https://github.com/NixOS/nixpkgs/commit/8fd5d52f402ab1487e6fc84d34c23563b4a7b2e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fd5d52f402ab1487e6fc84d34c23563b4a7b2e0..pull/582564/head))
Merge: [`c9cb3331f598d138c919d94d7d31867a6da0e77c`](https://github.com/NixOS/nixpkgs/commit/c9cb3331f598d138c919d94d7d31867a6da0e77c)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/41653089563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/8mwyf2f0hr38hqvvchwsa7hllzi6658m-ockam-0.157.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/h2q198m7jzqpd2zhjmngxgx0a5k7r7bb-ockam-0.157.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ockam

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ockam
