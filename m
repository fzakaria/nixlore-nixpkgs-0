From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: 7.2.1 -> 7.4.1
Date: Thu, 02 Jul 2026 14:14:13 +0000
Message-ID: <537802.c4866706773@nixpkgs.nixlore.dev>
In-Reply-To: <537802@nixpkgs.nixlore.dev>
References: <537802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537802#issuecomment-4866706773
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fd75f0e`](https://github.com/Defelo/nixpkgs-review-gha/commit/fd75f0e6d24d9e26e2a7b8b85392e22385d46fab))

Command: `nixpkgs-review pr 537802 -a chhoto-url.tests`
Commit: [`6a42aae02bea43f7d382acc0142d636b7574a1ce`](https://github.com/NixOS/nixpkgs/commit/6a42aae02bea43f7d382acc0142d636b7574a1ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a42aae02bea43f7d382acc0142d636b7574a1ce..pull/537802/head))
Merge: [`5968ea5447d3f0b1e9bb36fb8e76726559b34df5`](https://github.com/NixOS/nixpkgs/commit/5968ea5447d3f0b1e9bb36fb8e76726559b34df5)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28595887942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x79lj3916ij4k559ingfql040ikg6gqf-chhoto-url-7.4.1 \
  /nix/store/gdsyff7zqvprk92xfxc2xwk6m9wf3djl-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4mkk8nfz6406vpwhm5lih6mk4f2k5sj0-chhoto-url-7.4.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/a5c5gcdx2qaiswiqyhvgnj7d9919gvvg-chhoto-url-7.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pkjr5cn50rsn71nwqng8hq16ph2ymml0-chhoto-url-7.4.1
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `x86_64-darwin` (sandbox = relaxed)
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
