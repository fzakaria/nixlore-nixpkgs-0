From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.5.1 -> 6.5.2
Date: Wed, 03 Dec 2025 08:07:58 +0000
Message-ID: <467393.c3605573429@nixpkgs.nixlore.dev>
In-Reply-To: <467393@nixpkgs.nixlore.dev>
References: <467393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467393#issuecomment-3605573429
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467393 -a chhoto-url.tests`
Commit: [`3d88f114f63937a1aba262b18cd4f90df99ee850`](https://github.com/NixOS/nixpkgs/commit/3d88f114f63937a1aba262b18cd4f90df99ee850) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d88f114f63937a1aba262b18cd4f90df99ee850..pull/467393/head))
Merge: [`375bee8ecf3b26bed78dbd226da60a5f40fec0d2`](https://github.com/NixOS/nixpkgs/commit/375bee8ecf3b26bed78dbd226da60a5f40fec0d2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19886479223

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467393-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gbsn9c41vpkck6kbys4ryllbsb01532g-chhoto-url-6.5.2 \
  /nix/store/kfbsjrf6v7nfldgl80salwm00wim86jx-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467393-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aiz424fqnhyy408b9nmxl8yf583qdslw-chhoto-url-6.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467393-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mm886c9wvqky18gi6crxzansqzjr374-chhoto-url-6.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467393-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gvbc233bk2vzn0q0fkxafzr9n3hv5js8-chhoto-url-6.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
