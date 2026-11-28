From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] routinator: 0.15.3 -> 0.16.2
Date: Sat, 28 Nov 2026 12:19:25 +0000
Message-ID: <594548.c7239147211@nixpkgs.nixlore.dev>
In-Reply-To: <594548@nixpkgs.nixlore.dev>
References: <594548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594548#issuecomment-7239147211
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594548 --tests`
Commit: [`84d4b01d469bacec1e714ab4b695f962e9ea48e5`](https://github.com/NixOS/nixpkgs/commit/84d4b01d469bacec1e714ab4b695f962e9ea48e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84d4b01d469bacec1e714ab4b695f962e9ea48e5..pull/594548/head))
Merge: [`a00d50d7356d401d326d94dbf85ce20923c9936d`](https://github.com/NixOS/nixpkgs/commit/a00d50d7356d401d326d94dbf85ce20923c9936d)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46142656967/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/7xawjr2lwr1viciwp5yk2gpbfa3p6n8a-routinator-0.16.2 \
  /nix/store/m15wnqx9syf3c1pk7a7fxiksagjp5lgi-vm-test-run-routinator
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/vkrjfz45h472x6dksdw6gmk08skv612s-routinator-0.16.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/g0ddi7nhvbd0bf6cppld7vi2fmhcxcw5-routinator-0.16.2
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- routinator.tests.basic-functioniality
:white_check_mark: 1 package built:

- routinator

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- routinator
:grey_question: 1 package not supported on this runner:

- routinator.tests.basic-functioniality

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- routinator
:grey_question: 1 package not supported on this runner:

- routinator.tests.basic-functioniality
