From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renameutils: fix build with gcc 15
Date: Fri, 02 Jan 2026 16:46:21 +0000
Message-ID: <476273.c3705758032@nixpkgs.nixlore.dev>
In-Reply-To: <476273@nixpkgs.nixlore.dev>
References: <476273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476273#issuecomment-3705758032
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476273`
Commit: [`6a44c3361c681ce1376f22e39dd8909c0666ce7f`](https://github.com/NixOS/nixpkgs/commit/6a44c3361c681ce1376f22e39dd8909c0666ce7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a44c3361c681ce1376f22e39dd8909c0666ce7f..pull/476273/head))
Merge: [`badd4108a4253c2d4fa0c049ef8deded68049c65`](https://github.com/NixOS/nixpkgs/commit/badd4108a4253c2d4fa0c049ef8deded68049c65)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20661882368

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476273-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/18x5iz2pc6md5ya8izhg3bqp5nlcai6c-renameutils-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476273-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j0kskk4m085wirr2hashkik0ac3qd6sz-renameutils-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476273-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yjh883k6a9fjvnlrmp1a5y6xxbk0izpf-renameutils-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476273-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jqcbnn79nisjy4n6qrm240z3ql4zpjf0-renameutils-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- renameutils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- renameutils

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- renameutils

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- renameutils
