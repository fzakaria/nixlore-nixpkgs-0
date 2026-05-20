From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.27.0 -> 0.28.0
Date: Wed, 20 May 2026 17:16:10 +0000
Message-ID: <522291.c4500811221@nixpkgs.nixlore.dev>
In-Reply-To: <522291@nixpkgs.nixlore.dev>
References: <522291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522291#issuecomment-4500811221
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522291](https://github.com/NixOS/nixpkgs/pull/522291)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522291 -a nixosTests.radicle-ci-broker`
Commit: [`ff01707051802a9252ae73d8a38df354919a87ee`](https://github.com/NixOS/nixpkgs/commit/ff01707051802a9252ae73d8a38df354919a87ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff01707051802a9252ae73d8a38df354919a87ee..pull/522291/head))
Merge: [`6cd06e14c225e87298ba983f9b60171437f9f8d1`](https://github.com/NixOS/nixpkgs/commit/6cd06e14c225e87298ba983f9b60171437f9f8d1)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26176041860

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522291-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/aic909f0zgmr4p2hc8sa9j2kxjzc1c01-vm-test-run-radicle-ci-broker \
  /nix/store/w2irqzixs655nq2r52792370f65d66bi-radicle-ci-broker-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522291-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mxrwbp2mryrrfvx5s9igdxgpbfgchmr-radicle-ci-broker-0.28.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522291-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6hab7l0wgsqyrqg4blgdzzjhzk1xh7yy-radicle-ci-broker-0.28.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-ci-broker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
