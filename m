From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle-ci-broker: load private key from radicle-node service
Date: Tue, 24 Mar 2026 09:37:08 +0000
Message-ID: <502978.c4116725352@nixpkgs.nixlore.dev>
In-Reply-To: <502978@nixpkgs.nixlore.dev>
References: <502978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502978#issuecomment-4116725352
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502978 -p nixosTests.radicle-ci-broker`
Commit: [`a76fb62b56901021617972f49d828256b0b2e5c4`](https://github.com/NixOS/nixpkgs/commit/a76fb62b56901021617972f49d828256b0b2e5c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a76fb62b56901021617972f49d828256b0b2e5c4..pull/502978/head))
Merge: [`e1adc098af0f689705d08b0e8879957ef4c002ea`](https://github.com/NixOS/nixpkgs/commit/e1adc098af0f689705d08b0e8879957ef4c002ea)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23482561712

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502978-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fywrwz714xfs7ws7wxmbhns7py8c8rry-vm-test-run-radicle-ci-broker
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker
