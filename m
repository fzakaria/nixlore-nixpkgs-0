From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-httpbin: 2.22.1 -> 2.23.0
Date: Thu, 04 Jun 2026 15:02:56 +0000
Message-ID: <527842.c4623381866@nixpkgs.nixlore.dev>
In-Reply-To: <527842@nixpkgs.nixlore.dev>
References: <527842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527842#issuecomment-4623381866
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6030c69`](https://github.com/Defelo/nixpkgs-review-gha/commit/6030c692f03738f54bc7a1a623fec3cb531519a3))

Command: `nixpkgs-review pr 527842 -a go-httpbin.tests`
Commit: [`c98e3d885fca0d41cb09132453e7c0e4813ba6c6`](https://github.com/NixOS/nixpkgs/commit/c98e3d885fca0d41cb09132453e7c0e4813ba6c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c98e3d885fca0d41cb09132453e7c0e4813ba6c6..pull/527842/head))
Merge: [`4ee16417fd78c76ce94b79153ec48d74fcc20d75`](https://github.com/NixOS/nixpkgs/commit/4ee16417fd78c76ce94b79153ec48d74fcc20d75)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26959918713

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
  /nix/store/wrwqw5a5vijp067sbfwa5yajpnrpa7xs-vm-test-run-go-httpbin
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- go-httpbin
:grey_question: 1 package not supported on this runner:

- go-httpbin.tests.go-httpbin
