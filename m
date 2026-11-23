From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uptime-kuma: 2.5.10 -> 2.5.12
Date: Mon, 23 Nov 2026 18:47:17 +0000
Message-ID: <591624.c7110651493@nixpkgs.nixlore.dev>
In-Reply-To: <591624@nixpkgs.nixlore.dev>
References: <591624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591624#issuecomment-7110651493
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 591624 --tests`
Commit: [`a79f59bd73d3830a8a8ea336c3f44e3602bb15e9`](https://github.com/NixOS/nixpkgs/commit/a79f59bd73d3830a8a8ea336c3f44e3602bb15e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a79f59bd73d3830a8a8ea336c3f44e3602bb15e9..pull/591624/head))
Merge: [`73df25bb02de8e0db7492be1816a4c86b9cf0ece`](https://github.com/NixOS/nixpkgs/commit/73df25bb02de8e0db7492be1816a4c86b9cf0ece)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/45240611731/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/w2k75644c0azizl0dhj428011zbrny64-uptime-kuma-2.5.12 \
  /nix/store/6lm9v88vmhf8rr7dj42nw9rgiy7wqla0-vm-test-run-uptime-kuma
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/sp5ddgq67rrsd8n2gxf9jf7b4nj5cy3z-uptime-kuma-2.5.12
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- uptime-kuma.tests.uptime-kuma
:white_check_mark: 1 package built:

- uptime-kuma

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- uptime-kuma
:grey_question: 1 package not supported on this runner:

- uptime-kuma.tests.uptime-kuma

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
