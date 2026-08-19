From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.4 -> 1.2.5
Date: Wed, 19 Aug 2026 22:11:57 +0000
Message-ID: <554451.c5348627441@nixpkgs.nixlore.dev>
In-Reply-To: <554451@nixpkgs.nixlore.dev>
References: <554451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554451#issuecomment-5348627441
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bd2d06d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bd2d06d78f6a1790856113f9a3b93cb76e39dc76))

Command: `nixpkgs-review pr 554451`
Commit: [`31d2f5f17f36bfadc93c39607933b31b5f4ebb95`](https://github.com/NixOS/nixpkgs/commit/31d2f5f17f36bfadc93c39607933b31b5f4ebb95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31d2f5f17f36bfadc93c39607933b31b5f4ebb95..pull/554451/head))
Merge: [`0a6e419c0d03325518b278656197399595a1ce22`](https://github.com/NixOS/nixpkgs/commit/0a6e419c0d03325518b278656197399595a1ce22)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/32307044235/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ppyvjmnq23jzj04i36zx42c5pi7n8id0-du-dust-1.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gx0gsqks4mgrcimpi07m2aqf2wmw4gaz-du-dust-1.2.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1pxirdn1xqzqqdscqq0cbzkc74c9xhkb-du-dust-1.2.5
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
