From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-native-ci: 0.13.0 -> 0.14.0
Date: Mon, 30 Mar 2026 11:06:40 +0000
Message-ID: <504895.c4154152897@nixpkgs.nixlore.dev>
In-Reply-To: <504895@nixpkgs.nixlore.dev>
References: <504895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504895#issuecomment-4154152897
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504895 -a nixosTests.radicle-ci-broker`
Commit: [`4f1680d4019d8f112bf1727ec335005cbe285c33`](https://github.com/NixOS/nixpkgs/commit/4f1680d4019d8f112bf1727ec335005cbe285c33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f1680d4019d8f112bf1727ec335005cbe285c33..pull/504895/head))
Merge: [`9ab23a464481b8738afee3e6390802e5a78ce14d`](https://github.com/NixOS/nixpkgs/commit/9ab23a464481b8738afee3e6390802e5a78ce14d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23741189961

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504895-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fwc4h7h7p1z2sfxf5z1hvy69pjfls5pl-vm-test-run-radicle-ci-broker \
  /nix/store/scah23g19j23sx1qibriq5j377brksqj-radicle-native-ci-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-native-ci
