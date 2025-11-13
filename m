From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] radicle-ci-broker: 0.21.0 -> 0.22.0
Date: Thu, 13 Nov 2025 14:16:36 +0000
Message-ID: <461254.c3528034059@nixpkgs.nixlore.dev>
In-Reply-To: <461254@nixpkgs.nixlore.dev>
References: <461254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461254#issuecomment-3528034059
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461254 -a nixosTests.radicle-ci-broker`
Commit: [`1dbdd47827657528a226f67acd28e14e4b9e7603`](https://github.com/NixOS/nixpkgs/commit/1dbdd47827657528a226f67acd28e14e4b9e7603) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1dbdd47827657528a226f67acd28e14e4b9e7603..pull/461254/head))
Merge: [`4ca5ae7648061e4d147a7b4b584c3cd0235304b1`](https://github.com/NixOS/nixpkgs/commit/4ca5ae7648061e4d147a7b4b584c3cd0235304b1)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19333977325

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461254-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6z50ppcw8r1hkzljy8n96izqk8z0gry2-vm-test-run-radicle-ci-broker \
  /nix/store/mxijwy1h7qa8pfd73lq8rwl6c53wnvcp-radicle-ci-broker-0.22.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461254-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8a406n084anvq77jdd0v2c4d87110h8a-radicle-ci-broker-0.22.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461254-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4q8d3ijyyf49r4zh7cz7a66126l7ws2w-radicle-ci-broker-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461254-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9r2a3l289pb3dfi1np11dnriy9z5wzqr-radicle-ci-broker-0.22.0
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
