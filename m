From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] privatebin: 2.0.6 -> 2.1.0
Date: Sun, 18 Oct 2026 20:03:31 +0000
Message-ID: <575732.c6254508478@nixpkgs.nixlore.dev>
In-Reply-To: <575732@nixpkgs.nixlore.dev>
References: <575732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575732#issuecomment-6254508478
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9d6f106`](https://github.com/Defelo/nixpkgs-review-gha/commit/9d6f106d4d71055be36c9a54bcb9e326e632a931))

Command: `nixpkgs-review pr 575732 --tests`
Commit: [`5e49d012027f381938c2660e2271241cf38061f8`](https://github.com/NixOS/nixpkgs/commit/5e49d012027f381938c2660e2271241cf38061f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e49d012027f381938c2660e2271241cf38061f8..pull/575732/head))
Merge: [`5cf815d74365544756ec48e4e3e0d4f5d79b931e`](https://github.com/NixOS/nixpkgs/commit/5cf815d74365544756ec48e4e3e0d4f5d79b931e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39161119018/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jgjxm8z6chfaxqv7fvdcfbpj8ncpxlcg-vm-test-run-privatebin \
  /nix/store/80q1q1f1kk78jnj3k2sv5iz4lsmizz43-privatebin-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2idkyr8wrppzszlsyd8qhy9hrh8y8jcc-privatebin-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/41a2nn7bai2l6s1ask91w84jz44l1a7w-privatebin-2.1.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- privatebin.tests
:white_check_mark: 1 package built:

- privatebin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- privatebin
:grey_question: 1 package not supported on this runner:

- privatebin.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- privatebin
:grey_question: 1 package not supported on this runner:

- privatebin.tests
