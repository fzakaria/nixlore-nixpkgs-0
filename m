From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.24.0 -> 1.25.0
Date: Sun, 22 Feb 2026 14:41:40 +0000
Message-ID: <492966.c3941085966@nixpkgs.nixlore.dev>
In-Reply-To: <492966@nixpkgs.nixlore.dev>
References: <492966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492966#issuecomment-3941085966
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492966 -a anubis.tests`
Commit: [`2c065cfabbb7cd6707b23fa17f1af87640830986`](https://github.com/NixOS/nixpkgs/commit/2c065cfabbb7cd6707b23fa17f1af87640830986) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c065cfabbb7cd6707b23fa17f1af87640830986..pull/492966/head))
Merge: [`2b64cd304c859e6743006ad3661d0198b5fdc188`](https://github.com/NixOS/nixpkgs/commit/2b64cd304c859e6743006ad3661d0198b5fdc188)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22279089862

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492966-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dqyyhazmhskkppin0mvz5fssqg4w9c2d-anubis-1.25.0 \
  /nix/store/bxchql8z0jydp3wfl4y7m4awwmbp2ckh-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492966-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x9ymwg7qdkzv4gzs2f4cydkcjq8qahh0-anubis-1.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492966-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/41nc75wlmy6d9fbljq6vwqj22a4l782g-anubis-1.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
