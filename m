From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] go-httpbin: 2.22.1 -> 2.23.0
Date: Thu, 04 Jun 2026 16:33:00 +0000
Message-ID: <528022.c4624169844@nixpkgs.nixlore.dev>
In-Reply-To: <528022@nixpkgs.nixlore.dev>
References: <528022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528022#issuecomment-4624169844
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a8572c5`](https://github.com/Defelo/nixpkgs-review-gha/commit/a8572c502cb0d32335effbae44959acb71c3868b))

Command: `nixpkgs-review pr 528022 -a go-httpbin.tests`
Commit: [`35e137381f4453691733f226037e37013ddea4f0`](https://github.com/NixOS/nixpkgs/commit/35e137381f4453691733f226037e37013ddea4f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35e137381f4453691733f226037e37013ddea4f0..pull/528022/head))
Merge: [`9833e27d7ffa7b2a3707e1de4ed669489b6c4aef`](https://github.com/NixOS/nixpkgs/commit/9833e27d7ffa7b2a3707e1de4ed669489b6c4aef)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26965022693

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2cz0c3z3rcclf03zyq7r8zgqsymfws7j-go-httpbin-2.23.0 \
  /nix/store/dy43ggcj5w0nixmnn2qr1ipg7dbijpxn-vm-test-run-go-httpbin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f93qjzjivd0g9s4pz4p2m48nmv9f9jw3-go-httpbin-2.23.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dydl8c94g1038cw8f0anps7v83sa7a13-go-httpbin-2.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yiwyix69xx87zmmp021xsj8mambmf20q-go-httpbin-2.23.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- go-httpbin
- go-httpbin.tests.go-httpbin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- go-httpbin
:grey_question: 1 package not supported on this runner:

- go-httpbin.tests.go-httpbin

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- go-httpbin
:grey_question: 1 package not supported on this runner:

- go-httpbin.tests.go-httpbin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- go-httpbin
:grey_question: 1 package not supported on this runner:

- go-httpbin.tests.go-httpbin
