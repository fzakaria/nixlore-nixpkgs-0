From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: 7.5.1 -> 7.5.5
Date: Tue, 15 Sep 2026 07:30:05 +0000
Message-ID: <563465.c5676462622@nixpkgs.nixlore.dev>
In-Reply-To: <563465@nixpkgs.nixlore.dev>
References: <563465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563465#issuecomment-5676462622
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b3ab516`](https://github.com/Defelo/nixpkgs-review-gha/commit/b3ab5166bda8a93606af401af6df33c2afd3e392))

Command: `nixpkgs-review pr 563465 --tests`
Commit: [`16a9eed33f712c570f3ae8389fe96d124419b9fb`](https://github.com/NixOS/nixpkgs/commit/16a9eed33f712c570f3ae8389fe96d124419b9fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16a9eed33f712c570f3ae8389fe96d124419b9fb..pull/563465/head))
Merge: [`15b5cf2d087c78e2bb2c4c44941049048c266127`](https://github.com/NixOS/nixpkgs/commit/15b5cf2d087c78e2bb2c4c44941049048c266127)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34941022229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sb9b4scm37p97ich6ppb7wzv94ylws7d-vm-test-run-chhoto-url \
  /nix/store/dq0p1lzkk4b8kv3p93vc7kl2cv28mniq-chhoto-url-7.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vjpkfwjvsd6s9fqhv80x7pisdwbjwagv-chhoto-url-7.5.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g1jbb79vi88lzh1wlqx64hf7cp5vw38d-chhoto-url-7.5.5
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- chhoto-url.tests.chhoto-url
:white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
