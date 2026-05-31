From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flap-alerted: init at 4.5.0; nixos/flap-alerted: init module
Date: Sun, 31 May 2026 22:22:08 +0000
Message-ID: <524652.c4588275310@nixpkgs.nixlore.dev>
In-Reply-To: <524652@nixpkgs.nixlore.dev>
References: <524652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524652#issuecomment-4588275310
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1259538`](https://github.com/Defelo/nixpkgs-review-gha/commit/12595388dcabe51a63db45ed0c7c31cbc85901dc))

Command: `nixpkgs-review pr 524652 -a flap-alerted.tests`
Commit: [`d08ca95d4d96becd77bb6f38f3e20b0ef118a3b8`](https://github.com/NixOS/nixpkgs/commit/d08ca95d4d96becd77bb6f38f3e20b0ef118a3b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d08ca95d4d96becd77bb6f38f3e20b0ef118a3b8..pull/524652/head))
Merge: [`d0d89b735216ae0ba0864f60f3b38d3df62b561c`](https://github.com/NixOS/nixpkgs/commit/d0d89b735216ae0ba0864f60f3b38d3df62b561c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26726051288

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qid9c8nvw6m9sa3jasqqaxgkc7qddpbl-flap-alerted-4.5.0 \
  /nix/store/8jy4h98zc5qwg3dwp0zfsyw2bhdv2wc5-vm-test-run-flap-alerted
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/id1j9x0qsixan4fxasfs6kqav4i4bw0l-flap-alerted-4.5.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5dqqh7jby1nm67v5rwcdmi7vx5ywdx1s-flap-alerted-4.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sx0rvnqsiskw00n483r01j0zdq3jyclv-flap-alerted-4.5.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- flap-alerted
- flap-alerted.tests.flap-alerted

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flap-alerted

  :grey_question: 1 package not supported on this runner:

- flap-alerted.tests.flap-alerted
