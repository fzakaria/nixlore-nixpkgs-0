From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2.4.3 -> 2.4.5-unstable-2026-06-11, python3Packages.androguard: 4.1.3 -> 4.1.4, gradlew-fdroid: init at 0.0.1-unstable-2026-06-06
Date: Fri, 31 Jul 2026 23:21:37 +0000
Message-ID: <541022.c5148275454@nixpkgs.nixlore.dev>
In-Reply-To: <541022@nixpkgs.nixlore.dev>
References: <541022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541022#issuecomment-5148275454
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffoscope fails due to #547918.

## :x: `nixpkgs-review` result for [#541022](https://github.com/NixOS/nixpkgs/pull/541022)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4776b90`](https://github.com/Defelo/nixpkgs-review-gha/commit/4776b90b26d4ceeaf6feab56ea16d925bf43a1a6))

Command: `nixpkgs-review pr 541022`
Commit: [`d1d7b4aa3da20a3ebe7119bb31852fd93efe5c7d`](https://github.com/NixOS/nixpkgs/commit/d1d7b4aa3da20a3ebe7119bb31852fd93efe5c7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d1d7b4aa3da20a3ebe7119bb31852fd93efe5c7d..pull/541022/head))
Merge: [`61030f7af8e08fec7aa57a2de69ce5368843b215`](https://github.com/NixOS/nixpkgs/commit/61030f7af8e08fec7aa57a2de69ce5368843b215)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/30671034685/attempts/1

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- diffoscope

  :white_check_mark: 42 packages built:

- androguard
- apkleaks
- diffoscopeMinimal
- fdroidserver
- gradlew-fdroid
- jadx
- python313Packages.androguard
- python314Packages.androguard
- quark-engine
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
