From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-httpbin: 2.25.0 -> 2.26.0
Date: Fri, 23 Oct 2026 20:32:53 +0000
Message-ID: <578022.c6374170502@nixpkgs.nixlore.dev>
In-Reply-To: <578022@nixpkgs.nixlore.dev>
References: <578022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578022#issuecomment-6374170502
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 578022 --tests`
Commit: [`d09f5d9aaf3a9896aa86e421b5c0a82f025b3edb`](https://github.com/NixOS/nixpkgs/commit/d09f5d9aaf3a9896aa86e421b5c0a82f025b3edb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d09f5d9aaf3a9896aa86e421b5c0a82f025b3edb..pull/578022/head))
Merge: [`80cdf267b09bd3b14e2cc905c75c5c515600900a`](https://github.com/NixOS/nixpkgs/commit/80cdf267b09bd3b14e2cc905c75c5c515600900a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40018715397/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xkz1hpmr3xvas8g1h6lpn4cbsd0nwzwf-go-httpbin-2.26.0 \
  /nix/store/71886aiw0yk09j15dm7bhqnb6jjsy1hr-vm-test-run-go-httpbin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dcnmc0dwhc0hn6h3byndymxfb8s9gqy0-go-httpbin-2.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7dw7612y8gj8q7alv8yy0ijbdjcav19q-go-httpbin-2.26.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- go-httpbin.tests.go-httpbin
:white_check_mark: 1 package built:

- go-httpbin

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
