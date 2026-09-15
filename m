From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: patch for crash when r2 is in PATH
Date: Tue, 15 Sep 2026 23:12:47 +0000
Message-ID: <562900.c5689369188@nixpkgs.nixlore.dev>
In-Reply-To: <562900@nixpkgs.nixlore.dev>
References: <562900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562900#issuecomment-5689369188
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f6ad507b794cf7b3cb735ddf0efb369b85716966 → 0f2590fbc9e8387563a854a58ec37ab4fe23e017

Expand this for a reproducible command.
```sh
npb --base f6ad507b794cf7b3cb735ddf0efb369b85716966 --head eaad089433ca2bb662274377d33df3d0e51ef28b --patch eaad089433ca2bb662274377d33df3d0e51ef28b...0f2590fbc9e8387563a854a58ec37ab4fe23e017 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`

### `aarch64-linux`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`

### `aarch64-darwin`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`
