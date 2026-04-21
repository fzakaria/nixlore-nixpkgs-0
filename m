From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: clean up overrides for failing / broken packages
Date: Tue, 21 Apr 2026 08:09:36 +0000
Message-ID: <511554.c4286923390@nixpkgs.nixlore.dev>
In-Reply-To: <511554@nixpkgs.nixlore.dev>
References: <511554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511554#issuecomment-4286923390
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511554`
Commit: `b9d49cd9fcd00c143acadc1f27461b6b03403882`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.eventlog-live-otelcol
- haskellPackages.eventlog-live-otelcol.doc
- haskellPackages.haskell-coffee
- haskellPackages.haskell-coffee.doc

  :white_check_mark: 16 packages built:

- haskell.package-list
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server
- haskellPackages.crypt-sha512
- haskellPackages.crypt-sha512.doc
- haskellPackages.dom-parser
- haskellPackages.dom-parser.doc
- haskellPackages.grapesy
- haskellPackages.grapesy.data
- haskellPackages.grapesy.doc
- haskellPackages.http2-tls
- haskellPackages.http2-tls.doc
- haskellPackages.hw-hedgehog
- haskellPackages.hw-hedgehog.doc
- haskellPackages.hw-string-parse
- haskellPackages.hw-string-parse.doc

---

beam-duckdb and eventlog-live-otelcol had been transitively broken before, so OK to fail the build.
