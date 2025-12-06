From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] smtp4dev: 3.10.3 -> 3.11.0
Date: Sat, 06 Dec 2025 18:34:56 +0000
Message-ID: <468488.c3620880528@nixpkgs.nixlore.dev>
In-Reply-To: <468488@nixpkgs.nixlore.dev>
References: <468488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468488#issuecomment-3620880528
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468488`
Commit: [`f3b25c477e6c8abe1f447fd41ca3b8ded98129a1`](https://github.com/NixOS/nixpkgs/commit/f3b25c477e6c8abe1f447fd41ca3b8ded98129a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3b25c477e6c8abe1f447fd41ca3b8ded98129a1..pull/468488/head))
Merge: [`9a3f645b792e53225bcf8172944fcf812b94a9a9`](https://github.com/NixOS/nixpkgs/commit/9a3f645b792e53225bcf8172944fcf812b94a9a9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19992535378

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468488-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b9xzfwd452dzklsmpsbxi7mk94z630xb-smtp4dev-3.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468488-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5gpwdi597g4zkibxajv1mjfv6xrqciha-smtp4dev-3.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468488-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1a9s5m8ajjq1bfgx7v6pxn1v9z4cv30z-smtp4dev-3.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
