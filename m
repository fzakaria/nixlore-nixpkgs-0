From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.24.0 -> 0.25.0
Date: Thu, 23 Apr 2026 14:56:51 +0000
Message-ID: <512795.c4305446434@nixpkgs.nixlore.dev>
In-Reply-To: <512795@nixpkgs.nixlore.dev>
References: <512795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512795#issuecomment-4305446434
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512795 -a radicle-httpd.tests`
Commit: [`1963376e688115a5564d09a1ac2f605274f4b0a5`](https://github.com/NixOS/nixpkgs/commit/1963376e688115a5564d09a1ac2f605274f4b0a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1963376e688115a5564d09a1ac2f605274f4b0a5..pull/512795/head))
Merge: [`7cd04dfe5ddfc6961a0406b5e95c5aab84c00357`](https://github.com/NixOS/nixpkgs/commit/7cd04dfe5ddfc6961a0406b5e95c5aab84c00357)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24841199727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512795-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g2ca6jj4bnza8616m6j1fbj77sz7hcwi-radicle-explorer-0.25.0 \
  /nix/store/gq4iyaaij7f4w6p1vgpvzrvh1qcaq05p-radicle-httpd-0.25.0 \
  /nix/store/fxa4z1dpvvx8ard74zy14gr835q76x0b-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512795-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ay4zrnkqjy6abwjnryb2xdqp3ga55i0g-radicle-explorer-0.25.0 \
  /nix/store/c7qvd53bkwsl4zlv8m82il0jr8h4jz3j-radicle-httpd-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512795-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g569mbhprdmmq432aphy8fvixdsfmvr9-radicle-explorer-0.25.0 \
  /nix/store/dxgvhvsf7cbaz5qyzpkbrsn6169ykwdl-radicle-httpd-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle
