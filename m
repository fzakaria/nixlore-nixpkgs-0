From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] primecount: 7.20 -> 8.0
Date: Tue, 13 Jan 2026 12:12:47 +0000
Message-ID: <473854.c3743988643@nixpkgs.nixlore.dev>
In-Reply-To: <473854@nixpkgs.nixlore.dev>
References: <473854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473854#issuecomment-3743988643
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473854`
Commit: `8255976c3501260ad6636fbfa68d6ead0c0cbb80`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.primecount
- haskellPackages.primecount.doc

  :white_check_mark: 10 packages built:

- primecount
- primecount.dev
- primecount.lib
- primecount.man
- python313Packages.primecountpy
- python313Packages.primecountpy.dist
- python314Packages.primecountpy
- python314Packages.primecountpy.dist
- sage
- sageWithDoc

---

Error logs: `x86_64-linux`

haskellPackages.primecount
<pre>[2 of 2] Compiling Math.NumberTheory.Prime.Count ( src/Math/NumberTheory/Prime/Count.hs, dist/build/Math/NumberTheory/Prime/Count.o, dist/build/Math/NumberTheory/Prime/Count.dyn_o )
[1 of 2] Compiling Math.NumberTheory.Prime.Count.FFI ( src/Math/NumberTheory/Prime/Count/FFI.hs, dist/build/Math/NumberTheory/Prime/Count/FFI.p_o )
[2 of 2] Compiling Math.NumberTheory.Prime.Count ( src/Math/NumberTheory/Prime/Count.hs, dist/build/Math/NumberTheory/Prime/Count.p_o )
Preprocessing test suite &#x27;primecount-tests&#x27; for primecount-0.1.0.2...
Building test suite &#x27;primecount-tests&#x27; for primecount-0.1.0.2...
[1 of 2] Compiling Test.Math.NumberTheory.Prime.Count ( test/Test/Math/NumberTheory/Prime/Count.hs, dist/build/primecount-tests/primecount-tests-tmp/Test/Math/NumberTheory/Prime/Count.o )
[2 of 2] Compiling Main             ( test/Main.hs, dist/build/primecount-tests/primecount-tests-tmp/Main.o )
[3 of 3] Linking dist/build/primecount-tests/primecount-tests
/build/primecount-0.1.0.2/dist/build/libHSprimecount-0.1.0.2-G5t2gvqCPOo2yH0XoounFC.a(Count.o)(.text..Lr37a_info+0xce): error: undefined reference to &#x27;primecount_get_max_x&#x27;
/build/primecount-0.1.0.2/dist/build/libHSprimecount-0.1.0.2-G5t2gvqCPOo2yH0XoounFC.a(Count.o)(.text..Ls39Q_info+0xa8): error: undefined reference to &#x27;primecount_pi_str&#x27;
collect2: error: ld returned 1 exit status
ghc-9.10.3: `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-426f:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-426f:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-4c5b:GHC.Driver.Make

</pre>
