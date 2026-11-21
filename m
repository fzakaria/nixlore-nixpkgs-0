From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: link dependencies with one ln and cat per 256 paths
Date: Sat, 21 Nov 2026 01:04:48 +0000
Message-ID: <591030.c7054770177@nixpkgs.nixlore.dev>
In-Reply-To: <591030@nixpkgs.nixlore.dev>
References: <591030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591030#issuecomment-7054770177
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591030`
Commit: `6e21c93f6ce5788a4505af708fbb73608a726312`

---
### `x86_64-linux`

  ✅ 51 tests built:

- tests.buildRustCrate.tests.brotliTest
- tests.buildRustCrate.tests.buildRsOutDirOverlay
- tests.buildRustCrate.tests.buildScriptDeps
- tests.buildRustCrate.tests.buildScriptFeatureEnv
- tests.buildRustCrate.tests.buildScriptIncludeDirDeps
- tests.buildRustCrate.tests.buildScriptInvocationPrefix
- tests.buildRustCrate.tests.crateBinNoPath1
- tests.buildRustCrate.tests.crateBinNoPath1Outputs
- tests.buildRustCrate.tests.crateBinNoPath2
- tests.buildRustCrate.tests.crateBinNoPath3
- tests.buildRustCrate.tests.crateBinNoPath4
- tests.buildRustCrate.tests.crateBinRename1
- tests.buildRustCrate.tests.crateBinRename2
- tests.buildRustCrate.tests.crateBinRenameMultiVersion
- tests.buildRustCrate.tests.crateBinWithPath
- tests.buildRustCrate.tests.crateBinWithPathOutputs
- tests.buildRustCrate.tests.crateBinWithPathOutputsDebug
- tests.buildRustCrate.tests.allocNoStdLibTest
- tests.buildRustCrate.tests.crateLibOutputs
- tests.buildRustCrate.tests.crateLibOutputsDebug
- tests.buildRustCrate.tests.brotliDecompressorTest
- tests.buildRustCrate.tests.crateGnu64TargetEnv
- tests.buildRustCrate.tests.crateWasm32BinHyphens
- tests.buildRustCrate.tests.customLibNameAndLibPath
- tests.buildRustCrate.tests.libPath
- tests.buildRustCrate.tests.linkAgainstRlibCrate
- tests.buildRustCrate.tests.linkOrder
- tests.buildRustCrate.tests.lintsDenyFails
- tests.buildRustCrate.tests.lintsPriority
- tests.buildRustCrate.tests.crateLibOutputsWasm32
- tests.buildRustCrate.tests.procMacroExtraOptsInherit
- tests.buildRustCrate.tests.procMacroExtraOptsOverride
- tests.buildRustCrate.tests.procMacroInPrelude
- tests.buildRustCrate.tests.rcgenTest
- tests.buildRustCrate.tests.rustBinTestsCargoBinExe
- tests.buildRustCrate.tests.rustBinTestsCargoBinExeAutoDetect
- tests.buildRustCrate.tests.rustBinTestsCombined
- tests.buildRustCrate.tests.rustBinTestsFlatMainSuffix
- tests.buildRustCrate.tests.rustBinTestsSubdirCombined
- tests.buildRustCrate.tests.rustCargoTomlInSubDir
- tests.buildRustCrate.tests.rustCargoTomlInTopDir
- tests.buildRustCrate.tests.rustLibTestsCustomLibPath
- tests.buildRustCrate.tests.rustLibTestsCustomLibPathWithTests
- tests.buildRustCrate.tests.rustLibTestsDefault
- tests.buildRustCrate.tests.rustLibTestsWithDevDependency
- tests.buildRustCrate.tests.srcLib
- tests.buildRustCrate.tests.useClippyDefaultCapAllows
- tests.buildRustCrate.tests.useClippyDenyFails
- tests.buildRustCrate.tests.useClippyRlibLinkCompat
- tests.buildRustCrate.tests.manyDependencies
- tests.buildRustCrate.tests.crateWasm32TargetEnv

  ✅ 1 package built:

- tests.buildRustCrate.test
