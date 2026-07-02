From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 7.2.1 -> 7.4.1
Date: Thu, 02 Jul 2026 13:21:57 +0000
Message-ID: <537795.c4866186322@nixpkgs.nixlore.dev>
In-Reply-To: <537795@nixpkgs.nixlore.dev>
References: <537795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537795#issuecomment-4866186322
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fd75f0e`](https://github.com/Defelo/nixpkgs-review-gha/commit/fd75f0e6d24d9e26e2a7b8b85392e22385d46fab))

Command: `nixpkgs-review pr 537795 -a chhoto-url.tests`
Commit: [`50da00f7b5f298a8e063d77abc9821871ed5bfdd`](https://github.com/NixOS/nixpkgs/commit/50da00f7b5f298a8e063d77abc9821871ed5bfdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/50da00f7b5f298a8e063d77abc9821871ed5bfdd..pull/537795/head))
Merge: [`f9f4df147679c90974c5d284587e291ec19c7e1a`](https://github.com/NixOS/nixpkgs/commit/f9f4df147679c90974c5d284587e291ec19c7e1a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28592719835/attempts/1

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
  /nix/store/aan65i4019rwssziqnjjq3gjjf01jw38-vm-test-run-chhoto-url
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
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
