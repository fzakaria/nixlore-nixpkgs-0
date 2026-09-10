From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xgboost: modernize, remove use of `cudatoolkit`
Date: Thu, 10 Sep 2026 12:24:36 +0000
Message-ID: <561363.c5618627390@nixpkgs.nixlore.dev>
In-Reply-To: <561363@nixpkgs.nixlore.dev>
References: <561363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561363#issuecomment-5618627390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561363`
Commit: `4d8ed510d517ebb960168226de7c3e6379a33b51`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- haskellPackages.xgboost-haskell

  :white_check_mark: 9 packages built:

- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.syne-tune
- python313Packages.xgboost
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.xgboost
- xgboost
- xgboostWithCuda

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.syne-tune
- python313Packages.xgboost
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.xgboost
- xgboost
- xgboostWithCuda

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- haskellPackages.xgboost-haskell
- python313Packages.flyingsquid
- python313Packages.pgmpy
- python313Packages.xgboost
- python314Packages.flyingsquid
- python314Packages.pgmpy
- python314Packages.xgboost
- xgboost

---

haskellPackages.xgboost-haskell
<pre>[5 of 5] Compiling ML.DMLC.XGBoost  ( src/ML/DMLC/XGBoost.hs, dist/build/ML/DMLC/XGBoost.p_o )
Preprocessing executable &#x27;xgb-agaricus&#x27; for xgboost-haskell-0.1.0.0...
Building executable &#x27;xgb-agaricus&#x27; for xgboost-haskell-0.1.0.0...
[1 of 1] Compiling Main             ( examples/agaricus.hs, dist/build/xgb-agaricus/xgb-agaricus-tmp/Main.o )
[2 of 2] Linking dist/build/xgb-agaricus/xgb-agaricus
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-CWMrQ3RRfluLk3ctV3AhwX.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoost_xgbTrain1_info+0x203): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-CWMrQ3RRfluLk3ctV3AhwX.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoost_xgbTrain1_info+0x57f): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-CWMrQ3RRfluLk3ctV3AhwX.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoost_xgbTrain1_info+0x594): error: undefined reference to &#x27;RabitVersionNumber&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-CWMrQ3RRfluLk3ctV3AhwX.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmCWMrQ3RRfluLk3ctV3AhwX_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to &#x27;XGBoosterSaveRabitCheckpoint&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-CWMrQ3RRfluLk3ctV3AhwX.a(FFI.o)(.text..LsbvA_info+0xc3): error: undefined reference to &#x27;XGBoosterLoadRabitCheckpoint&#x27;
collect2: error: ld returned 1 exit status
ghc-9.10.3: `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-727f:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-727f:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-6762:GHC.Driver.Make

</pre>
