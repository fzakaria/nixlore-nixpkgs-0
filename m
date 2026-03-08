From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: fix a few packages with high reverse dependencies
Date: Sun, 08 Mar 2026 17:07:07 +0000
Message-ID: <497811.c4019565283@nixpkgs.nixlore.dev>
In-Reply-To: <497811@nixpkgs.nixlore.dev>
References: <497811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497811#issuecomment-4019565283
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ./maintainers/scripts/haskell/regenerate-hackage-packages.sh
Obtaining Hackage data …
Generating compiler configuration …
Running hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix …
evaluation warning: Nixpkgs 26.05 will be the last release to support x86_64-darwin; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.05
hackage2nix: constraint cassava ==0.5.5.0 cannot be resolved in Hackage
This could be due the package being missing in the hackage directory
or the file system not being case sensitive.

CallStack (from HasCallStack):
  error, called at hackage2nix/Main.hs:202:34 in cabal2nix-2.21.0-DfDECo1j5rA2kgWcGs9NAP-hackage2nix:Main
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:204:5 in ghc-internal:GHC.Internal.Exception
  error, called at hackage2nix/Main.hs:202:34 in cabal2nix-2.21.0-DfDECo1j5rA2kgWcGs9NAP-hackage2nix:Main


hackage2nix: thread blocked indefinitely in an MVar operation
```
