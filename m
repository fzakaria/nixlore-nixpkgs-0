From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-ci-broker: 0.27.0 -> 0.28.0
Date: Wed, 20 May 2026 18:08:37 +0000
Message-ID: <522305.c4501227579@nixpkgs.nixlore.dev>
In-Reply-To: <522305@nixpkgs.nixlore.dev>
References: <522305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522305#issuecomment-4501227579
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522305](https://github.com/NixOS/nixpkgs/pull/522305)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522305 -a nixosTests.radicle-ci-broker`
Commit: [`bfbdb8ae3f85ffdd6cb439e984001c3f63aaa2bc`](https://github.com/NixOS/nixpkgs/commit/bfbdb8ae3f85ffdd6cb439e984001c3f63aaa2bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bfbdb8ae3f85ffdd6cb439e984001c3f63aaa2bc..pull/522305/head))
Merge: [`4463507b90c1a3d4f50f8185f6f14e97229fc53f`](https://github.com/NixOS/nixpkgs/commit/4463507b90c1a3d4f50f8185f6f14e97229fc53f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26178708469

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522305-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mhsxqhg71dq62ccfw5cwkcdixg0z22xr-vm-test-run-radicle-ci-broker \
  /nix/store/fv7iz5w2ssl7dgj2qn5hspdqpcaz2q5a-radicle-ci-broker-0.28.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522305-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jayv6v0pwbc8yr8zllnfdyjzi7w9biin-radicle-ci-broker-0.28.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522305-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5vfxx7l7qfrfg4dhcq3f9c7rp572xdcy-radicle-ci-broker-0.28.0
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
