From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-box: 1.14.5 -> 1.14.6
Date: Sun, 29 Nov 2026 12:26:40 +0000
Message-ID: <595007.c7255816373@nixpkgs.nixlore.dev>
In-Reply-To: <595007@nixpkgs.nixlore.dev>
References: <595007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595007#issuecomment-7255816373
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595007 --tests`
Commit: [`2f06d522ecb4ad4aecf83712d77aac96a6931dd8`](https://github.com/NixOS/nixpkgs/commit/2f06d522ecb4ad4aecf83712d77aac96a6931dd8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f06d522ecb4ad4aecf83712d77aac96a6931dd8..pull/595007/head))
Merge: [`250c57c0394f3fd71acc6df09093a7efbceaeac9`](https://github.com/NixOS/nixpkgs/commit/250c57c0394f3fd71acc6df09093a7efbceaeac9)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46261315187/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/rx34a386vvx1i6b97adfqw9rj1yy5kn9-vm-test-run-sing-box \
  /nix/store/rkcbdp5hjjn8m24wwszswp3xvzn4xzlp-sing-box-1.14.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/76yswxg4hyqn4dwcv879k5r42z8hh1d4-sing-box-1.14.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/cba7sm9dgrsg531mvgp12pjdvjhmgrm0-sing-box-1.14.6
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sing-box
:grey_question: 1 package not supported on this runner:

- sing-box.tests.sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- sing-box.tests.sing-box
:white_check_mark: 1 package built:

- sing-box
