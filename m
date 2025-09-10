From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: Fix build
Date: Wed, 10 Sep 2025 12:55:23 +0000
Message-ID: <441171.c3274865631@nixpkgs.nixlore.dev>
In-Reply-To: <441171@nixpkgs.nixlore.dev>
References: <441171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441171#issuecomment-3274865631
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441171`
Commit: `b503007d8409142ce5e6800f6f800b820925bd17`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskell.packages.ghc912.haskell-language-server
- haskell.packages.ghc94.haskell-language-server
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server

  :white_check_mark: 19 packages built:

- fourmolu
- haskell-language-server
- haskell.package-list
- haskellPackages.haskell-language-server (haskell.packages.ghc910.haskell-language-server)
- haskellPackages.fourmolu
- haskellPackages.fourmolu.doc
- haskellPackages.ghcide
- haskellPackages.ghcide.doc
- haskellPackages.hls-plugin-api
- haskellPackages.hls-plugin-api.doc
- haskellPackages.hls-test-utils
- haskellPackages.hls-test-utils.doc
- haskellPackages.ormolu
- haskellPackages.ormolu.bin
- haskellPackages.ormolu.doc
- haskellPackages.stylish-haskell
- haskellPackages.stylish-haskell.doc
- ormolu (ormolu.bin)
- stylish-haskell

---

That's better. It at least fixes the default build, but not the other versions.

Shall we merge this and iterate on the other versions later, @maralorn?
