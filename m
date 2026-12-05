From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] ragenix: 2025.03.09 -> 2026.12.03
Date: Sat, 05 Dec 2026 14:14:20 +0000
Message-ID: <597939.c7439404054@nixpkgs.nixlore.dev>
In-Reply-To: <597939@nixpkgs.nixlore.dev>
References: <597939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597939#issuecomment-7439404054
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597939`
Commit: [`a1b10c2e267c21958b858027ba6d2ded0b12aa79`](https://github.com/NixOS/nixpkgs/commit/a1b10c2e267c21958b858027ba6d2ded0b12aa79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1b10c2e267c21958b858027ba6d2ded0b12aa79..pull/597939/head))
Merge: [`86755f05736cf41a2b8a2ffcf286adc7ff6d1fe7`](https://github.com/NixOS/nixpkgs/commit/86755f05736cf41a2b8a2ffcf286adc7ff6d1fe7)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/47528566713/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/llm510rrv9bphhf716wrhiza7kql2frh-ragenix-2026.12.03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/91adfqv4wa8h2n63ydpqfwzsvvn89v69-ragenix-2026.12.03
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/ab7r0w14v9rm7h0d8rqq83fabk1lgkf2-ragenix-2026.12.03
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ragenix

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ragenix

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ragenix
