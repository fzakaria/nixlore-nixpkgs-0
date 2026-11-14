From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 338 -> 339
Date: Sat, 14 Nov 2026 17:26:31 +0000
Message-ID: <587814.c6881431067@nixpkgs.nixlore.dev>
In-Reply-To: <587814@nixpkgs.nixlore.dev>
References: <587814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587814#issuecomment-6881431067
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 0fdf255d0cc8ebd1ccbee6bcab00fd304d8b3825 → 03381310cf2745cad2292f2875787b0a32d0014a
```sh
npb -s x86_64-linux -s aarch64-linux --base 0fdf255d0cc8ebd1ccbee6bcab00fd304d8b3825 --head bd39cd07f396c038141ff939206ff995a53674a9 --patch bd39cd07f396c038141ff939206ff995a53674a9...03381310cf2745cad2292f2875787b0a32d0014a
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
