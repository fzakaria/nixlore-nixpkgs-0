From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-native-ci: 0.13.0 -> 0.14.0
Date: Mon, 30 Mar 2026 11:44:30 +0000
Message-ID: <504962.c4154409856@nixpkgs.nixlore.dev>
In-Reply-To: <504962@nixpkgs.nixlore.dev>
References: <504962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504962#issuecomment-4154409856
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504962 -a nixosTests.radicle-ci-broker`
Commit: [`e31989345293e35175ecd4646ebc468e5042ec85`](https://github.com/NixOS/nixpkgs/commit/e31989345293e35175ecd4646ebc468e5042ec85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e31989345293e35175ecd4646ebc468e5042ec85..pull/504962/head))
Merge: [`9276d3f109fab3477e1fbb45c2343890d3f24449`](https://github.com/NixOS/nixpkgs/commit/9276d3f109fab3477e1fbb45c2343890d3f24449)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23742603118

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504962-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q1w208zszc88r8lpqkm75vgnd0hv2n6d-vm-test-run-radicle-ci-broker \
  /nix/store/04rcn78dhg5pk34g3jid4wigch87zyj8-radicle-native-ci-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-native-ci
