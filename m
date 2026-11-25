From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.7 -> 1.2.8
Date: Wed, 25 Nov 2026 19:48:54 +0000
Message-ID: <593241.c7172800175@nixpkgs.nixlore.dev>
In-Reply-To: <593241@nixpkgs.nixlore.dev>
References: <593241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593241#issuecomment-7172800175
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 593241 --tests`
Commit: [`a3a170af13695a0c5b828b64ad1b4fa7b5729ff9`](https://github.com/NixOS/nixpkgs/commit/a3a170af13695a0c5b828b64ad1b4fa7b5729ff9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3a170af13695a0c5b828b64ad1b4fa7b5729ff9..pull/593241/head))
Merge: [`c3551828a8f229bf127643ef925c3992f420fc7b`](https://github.com/NixOS/nixpkgs/commit/c3551828a8f229bf127643ef925c3992f420fc7b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45687755308/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p82z7qkjh4af0mgzgjpgkxmkcs35cxfk-du-dust-1.2.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v807n9f6pvrmyn40p676l9mdzndm3jf4-du-dust-1.2.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b9i6n7zs50g4rbvxjbvgj7gf0y9pqdh7-du-dust-1.2.8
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
