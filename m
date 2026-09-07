From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.31.0 -> 0.32.1
Date: Mon, 07 Sep 2026 18:31:00 +0000
Message-ID: <560933.c5574449643@nixpkgs.nixlore.dev>
In-Reply-To: <560933@nixpkgs.nixlore.dev>
References: <560933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560933#issuecomment-5574449643
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 560933 -a radicle-ci-broker.tests`
Commit: [`354cf73bf7b6b0806eaf1e52cbddddf03bd854fa`](https://github.com/NixOS/nixpkgs/commit/354cf73bf7b6b0806eaf1e52cbddddf03bd854fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/354cf73bf7b6b0806eaf1e52cbddddf03bd854fa..pull/560933/head))
Merge: [`2958e0ef7e7b73f9daa4e4eb657db964e80099bb`](https://github.com/NixOS/nixpkgs/commit/2958e0ef7e7b73f9daa4e4eb657db964e80099bb)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34148617831/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8iifz01dbssp4di03zpvaqm8p072qznd-radicle-ci-broker-0.32.1 \
  /nix/store/q8knigwpwxzk6zhaz0q4m9yjd5j3lmha-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i9hcw29aw656kpmh692ihsx2ski48f3z-radicle-ci-broker-0.32.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b95knvj55nffy9mh42a7fa9r5mw3fbal-radicle-ci-broker-0.32.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-ci-broker.tests.radicle-ci-broker

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-ci-broker
:grey_question: 1 package not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-ci-broker
:grey_question: 1 package not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
