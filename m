From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 3.0.5 -> 3.4.2
Date: Wed, 02 Dec 2026 16:15:27 +0000
Message-ID: <589675.r6154688166@nixpkgs.nixlore.dev>
In-Reply-To: <589675@nixpkgs.nixlore.dev>
References: <589675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589675#pullrequestreview-6154688166
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589675`
Commit: `d0e0fbc24260824b63563564a4c2c090411bd329`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- haskellPackages.xgboost-haskell

  ✅ 9 packages built:

- python313Packages.xgboost
- python314Packages.xgboost
- xgboost
- xgboostWithCuda
- python314Packages.pgmpy
- python314Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.flyingsquid
- python313Packages.syne-tune

---

haskellPackages.xgboost-haskell
<pre>/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x5d7): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoost_xgbTrain1_info+0x5ec): error: undefined reference to &#x27;RabitVersionNumber&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zm6G2K0ar9Ree7KW6RsbE2kG_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to &#x27;XGBoosterSaveRabitCheckpoint&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(FFI.o)(.text..LQQS_info+0x12e): error: undefined reference to &#x27;XGDMatrixCreateFromFile&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-6G2K0ar9Ree7KW6RsbE2kG.a(FFI.o)(.text..LQ1lV_info+0xd3): error: undefined reference to &#x27;XGBoosterLoadRabitCheckpoint&#x27;
collect2: error: ld returned 1 exit status
ghc-9.12.4.20261102: Uncaught exception ghc-9.12.4.20261102-4b59:GHC.Utils.Panic.GhcException:

`cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)

While handling `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)

HasCallStack backtrace:
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:347:12 in exceptions-0.10.12-2da1:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:872:84 in exceptions-0.10.12-2da1:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:3025:23 in ghc-9.12.4.20261102-4b59:GHC.Driver.Make

HasCallStack backtrace:
  throwIO, called at compiler/GHC/Utils/Panic.hs:183:23 in ghc-9.12.4.20261102-4b59:GHC.Utils.Panic
</pre>

The failing Haskell package doesn't build on master either. Last commit to `xgboost-haskell` was in 2017. Maybe it should be marked broken or removed from nixpkgs.

Reviewed-by: haansn08 <haansn08@users.noreply.github.com>
