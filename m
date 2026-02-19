From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: init at 1.7.0-rc.1
Date: Thu, 19 Feb 2026 23:16:27 +0000
Message-ID: <492290.c3930678078@nixpkgs.nixlore.dev>
In-Reply-To: <492290@nixpkgs.nixlore.dev>
References: <492290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492290#issuecomment-3930678078
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492290 -a radicle-node-unstable.tests`
Commit: [`f65bc5bb4d0ba5a28dd02d45562198c4b9a10728`](https://github.com/NixOS/nixpkgs/commit/f65bc5bb4d0ba5a28dd02d45562198c4b9a10728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f65bc5bb4d0ba5a28dd02d45562198c4b9a10728..pull/492290/head))
Merge: [`43757cb32954b87eaf5f048ad2f254accc9cbeda`](https://github.com/NixOS/nixpkgs/commit/43757cb32954b87eaf5f048ad2f254accc9cbeda)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22203626698

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lllwlp2v21rhw3kzcn6pfsi4c32lmznd-radicle-node-1.7.0-rc.0 \
  /nix/store/3yjgsfpgvdwrga5ricbxkhs2d7z7bpk7-radicle-node-basic-test \
  /nix/store/zp35ns55i2ahf27ksr35vnhi42q6j41v-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zjcq3irgn74k0hdhc3vi3fjwc3mgg7rd-radicle-node-1.7.0-rc.0 \
  /nix/store/5x9ipyfch13iyy3lqk0l5vxlwnajvim4-radicle-node-basic-test
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 1 package not supported by the current system:

- radicle-node-unstable.tests.nixos-run
