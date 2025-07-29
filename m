From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] psitransfer: 2.2.0 -> 2.3.0, add updateScript, modernize
Date: Tue, 29 Jul 2025 00:39:59 +0000
Message-ID: <429226.c3130213190@nixpkgs.nixlore.dev>
In-Reply-To: <429226@nixpkgs.nixlore.dev>
References: <429226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429226#issuecomment-3130213190
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429226`
Commit: [`61a2aa95f771d7b01ddc1c38a9910bdd5771845a`](https://github.com/NixOS/nixpkgs/commit/61a2aa95f771d7b01ddc1c38a9910bdd5771845a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61a2aa95f771d7b01ddc1c38a9910bdd5771845a..pull/429226/head))
Merge: [`6c0ccbf4a3b310fcfc938f20193f84d4c2fd9924`](https://github.com/NixOS/nixpkgs/commit/6c0ccbf4a3b310fcfc938f20193f84d4c2fd9924)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16583443164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429226-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ibrw7avlg6js2m0rbi6i08h2yzql36sw-psitransfer-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429226-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z34rac92qnlkj0bhladv7y2cgvhpbrq3-psitransfer-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429226-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fnn1mcjyfw8lh1yhr47mpqrm60qj8r35-psitransfer-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- psitransfer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- psitransfer

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- psitransfer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- psitransfer
