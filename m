From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Mon, 12 Oct 2026 06:28:47 +0000
Message-ID: <572974.c6118995136@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#issuecomment-6118995136
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 572974`
Commit: [`c6be4f1b588677eaa2b054e3c0ab0e9584f1e64a`](https://github.com/NixOS/nixpkgs/commit/c6be4f1b588677eaa2b054e3c0ab0e9584f1e64a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6be4f1b588677eaa2b054e3c0ab0e9584f1e64a..pull/572974/head))
Merge: [`bbffa15114921d37610863b4f2a0a183824647a5`](https://github.com/NixOS/nixpkgs/commit/bbffa15114921d37610863b4f2a0a183824647a5)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/38212446465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/bb7m07y1wrq8mcq5rka9r5v9i8iwcpaa-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/hg6v4xlnaw935q6bkj8riaklkb6isbmf-nixpkgs-manual-26.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/hi31fx5xvagg0dwdi221gz41z13jgi17-nixpkgs-manual-26.11
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- minio

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- minio

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- minio

  :white_check_mark: 1 package built:

- nixpkgs-manual
