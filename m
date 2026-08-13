From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: 1.32.0 -> 2.1.0
Date: Thu, 13 Aug 2026 08:10:41 +0000
Message-ID: <552146.c5277757972@nixpkgs.nixlore.dev>
In-Reply-To: <552146@nixpkgs.nixlore.dev>
References: <552146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552146#issuecomment-5277757972
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552146`
Commit: [`a75a66124c86bd4b0530294ad73085a937de6940`](https://github.com/NixOS/nixpkgs/commit/a75a66124c86bd4b0530294ad73085a937de6940) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a75a66124c86bd4b0530294ad73085a937de6940..pull/552146/head))
Merge: [`b1626ea84918015258ecf0d0e87a3c409860cd33`](https://github.com/NixOS/nixpkgs/commit/b1626ea84918015258ecf0d0e87a3c409860cd33)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/31677052217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/ljb90q9vwrw7naqhyk5gmyzc89zxhi7n-aube-1.39.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/lpa1zhmjzgvacs1qvd3v4ipy0hvc6bpp-aube-1.39.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- aube
