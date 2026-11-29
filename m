From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dmgbuild: 1.6.7 -> 2.0.0
Date: Sun, 29 Nov 2026 14:48:28 +0000
Message-ID: <592869.c7257591322@nixpkgs.nixlore.dev>
In-Reply-To: <592869@nixpkgs.nixlore.dev>
References: <592869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592869#issuecomment-7257591322
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592869`
Commit: [`67bd9be0502639f4d2149cc882eec54aeeff2c53`](https://github.com/NixOS/nixpkgs/commit/67bd9be0502639f4d2149cc882eec54aeeff2c53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67bd9be0502639f4d2149cc882eec54aeeff2c53..pull/592869/head))
Merge: [`e39c2e6593ff9af5a9db3fd1041a2b4f94e3a0a7`](https://github.com/NixOS/nixpkgs/commit/e39c2e6593ff9af5a9db3fd1041a2b4f94e3a0a7)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46274088525/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/cmj0xv4id9sn8irmgmyiqcp619vpra01-nixpkgs-manual-27.05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/7fm5cdvjxv1nbyallc65wwmdzfpbsvlh-nixpkgs-manual-27.05
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- nixpkgs-manual
- python313Packages.cx-freeze
- python313Packages.dmgbuild
- python314Packages.cx-freeze
- python314Packages.dmgbuild
