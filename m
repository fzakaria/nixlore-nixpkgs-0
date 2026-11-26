From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.580.2 -> 2.580.3
Date: Thu, 26 Nov 2026 01:11:41 +0000
Message-ID: <593200.c7179527301@nixpkgs.nixlore.dev>
In-Reply-To: <593200@nixpkgs.nixlore.dev>
References: <593200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593200#issuecomment-7179527301
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 593200`
Commit: [`3a63040cf40bb477dd125b8331f3c69191657140`](https://github.com/NixOS/nixpkgs/commit/3a63040cf40bb477dd125b8331f3c69191657140) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a63040cf40bb477dd125b8331f3c69191657140..pull/593200/head))
Merge: [`2157f3a8ea16f7293afaa256bb2998cf784072d5`](https://github.com/NixOS/nixpkgs/commit/2157f3a8ea16f7293afaa256bb2998cf784072d5)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45733541279/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/vri3n246a2j4gaiz3k4qp82gcl12a7hb-jenkins-2.580.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/mfz2hdybi9qvsymacywb063k77njrdjz-jenkins-2.580.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/jirkvfvc8rlw08hbbn2jqv8s0kx1mkzp-jenkins-2.580.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jenkins

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jenkins

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jenkins
