From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netifd: fix build with GCC 16
Date: Sat, 14 Nov 2026 16:32:02 +0000
Message-ID: <573323.c6880714537@nixpkgs.nixlore.dev>
In-Reply-To: <573323@nixpkgs.nixlore.dev>
References: <573323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573323#issuecomment-6880714537
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 573323`
Commit: [`57a4cbc2f3705126e6592ce8419e52c6fef1b3f6`](https://github.com/NixOS/nixpkgs/commit/57a4cbc2f3705126e6592ce8419e52c6fef1b3f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57a4cbc2f3705126e6592ce8419e52c6fef1b3f6..pull/573323/head))
Merge: [`a75b980b2ccb074f500507094b6bcccc1c436a21`](https://github.com/NixOS/nixpkgs/commit/a75b980b2ccb074f500507094b6bcccc1c436a21)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43614828109/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/gpnrs30yrylfa2p12360b5vfqxrrkn8p-netifd-0-unstable-2026-02-26
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netifd

---
### `aarch64-linux`

  :x: 1 package failed to build:

- netifd
