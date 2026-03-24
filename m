From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-ci-broker: 0.26.0 -> 0.27.0
Date: Tue, 24 Mar 2026 11:45:07 +0000
Message-ID: <503008.c4117537372@nixpkgs.nixlore.dev>
In-Reply-To: <503008@nixpkgs.nixlore.dev>
References: <503008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503008#issuecomment-4117537372
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503008 -a nixosTests.radicle-ci-broker`
Commit: [`3cbf9ef7b65b59a57faed8dc916fe7a8c5b503fa`](https://github.com/NixOS/nixpkgs/commit/3cbf9ef7b65b59a57faed8dc916fe7a8c5b503fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cbf9ef7b65b59a57faed8dc916fe7a8c5b503fa..pull/503008/head))
Merge: [`ab66c48402888ec37e9d39a542673b19ea358d55`](https://github.com/NixOS/nixpkgs/commit/ab66c48402888ec37e9d39a542673b19ea358d55)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23487154533

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503008-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0xqsmhnfa12h386vdgr22ig7p6prcdnn-vm-test-run-radicle-ci-broker \
  /nix/store/b27x68p3mnibmk6jg41wkbwmb0m28bd3-radicle-ci-broker-0.27.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503008-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7mq790r1rq2hmkxvgwzmbk4fihnvi6dr-radicle-ci-broker-0.27.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503008-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2bk7mfhymdyj5rc6m97wdrv6vjg6ibka-radicle-ci-broker-0.27.0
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
