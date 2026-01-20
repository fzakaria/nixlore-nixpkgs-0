From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-ci-broker: 0.24.0 -> 0.25.0, radicle-native-ci: 0.11.1 -> 0.12.0
Date: Tue, 20 Jan 2026 18:26:28 +0000
Message-ID: <482024.c3774337793@nixpkgs.nixlore.dev>
In-Reply-To: <482024@nixpkgs.nixlore.dev>
References: <482024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482024#issuecomment-3774337793
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482024 -a nixosTests.radicle-ci-broker`
Commit: [`5a448914366b5cf78d401049e64eeefe56064d7a`](https://github.com/NixOS/nixpkgs/commit/5a448914366b5cf78d401049e64eeefe56064d7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a448914366b5cf78d401049e64eeefe56064d7a..pull/482024/head))
Merge: [`d3f6c85dbf5769590cda37dd0360808dc22f70f3`](https://github.com/NixOS/nixpkgs/commit/d3f6c85dbf5769590cda37dd0360808dc22f70f3)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21182054017

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482024-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gychpzb8jd44mz013bqnnyb3c7m7ia1b-vm-test-run-radicle-ci-broker \
  /nix/store/jlmnq1c379ggppbfznlrgj8vdmmljizr-radicle-ci-broker-0.25.0 \
  /nix/store/583a5di5r0bh7pyml35cvyilw9fycbyr-radicle-native-ci-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482024-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mfvs7bzf83mf9mldym9sazffxv2m8vb1-radicle-ci-broker-0.25.0 \
  /nix/store/avbn5s1pd2zdf9mv1wwyjzmpk2iy9p1p-radicle-native-ci-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482024-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x860kh6my64wxsfj15x9dl0sdik722fc-radicle-ci-broker-0.25.0 \
  /nix/store/dfpqb8vyzagn78908y4p41xz5x38piq1-radicle-native-ci-0.12.0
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
