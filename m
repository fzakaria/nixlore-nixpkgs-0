From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 17:29:15 +0000
Message-ID: <595683.c7386588483@nixpkgs.nixlore.dev>
In-Reply-To: <595683@nixpkgs.nixlore.dev>
References: <595683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595683#issuecomment-7386588483
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 595683 --tests`
Commit: [`4c1c359941378eb48bcfb3e365ee1a80ca49ec02`](https://github.com/NixOS/nixpkgs/commit/4c1c359941378eb48bcfb3e365ee1a80ca49ec02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c1c359941378eb48bcfb3e365ee1a80ca49ec02..pull/595683/head))
Merge: [`55d2e5700e71e8daabbeb056f29a37743a50a401`](https://github.com/NixOS/nixpkgs/commit/55d2e5700e71e8daabbeb056f29a37743a50a401)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47159345816/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9m5agmaa4ww646ghbdn72a1idyzlvax1-vm-test-run-chipass \
  /nix/store/vqrj9zpkv74rjp1sfycjz5l56jfqqy4c-chipass-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s9wcpmprf55bm36h4v66jfjx9hpv6ri5-chipass-2026.11.2
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- chipass.tests.chipass
:white_check_mark: 1 package built:

- chipass

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chipass
:grey_question: 1 package not supported on this runner:

- chipass.tests.chipass
