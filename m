From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.1.5 -> 7.2.1
Date: Fri, 05 Jun 2026 23:27:21 +0000
Message-ID: <528616.c4636361722@nixpkgs.nixlore.dev>
In-Reply-To: <528616@nixpkgs.nixlore.dev>
References: <528616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528616#issuecomment-4636361722
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`55b46ce`](https://github.com/Defelo/nixpkgs-review-gha/commit/55b46ce6ad3e77e3f6fcbcc5b6c51ded6ecd144c))

Command: `nixpkgs-review pr 528616 -a chhoto-url.tests`
Commit: [`1c791e2b49cd108df11b2be4a3f9b09346cf448c`](https://github.com/NixOS/nixpkgs/commit/1c791e2b49cd108df11b2be4a3f9b09346cf448c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c791e2b49cd108df11b2be4a3f9b09346cf448c..pull/528616/head))
Merge: [`6b3a3f8d7e2b9dc5ce4a0c91aa04602123585f7a`](https://github.com/NixOS/nixpkgs/commit/6b3a3f8d7e2b9dc5ce4a0c91aa04602123585f7a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27045245626

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j8x6gnlgk36qgpi7mlwvs0c9vw5hap4s-vm-test-run-chhoto-url \
  /nix/store/2mj8k92k5da25h8dxmbavcqrzj94f5gi-chhoto-url-7.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l2fy2q5ybg5ycyghiqyz8bx2d0lbkbv4-chhoto-url-7.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yr7rjhryxf55gjsyxwswv182n41b3wig-chhoto-url-7.2.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
