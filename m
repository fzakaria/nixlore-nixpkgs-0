From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.26.0 -> 0.27.0
Date: Fri, 31 Jul 2026 17:31:41 +0000
Message-ID: <547762.c5145737509@nixpkgs.nixlore.dev>
In-Reply-To: <547762@nixpkgs.nixlore.dev>
References: <547762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547762#issuecomment-5145737509
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`58cdf53`](https://github.com/Defelo/nixpkgs-review-gha/commit/58cdf530b1149b3d878390009438cfb391f89d00))

Command: `nixpkgs-review pr 547762 -a radicle-httpd.tests`
Commit: [`4887b0d99ee65f6729717cf03763ca2cec2c781f`](https://github.com/NixOS/nixpkgs/commit/4887b0d99ee65f6729717cf03763ca2cec2c781f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4887b0d99ee65f6729717cf03763ca2cec2c781f..pull/547762/head))
Merge: [`d1d812a30446b9ab0379525f33f0372e9a51e8f4`](https://github.com/NixOS/nixpkgs/commit/d1d812a30446b9ab0379525f33f0372e9a51e8f4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30649061245/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yyha7p763kda72faxmad5mj0glr5izzb-vm-test-run-radicle \
  /nix/store/rkiyiv2mv1p0pv1wazkpy5dwqq7sakfq-radicle-httpd-0.27.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b60k0iblilhs0cpzidmc2z4dr4chw3is-radicle-httpd-0.27.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4nxqx66mccm3iri2ggd28slhhfjm93gi-radicle-httpd-0.27.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
