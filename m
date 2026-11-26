From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] diffoscope: fix build
Date: Thu, 26 Nov 2026 20:21:00 +0000
Message-ID: <593722.c7202568641@nixpkgs.nixlore.dev>
In-Reply-To: <593722@nixpkgs.nixlore.dev>
References: <593722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593722#issuecomment-7202568641
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 0ccbceb12acf54378bd041d3112c3c88b7cfd4ec → 5f89db9341b8f72c83a3286a15ea5b89fdf5271e
```sh
npb -s aarch64-linux -s x86_64-linux --base 0ccbceb12acf54378bd041d3112c3c88b7cfd4ec --head 0ccbceb12acf54378bd041d3112c3c88b7cfd4ec --patch 0ccbceb12acf54378bd041d3112c3c88b7cfd4ec...5f89db9341b8f72c83a3286a15ea5b89fdf5271e
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 34 packages
- `diffoscopeMinimal`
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

❌ → ✅ · 1 package
- `diffoscope`

### `x86_64-linux`

✅ → ✅ · 34 packages
- `diffoscopeMinimal`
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

❌ → ✅ · 1 package
- `diffoscope`
