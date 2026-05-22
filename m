From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.progressbar33: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:07:45 +0000
Message-ID: <523002.c4518924585@nixpkgs.nixlore.dev>
In-Reply-To: <523002@nixpkgs.nixlore.dev>
References: <523002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523002#issuecomment-4518924585
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523002`
Commit: `966b672c5a5530512ffc66f3cba23b6a809b4b19`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python314Packages.osxphotos
- python314Packages.osxphotos.dist

  :white_check_mark: 47 packages built:

- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- python313Packages.bitmath
- python313Packages.bitmath.dist
- python313Packages.progressbar33
- python313Packages.progressbar33.dist
- python314Packages.bitmath
- python314Packages.bitmath.dist
- python314Packages.progressbar33
- python314Packages.progressbar33.dist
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

---

Error logs: `x86_64-linux`

python313Packages.osxphotos
<pre>adding &#x27;tests/plugins/env_vars.py&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/METADATA&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/WHEEL&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/entry_points.txt&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/top_level.txt&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built osxphotos-0.75.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/osxphotos-0.75.1...OK
Repacking wheel as ./osxphotos-0.75.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for osxphotos-0.75.1-py3-none-any.whl
  - psutil not installed
  - whenever&lt;0.9.0,&gt;=0.8.3 not satisfied by version 0.10.0</pre>
