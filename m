From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-ci-broker: 0.24.0 -> 0.25.0, radicle-native-ci: 0.11.1 -> 0.12.0
Date: Tue, 20 Jan 2026 09:22:54 +0000
Message-ID: <481893.c3771856020@nixpkgs.nixlore.dev>
In-Reply-To: <481893@nixpkgs.nixlore.dev>
References: <481893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481893#issuecomment-3771856020
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481893 -a nixosTests.radicle-ci-broker`
Commit: [`979c7455f6f29e37cb23bff9a322f54fdeb64ae7`](https://github.com/NixOS/nixpkgs/commit/979c7455f6f29e37cb23bff9a322f54fdeb64ae7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/979c7455f6f29e37cb23bff9a322f54fdeb64ae7..pull/481893/head))
Merge: [`55345d9ed0716af60ed3eead5f884acee2646135`](https://github.com/NixOS/nixpkgs/commit/55345d9ed0716af60ed3eead5f884acee2646135)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21165408225

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481893-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0kanpgnmmlxcbgwalk5d90yw3q71zgkz-vm-test-run-radicle-ci-broker \
  /nix/store/7qp9isi4nr4lk8vmqzspzqz0bcszqmzs-radicle-ci-broker-0.25.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-481893-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ca3nx917m2k2xamhpsky3w359vicq18z-radicle-ci-broker-0.25.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481893-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gnqxvbk3v6pmp4bkc217rm41jg5q4pka-radicle-ci-broker-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-481893-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/54609400g1g7jk0k0bgr8cxwmxy3xf8w-radicle-ci-broker-0.25.0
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
### `x86_64-darwin` (sandbox = relaxed)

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
