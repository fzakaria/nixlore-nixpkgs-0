From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] olivetin-3k: 3000.22.0 -> 3000.24.0
Date: Sat, 05 Dec 2026 06:21:38 +0000
Message-ID: <597806.c7433292856@nixpkgs.nixlore.dev>
In-Reply-To: <597806@nixpkgs.nixlore.dev>
References: <597806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597806#issuecomment-7433292856
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 597806 --tests`
Commit: [`64c2cd2b757ad6792e064366cd404bc9c24eb95a`](https://github.com/NixOS/nixpkgs/commit/64c2cd2b757ad6792e064366cd404bc9c24eb95a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64c2cd2b757ad6792e064366cd404bc9c24eb95a..pull/597806/head))
Merge: [`002a49459ccba4474ea277385e13adb39a4bc659`](https://github.com/NixOS/nixpkgs/commit/002a49459ccba4474ea277385e13adb39a4bc659)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47487749259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6mnkr86a004lwap9zqpypa390wib2593-olivetin-3000.24.0 \
  /nix/store/vf4ad6dln2yb7wrkd1b97jz9giy2w7qn-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/56zisqciw69ik8rfcvmx7jvv14bxk9cg-olivetin-3000.24.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8i3mbm00rghdll07yaffzkafrv0arp0w-olivetin-3000.24.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- olivetin-3k.tests.olivetin
:white_check_mark: 1 package built:

- olivetin-3k

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin
