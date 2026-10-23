From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] go-httpbin: 2.23.1 -> 2.26.0
Date: Fri, 23 Oct 2026 23:25:32 +0000
Message-ID: <578044.c6376752255@nixpkgs.nixlore.dev>
In-Reply-To: <578044@nixpkgs.nixlore.dev>
References: <578044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578044#issuecomment-6376752255
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`378ad17`](https://github.com/Defelo/nixpkgs-review-gha/commit/378ad1712f446612811cfc50993139ee5c9bf10e))

Command: `nixpkgs-review pr 578044 --tests`
Commit: [`0517065daf1f9dae0540f6dd8a8f1e39e6482ef9`](https://github.com/NixOS/nixpkgs/commit/0517065daf1f9dae0540f6dd8a8f1e39e6482ef9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0517065daf1f9dae0540f6dd8a8f1e39e6482ef9..pull/578044/head))
Merge: [`65b0457c7ed134b80138c0e2f56f1d6d95b05d48`](https://github.com/NixOS/nixpkgs/commit/65b0457c7ed134b80138c0e2f56f1d6d95b05d48)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/40038938134/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9q4wh60zbv6w77h19l31qz5x9idxzyl4-go-httpbin-2.26.0 \
  /nix/store/w0j9hmd547vlbgp2hdf3hmyrlijk4r00-vm-test-run-go-httpbin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nfzlp8fa3nik3spi4c5y0gx6frr5bpgy-go-httpbin-2.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k6sf64r9h3fg64n95p5mxip337s4fgbv-go-httpbin-2.26.0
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
