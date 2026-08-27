From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rad-key: 0.1.1 -> 0.2.0
Date: Thu, 27 Aug 2026 19:36:21 +0000
Message-ID: <557140.c5444286656@nixpkgs.nixlore.dev>
In-Reply-To: <557140@nixpkgs.nixlore.dev>
References: <557140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557140#issuecomment-5444286656
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`68950db`](https://github.com/Defelo/nixpkgs-review-gha/commit/68950db703497056a47fa6b7fd7e54238638ca3f))

Command: `nixpkgs-review pr 557140`
Commit: [`7b7ae20fbf07eb936efb45d3d070243ab8a5cf34`](https://github.com/NixOS/nixpkgs/commit/7b7ae20fbf07eb936efb45d3d070243ab8a5cf34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b7ae20fbf07eb936efb45d3d070243ab8a5cf34..pull/557140/head))
Merge: [`2f86b6095b10cf27aa8d5f5fd0ae1365652782f3`](https://github.com/NixOS/nixpkgs/commit/2f86b6095b10cf27aa8d5f5fd0ae1365652782f3)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33108731292/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9pc017gqar9y4i04h52g2j2i4bn6dpkq-rad-key-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/12wahb9myn81axg65vlykapzqhhmj1aa-rad-key-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wy18bjjymgsrf25iysjb1gb9jljs310g-rad-key-0.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rad-key
