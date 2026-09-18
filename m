From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-artifact: 0.18.0 -> 0.19.0
Date: Fri, 18 Sep 2026 13:58:28 +0000
Message-ID: <564561.c5731054761@nixpkgs.nixlore.dev>
In-Reply-To: <564561@nixpkgs.nixlore.dev>
References: <564561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564561#issuecomment-5731054761
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d82efe8`](https://github.com/Defelo/nixpkgs-review-gha/commit/d82efe87a01d7844431db950d1eb0f2eaa3181d3))

Command: `nixpkgs-review pr 564561 --tests`
Commit: [`c13508fe03e8b7aa9a47d12ae7c14dc1d69a63f4`](https://github.com/NixOS/nixpkgs/commit/c13508fe03e8b7aa9a47d12ae7c14dc1d69a63f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c13508fe03e8b7aa9a47d12ae7c14dc1d69a63f4..pull/564561/head))
Merge: [`818aeb9af7b143424f62659f4aea7aa1082a4d56`](https://github.com/NixOS/nixpkgs/commit/818aeb9af7b143424f62659f4aea7aa1082a4d56)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/35351412686/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h7887wjmc540jv3hns47cgwm29k7y39m-radicle-artifact-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sbqvbiw69b7zcm70q2vll9i5jca930m6-radicle-artifact-0.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8zm08cb3ixjjqmbp7q5kyik0cql9n30i-radicle-artifact-0.19.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
