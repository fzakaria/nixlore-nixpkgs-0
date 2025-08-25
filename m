From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testEqualContents: add postFailureMessage parameter
Date: Mon, 25 Aug 2025 19:43:40 +0000
Message-ID: <436528.c3221523822@nixpkgs.nixlore.dev>
In-Reply-To: <436528@nixpkgs.nixlore.dev>
References: <436528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436528#issuecomment-3221523822
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436528 --package tests.testers`
Commit: `8d128a41380cd5a9759d8880cca3bdc2cdbdb42c`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.testers.runCommand.bork

  :white_check_mark: 67 packages built:

- tests.testers.hasCmakeConfigModules.boost-has-boost_mpi
- tests.testers.hasCmakeConfigModules.boost-no-versionCheck
- tests.testers.hasCmakeConfigModules.boost-versions-match
- tests.testers.hasCmakeConfigModules.boost-versions-mismatch
- tests.testers.hasCmakeConfigModules.boost_mpi-does-not-have-mpi
- tests.testers.hasCmakeConfigModules.eigen-does-not-have-eigen
- tests.testers.hasCmakeConfigModules.eigen-has-Eigen
- tests.testers.hasPkgConfigModules.miniz-no-versionCheck
- tests.testers.hasPkgConfigModules.miniz-versions-match
- tests.testers.hasPkgConfigModules.miniz-versions-mismatch
- tests.testers.hasPkgConfigModules.openssl-has-all-meta-pkgConfigModules
- tests.testers.hasPkgConfigModules.openssl-has-openssl
- tests.testers.hasPkgConfigModules.zlib-does-not-have-ylib
- tests.testers.hasPkgConfigModules.zlib-has-zlib
- tests.testers.lycheeLinkCheck.fail
- tests.testers.lycheeLinkCheck.fail-emptyDirectory
- tests.testers.lycheeLinkCheck.network
- tests.testers.lycheeLinkCheck.ok
- tests.testers.nixosTest-example
- tests.testers.runCommand.dns-resolution
- tests.testers.runCommand.nonDefault-hash
- tests.testers.runNixOSTest-example
- tests.testers.shellcheck.example-dir
- tests.testers.shellcheck.example-file
- tests.testers.shfmt.indent2
- tests.testers.shfmt.indent2Bin
- tests.testers.shfmt.indent2BinWith0
- tests.testers.shfmt.indent2BinWith4
- tests.testers.shfmt.indent2With0
- tests.testers.shfmt.indent2With4
- tests.testers.testBuildFailure'.doc-example
- tests.testers.testBuildFailure'.exitCodeNegativeTest
- tests.testers.testBuildFailure'.exitCodeNegativeTestStructuredAttrs
- tests.testers.testBuildFailure'.happy
- tests.testers.testBuildFailure'.happyStructuredAttrs
- tests.testers.testBuildFailure'.helloDoesNotFail
- tests.testers.testBuildFailure'.logNegativeTest
- tests.testers.testBuildFailure'.logNegativeTestStructuredAttrs
- tests.testers.testBuildFailure'.multiOutput
- tests.testers.testBuildFailure'.multiOutputStructuredAttrs
- tests.testers.testBuildFailure'.sideEffects
- tests.testers.testBuildFailure'.sideEffectsStructuredAttrs
- tests.testers.testBuildFailure.happy
- tests.testers.testBuildFailure.happyStructuredAttrs
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.testers.testBuildFailure.multiOutput
- tests.testers.testBuildFailure.multiOutputStructuredAttrs
- tests.testers.testBuildFailure.sideEffectStructuredAttrs
- tests.testers.testBuildFailure.sideEffects
- tests.testers.testEqualArrayOrMap.array-append
- tests.testers.testEqualArrayOrMap.array-empty
- tests.testers.testEqualArrayOrMap.array-missing-value
- tests.testers.testEqualArrayOrMap.array-prepend
- tests.testers.testEqualArrayOrMap.docs-test-function-add-cowbell
- tests.testers.testEqualArrayOrMap.map-extra-key
- tests.testers.testEqualArrayOrMap.map-insert
- tests.testers.testEqualArrayOrMap.map-missing-key
- tests.testers.testEqualArrayOrMap.map-missing-key-with-empty
- tests.testers.testEqualArrayOrMap.map-remove
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
