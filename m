From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.5 -> 1.2.6
Date: Thu, 17 Sep 2026 09:32:21 +0000
Message-ID: <564078.c5712146345@nixpkgs.nixlore.dev>
In-Reply-To: <564078@nixpkgs.nixlore.dev>
References: <564078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564078#issuecomment-5712146345
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b3ab516`](https://github.com/Defelo/nixpkgs-review-gha/commit/b3ab5166bda8a93606af401af6df33c2afd3e392))

Command: `nixpkgs-review pr 564078 --tests`
Commit: [`6b2341231784b39fd8bbaa6e8f951186d4099c2d`](https://github.com/NixOS/nixpkgs/commit/6b2341231784b39fd8bbaa6e8f951186d4099c2d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b2341231784b39fd8bbaa6e8f951186d4099c2d..pull/564078/head))
Merge: [`e6ebe480651864436e96111336bb4aa615a20aaa`](https://github.com/NixOS/nixpkgs/commit/e6ebe480651864436e96111336bb4aa615a20aaa)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/35205187917/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g3k9hplwyvlykzqvxlyh535cxn213myi-du-dust-1.2.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7n6rr4pnkfx220z18zyycvjsa1qwgmq6-du-dust-1.2.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h9qaxdbw4kp4nppwbrc5pi4nbnkrw4fs-du-dust-1.2.6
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
