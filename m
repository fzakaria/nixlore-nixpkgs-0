From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glance: 0.8.5 -> 0.8.6
Date: Sat, 26 Sep 2026 09:49:50 +0000
Message-ID: <566169.c5845216771@nixpkgs.nixlore.dev>
In-Reply-To: <566169@nixpkgs.nixlore.dev>
References: <566169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566169#issuecomment-5845216771
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5c597c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/5c597c3fb2ff08c213fcc843bf8f3cc9a0e9b5fc))

Command: `nixpkgs-review pr 566169 --tests`
Commit: [`ad7715ec8e735d91678dacfdcce7aa4110d62fe4`](https://github.com/NixOS/nixpkgs/commit/ad7715ec8e735d91678dacfdcce7aa4110d62fe4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad7715ec8e735d91678dacfdcce7aa4110d62fe4..pull/566169/head))
Merge: [`c08fabc822058c848d6da748428699a13a563713`](https://github.com/NixOS/nixpkgs/commit/c08fabc822058c848d6da748428699a13a563713)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36233652457/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6kh661z369blify15yd6pjq9kvridm06-vm-test-run-glance \
  /nix/store/rgilf5j9rkzryzkxqj4b87l1kfj2j7kr-glance-0.8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/varz6s4i7ffq7xlih39cb73d9dbr4bvk-glance-0.8.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ca29idisyax0z2bcfgx6a55jck9906vz-glance-0.8.6
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- glance.tests.service
:white_check_mark: 1 package built:

- glance

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glance
:grey_question: 1 package not supported on this runner:

- glance.tests.service

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- glance
:grey_question: 1 package not supported on this runner:

- glance.tests.service
