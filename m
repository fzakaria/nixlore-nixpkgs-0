From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] taplo: use native-tls to trust the system CA store
Date: Fri, 30 Oct 2026 15:23:38 +0000
Message-ID: <581010.c6526392247@nixpkgs.nixlore.dev>
In-Reply-To: <581010@nixpkgs.nixlore.dev>
References: <581010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581010#issuecomment-6526392247
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6212f83`](https://github.com/Defelo/nixpkgs-review-gha/commit/6212f835e1fb85f049f2002315356c5bc33fc756))

Command: `nixpkgs-review pr 581010 --tests --skip-package servo`
Commit: [`ae4c3e8dcb4d86d5b100a4c8263978b6e47afef4`](https://github.com/NixOS/nixpkgs/commit/ae4c3e8dcb4d86d5b100a4c8263978b6e47afef4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae4c3e8dcb4d86d5b100a4c8263978b6e47afef4..pull/581010/head))
Merge: [`913fa6e0bb84ddf22076928d37452fbd5a0ebffe`](https://github.com/NixOS/nixpkgs/commit/913fa6e0bb84ddf22076928d37452fbd5a0ebffe)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41078823781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qswrdz100fgnbal5zdvi9b594dz6x844-taplo-toml-test \
  /nix/store/8r2v8br55dn9v4205h34pdwn1y52v715-taplo-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l825cb44cpa4ny65832riwjkxh2q4jvg-taplo-toml-test \
  /nix/store/188686cc0256kwvp1cdvv1gj46mfazvp-taplo-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k5qpqx6iqw6shjl6imxg1dmvjxgv4x3h-taplo-0.10.0 \
  /nix/store/g45j7gqgvc8acq6jdpv2hq3viajx2wc0-taplo-toml-test
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- taplo.tests.toml-test
:white_check_mark: 1 package built:

- taplo

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- taplo.tests.toml-test
:white_check_mark: 1 package built:

- taplo

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- taplo.tests.toml-test
:white_check_mark: 1 package built:

- taplo
