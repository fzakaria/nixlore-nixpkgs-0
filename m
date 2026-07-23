From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Fix Windows cross compilation for Rust
Date: Thu, 23 Jul 2026 19:00:43 +0000
Message-ID: <544942.c5062250209@nixpkgs.nixlore.dev>
In-Reply-To: <544942@nixpkgs.nixlore.dev>
References: <544942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544942#issuecomment-5062250209
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 544942`
Commit: [`e834de1d90cf3c6db8cc61181d4b3a319ebaf21e`](https://github.com/NixOS/nixpkgs/commit/e834de1d90cf3c6db8cc61181d4b3a319ebaf21e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e834de1d90cf3c6db8cc61181d4b3a319ebaf21e..pull/544942/head))
Merge: [`52ec93f979be14f16005b51c014d4c543089a9bf`](https://github.com/NixOS/nixpkgs/commit/52ec93f979be14f16005b51c014d4c543089a9bf)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/30035664998/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 51 packages built:

- tests.buildRustCrate.test
- tests.buildRustCrate.tests.allocNoStdLibTest
- tests.buildRustCrate.tests.brotliDecompressorTest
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
- tests.buildRustCrate.tests.crateGnu64TargetEnv
- tests.buildRustCrate.tests.crateLibOutputs
- tests.buildRustCrate.tests.crateLibOutputsDebug
- tests.buildRustCrate.tests.crateLibOutputsWasm32
- tests.buildRustCrate.tests.crateWasm32BinHyphens
- tests.buildRustCrate.tests.crateWasm32TargetEnv
- tests.buildRustCrate.tests.customLibNameAndLibPath
- tests.buildRustCrate.tests.libPath
- tests.buildRustCrate.tests.linkAgainstRlibCrate
- tests.buildRustCrate.tests.linkOrder
- tests.buildRustCrate.tests.lintsDenyFails
- tests.buildRustCrate.tests.lintsPriority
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

---
### `aarch64-linux`

  :white_check_mark: 51 packages built:

- tests.buildRustCrate.test
- tests.buildRustCrate.tests.allocNoStdLibTest
- tests.buildRustCrate.tests.brotliDecompressorTest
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
- tests.buildRustCrate.tests.crateGnu64TargetEnv
- tests.buildRustCrate.tests.crateLibOutputs
- tests.buildRustCrate.tests.crateLibOutputsDebug
- tests.buildRustCrate.tests.crateLibOutputsWasm32
- tests.buildRustCrate.tests.crateWasm32BinHyphens
- tests.buildRustCrate.tests.crateWasm32TargetEnv
- tests.buildRustCrate.tests.customLibNameAndLibPath
- tests.buildRustCrate.tests.libPath
- tests.buildRustCrate.tests.linkAgainstRlibCrate
- tests.buildRustCrate.tests.linkOrder
- tests.buildRustCrate.tests.lintsDenyFails
- tests.buildRustCrate.tests.lintsPriority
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

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 51 packages built:

- tests.buildRustCrate.test
- tests.buildRustCrate.tests.allocNoStdLibTest
- tests.buildRustCrate.tests.brotliDecompressorTest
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
- tests.buildRustCrate.tests.crateGnu64TargetEnv
- tests.buildRustCrate.tests.crateLibOutputs
- tests.buildRustCrate.tests.crateLibOutputsDebug
- tests.buildRustCrate.tests.crateLibOutputsWasm32
- tests.buildRustCrate.tests.crateWasm32BinHyphens
- tests.buildRustCrate.tests.crateWasm32TargetEnv
- tests.buildRustCrate.tests.customLibNameAndLibPath
- tests.buildRustCrate.tests.libPath
- tests.buildRustCrate.tests.linkAgainstRlibCrate
- tests.buildRustCrate.tests.linkOrder
- tests.buildRustCrate.tests.lintsDenyFails
- tests.buildRustCrate.tests.lintsPriority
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
