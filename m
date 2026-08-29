From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: init at 0-unstable-2026-09-25
Date: Sat, 29 Aug 2026 01:11:09 +0000
Message-ID: <530840.c5459400098@nixpkgs.nixlore.dev>
In-Reply-To: <530840@nixpkgs.nixlore.dev>
References: <530840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530840#issuecomment-5459400098
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 530840`
Commit: [`3f5f7c01294778eda7521459507d901e19b7a8c7`](https://github.com/NixOS/nixpkgs/commit/3f5f7c01294778eda7521459507d901e19b7a8c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f5f7c01294778eda7521459507d901e19b7a8c7..pull/530840/head))
Merge: [`993346c776aa602d7b2b31775050459bf1fc60c9`](https://github.com/NixOS/nixpkgs/commit/993346c776aa602d7b2b31775050459bf1fc60c9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33225336613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/64cdzafv0j4w201cygvfghhlaqznwk1x-mastodon-4.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cz1ch086cmpf6b4b5w9vk7b61lan5h2a-mastodon-4.6.6
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- chuckya
:white_check_mark: 1 package built:

- mastodon

---
### `aarch64-linux`
:x: 1 package failed to build:

- chuckya
:white_check_mark: 1 package built:

- mastodon
