From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: modernize
Date: Sat, 10 Oct 2026 14:16:03 +0000
Message-ID: <570094.c6098403193@nixpkgs.nixlore.dev>
In-Reply-To: <570094@nixpkgs.nixlore.dev>
References: <570094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570094#issuecomment-6098403193
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570094`
Commit: `71b31ce618f238ee121ced96ad799d9a212f933a`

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
<pre>[5 of 5] Compiling ML.DMLC.XGBoost  ( src/ML/DMLC/XGBoost.hs, dist/build/ML/DMLC/XGBoost.p_o )
Preprocessing executable &#x27;xgb-agaricus&#x27; for xgboost-haskell-0.1.0.0...
Building executable &#x27;xgb-agaricus&#x27; for xgboost-haskell-0.1.0.0...
[1 of 1] Compiling Main             ( examples/agaricus.hs, dist/build/xgb-agaricus/xgb-agaricus-tmp/Main.o )
[2 of 2] Linking dist/build/xgb-agaricus/xgb-agaricus
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-HcIMXbrmXTRI6val821GMG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoost_xgbTrain1_info+0x203): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-HcIMXbrmXTRI6val821GMG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoost_xgbTrain1_info+0x57f): error: undefined reference to &#x27;RabitGetWorldSize&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-HcIMXbrmXTRI6val821GMG.a(XGBoost.o):function xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoost_xgbTrain1_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoost_xgbTrain1_info+0x594): error: undefined reference to &#x27;RabitVersionNumber&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-HcIMXbrmXTRI6val821GMG.a(FFI.o):function xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info:(.text.xgboostzmhaskellzm0zi1zi0zi0zmHcIMXbrmXTRI6val821GMG_MLziDMLCziXGBoostziFFI_zdwsaveRabitCheckpoint_info+0x2f): error: undefined reference to &#x27;XGBoosterSaveRabitCheckpoint&#x27;
/build/xgboost-haskell-0.1.0.0/dist/build/libHSxgboost-haskell-0.1.0.0-HcIMXbrmXTRI6val821GMG.a(FFI.o)(.text..LsbLf_info+0xc3): error: undefined reference to &#x27;XGBoosterLoadRabitCheckpoint&#x27;
collect2: error: ld returned 1 exit status
ghc-9.10.3: `cc&#x27; failed in phase `Linker&#x27;. (Exit code: 1)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/exceptions/src/Control/Monad/Catch.hs:308:12 in exceptions-0.10.9-d0a4:Control.Monad.Catch
  throwM, called at libraries/exceptions/src/Control/Monad/Catch.hs:797:84 in exceptions-0.10.9-d0a4:Control.Monad.Catch
  onException, called at compiler/GHC/Driver/Make.hs:2983:23 in ghc-9.10.3-b0b4:GHC.Driver.Make

</pre>
