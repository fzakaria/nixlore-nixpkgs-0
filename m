From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-ci-broker: 0.24.0 -> 0.25.0, radicle-native-ci: 0.11.1 -> 0.12.0
Date: Tue, 20 Jan 2026 17:39:54 +0000
Message-ID: <481893.c3774147137@nixpkgs.nixlore.dev>
In-Reply-To: <481893@nixpkgs.nixlore.dev>
References: <481893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481893#issuecomment-3774147137
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481893 -a nixosTests.radicle-ci-broker`
Commit: [`3918e6059139ab2be564f7c45b29afaf20aa6868`](https://github.com/NixOS/nixpkgs/commit/3918e6059139ab2be564f7c45b29afaf20aa6868) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3918e6059139ab2be564f7c45b29afaf20aa6868..pull/481893/head))
Merge: [`63112ffd835c58e74594628e8edc0ce1ef0b35c9`](https://github.com/NixOS/nixpkgs/commit/63112ffd835c58e74594628e8edc0ce1ef0b35c9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21180613337

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481893-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5szilfsjbd438m8y3cis72gnnimcv070-vm-test-run-radicle-ci-broker \
  /nix/store/7qp9isi4nr4lk8vmqzspzqz0bcszqmzs-radicle-ci-broker-0.25.0 \
  /nix/store/2inq5kwzhvbs8z78awfpqdy9wib6wq9i-radicle-native-ci-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481893-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ca3nx917m2k2xamhpsky3w359vicq18z-radicle-ci-broker-0.25.0 \
  /nix/store/jpbai1b3wiw3zl019h2awnkh80a8h6cv-radicle-native-ci-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481893-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gnqxvbk3v6pmp4bkc217rm41jg5q4pka-radicle-ci-broker-0.25.0 \
  /nix/store/3jnjv3kkb4hbn5fcnzakjzcas48p6d5c-radicle-native-ci-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481893-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/54609400g1g7jk0k0bgr8cxwmxy3xf8w-radicle-ci-broker-0.25.0 \
  /nix/store/mk737pi24i8v5jjdvdlpclakdz4yn3d2-radicle-native-ci-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
