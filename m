From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bartender: 6.4.1 -> 6.5.2
Date: Thu, 11 Jun 2026 06:06:18 +0000
Message-ID: <530591.c4677681831@nixpkgs.nixlore.dev>
In-Reply-To: <530591@nixpkgs.nixlore.dev>
References: <530591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530591#issuecomment-4677681831
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530591`
Commit: [`6432e364ed85626c81b9aa918269c6b00856cedc`](https://github.com/NixOS/nixpkgs/commit/6432e364ed85626c81b9aa918269c6b00856cedc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6432e364ed85626c81b9aa918269c6b00856cedc..pull/530591/head))
Merge: [`4ed8014e0761505bb45f74320a18dbf62d6725f2`](https://github.com/NixOS/nixpkgs/commit/4ed8014e0761505bb45f74320a18dbf62d6725f2)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/27327046666/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qqd3y9y45kxpr3naj1f1f4vzdgpn0d44-bartender-6.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/wdlybp5jb0rd9vhdhi2bg2l7vj6c2i6d-bartender-6.5.2
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bartender

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bartender
