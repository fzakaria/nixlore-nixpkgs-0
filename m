From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.6 -> 1.2.7
Date: Mon, 02 Nov 2026 14:36:51 +0000
Message-ID: <582070.c6579853730@nixpkgs.nixlore.dev>
In-Reply-To: <582070@nixpkgs.nixlore.dev>
References: <582070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582070#issuecomment-6579853730
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 582070 --tests`
Commit: [`ecf4d85b34ad89c0bd277b3f6a2544b6cf6d339e`](https://github.com/NixOS/nixpkgs/commit/ecf4d85b34ad89c0bd277b3f6a2544b6cf6d339e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecf4d85b34ad89c0bd277b3f6a2544b6cf6d339e..pull/582070/head))
Merge: [`3290620f4f51575d75ca37c180fa61fbab13159b`](https://github.com/NixOS/nixpkgs/commit/3290620f4f51575d75ca37c180fa61fbab13159b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41462217967/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2npdfpfvsld4vcz11zqybr9k5ni3k38m-du-dust-1.2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b9ward4526whw1hbcrj0ks9ykjc3klp7-du-dust-1.2.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sm0rpl364kl0f86pbk5bpzwfyzqhczzg-du-dust-1.2.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dust

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dust
