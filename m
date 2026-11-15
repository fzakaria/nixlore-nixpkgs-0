From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perkeep: 0.12 -> 0.12-unstable-2026-11-15
Date: Sun, 15 Nov 2026 17:43:31 +0000
Message-ID: <588658.c6898608402@nixpkgs.nixlore.dev>
In-Reply-To: <588658@nixpkgs.nixlore.dev>
References: <588658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588658#issuecomment-6898608402
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588658`
Commit: [`5bf1887962cd3a78dd85d0a68298c1e5ae24ad14`](https://github.com/NixOS/nixpkgs/commit/5bf1887962cd3a78dd85d0a68298c1e5ae24ad14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bf1887962cd3a78dd85d0a68298c1e5ae24ad14..pull/588658/head))
Merge: [`8660a5390c86a144f726f18c53744b83f5c49f43`](https://github.com/NixOS/nixpkgs/commit/8660a5390c86a144f726f18c53744b83f5c49f43)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43741203003/attempts/1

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
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/gy1b6bk13csl7glpslym815d5vwhdysp-perkeep-0.12-unstable-2026-11-15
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

  :white_check_mark: 1 package built:

- perkeep
