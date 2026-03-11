From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lakefs: init at 1.79.0
Date: Wed, 11 Mar 2026 15:46:01 +0000
Message-ID: <493539.c4040159287@nixpkgs.nixlore.dev>
In-Reply-To: <493539@nixpkgs.nixlore.dev>
References: <493539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493539#issuecomment-4040159287
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493539`
Commit: [`85744ca11da6366062eded33b106160ac326f829`](https://github.com/NixOS/nixpkgs/commit/85744ca11da6366062eded33b106160ac326f829) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85744ca11da6366062eded33b106160ac326f829..pull/493539/head))
Merge: [`7d045cb35579536260820790b74dcb93b1d29881`](https://github.com/NixOS/nixpkgs/commit/7d045cb35579536260820790b74dcb93b1d29881)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22960978386

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493539-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cnja8khd0525c1hczf8b6yx1pm1f6fil-lakefs-1.79.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493539-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ddqpvsky2pwb659014rffp1bbvzw1sg5-lakefs-1.79.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493539-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2p47lymisq4684a4anwf4smrdaz3zm9d-lakefs-1.79.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lakefs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lakefs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lakefs
