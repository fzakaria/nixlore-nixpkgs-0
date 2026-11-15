From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perkeep: 0.12 -> 0.12-unstable-2026-11-15
Date: Sun, 15 Nov 2026 16:51:56 +0000
Message-ID: <588658.c6897936612@nixpkgs.nixlore.dev>
In-Reply-To: <588658@nixpkgs.nixlore.dev>
References: <588658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588658#issuecomment-6897936612
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588658`
Commit: [`5566778e223f3c269ac1f7a970d7ebbccc63dc1b`](https://github.com/NixOS/nixpkgs/commit/5566778e223f3c269ac1f7a970d7ebbccc63dc1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5566778e223f3c269ac1f7a970d7ebbccc63dc1b..pull/588658/head))
Merge: [`0e390b8c2a5d59e025326b23b5713ffa40c7831c`](https://github.com/NixOS/nixpkgs/commit/0e390b8c2a5d59e025326b23b5713ffa40c7831c)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43736499796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/ij6xh26mhdr73zcl6d73n0ydq2g9l0af-perkeep-0.12-unstable-2026-11-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/yycayp249m8d6fd1z2j5gff2ddlmpr6i-perkeep-0.12-unstable-2026-11-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perkeep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- perkeep

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- perkeep
