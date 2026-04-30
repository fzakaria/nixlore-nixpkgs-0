From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2text: 2.3.0 -> 2.4.0
Date: Thu, 30 Apr 2026 15:39:35 +0000
Message-ID: <515096.c4353890690@nixpkgs.nixlore.dev>
In-Reply-To: <515096@nixpkgs.nixlore.dev>
References: <515096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515096#issuecomment-4353890690
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515096`
Commit: `6613c7191d0d3b8125ca13fe7736c6a8ac8b3ede`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- bookworm

  :x: 4 packages failed to build:

- diffoscope
- diffoscope.dist
- diffoscope.man
- tests.writers.data.toml

  :white_check_mark: 39 packages built:

- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- html2text
- simple-binary-encoding
- simple-binary-encoding.benchmarks
- simple-binary-encoding.samples
- simple-binary-encoding.tool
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
- tests.writers.data.json
- tests.writers.data.yaml

---

Error logs: `x86_64-linux`

tests.writers.data.toml
<pre>Checking:
data.toml matches
--- /nix/store/na3dif5gswax1ah0m80br4zb2mh0v3if-data.toml
+++ /nix/store/3qxcvah7pbcq318q7hl083bw084hl1r7-data.toml-expected
@@ -1 +1 @@
-hello = &#x27;world&#x27;
+hello = &quot;world&quot;

Contents must be equal, but were not!

+: expected,   at /nix/store/3qxcvah7pbcq318q7hl083bw084hl1r7-data.toml-expected
-: unexpected, at /nix/store/na3dif5gswax1ah0m80br4zb2mh0v3if-data.toml</pre>
