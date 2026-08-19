From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] whoami: 1.11.0 -> 1.12.0
Date: Wed, 19 Aug 2026 14:27:58 +0000
Message-ID: <554320.c5343552292@nixpkgs.nixlore.dev>
In-Reply-To: <554320@nixpkgs.nixlore.dev>
References: <554320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554320#issuecomment-5343552292
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bd2d06d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bd2d06d78f6a1790856113f9a3b93cb76e39dc76))

Command: `nixpkgs-review pr 554320 -a whoami.tests`
Commit: [`677a0b8d6a9b5757321e5e2e0fbce550ed02a22d`](https://github.com/NixOS/nixpkgs/commit/677a0b8d6a9b5757321e5e2e0fbce550ed02a22d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/677a0b8d6a9b5757321e5e2e0fbce550ed02a22d..pull/554320/head))
Merge: [`bb76b87043da30802e5a077f9baca460a61b4302`](https://github.com/NixOS/nixpkgs/commit/bb76b87043da30802e5a077f9baca460a61b4302)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/32263652596/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mwkmhv05vj8yma49k3yknyhbvdgxp6wl-vm-test-run-echoip \
  /nix/store/04z32jbp21hs44jgg4w0d8gvr81ql1i2-whoami-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dwj1c8jzrhg09l0d24jj087fy402ln48-whoami-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rjzzrgp51zsxi2qvmcx6q7frpf38xnlz-whoami-1.12.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- whoami
- whoami.tests.whoami

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- whoami
:grey_question: 1 package not supported on this runner:

- whoami.tests.whoami

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- whoami
:grey_question: 1 package not supported on this runner:

- whoami.tests.whoami
