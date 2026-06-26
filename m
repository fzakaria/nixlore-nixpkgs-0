From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffoscope: 321 -> 322
Date: Fri, 26 Jun 2026 19:22:28 +0000
Message-ID: <535774.c4812738703@nixpkgs.nixlore.dev>
In-Reply-To: <535774@nixpkgs.nixlore.dev>
References: <535774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535774#issuecomment-4812738703
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535774`
Commit: `fd0bcdc69448a33bda4a390d160954692f11577b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- diffoscope

  :white_check_mark: 34 packages built:

- diffoscopeMinimal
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

diffoscope
<pre>tests/comparators/test_zip.py:102:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

difference = &lt;Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []&gt;
filename = &#x27;zip2_zipdetails_expected_diff&#x27;

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
&gt;       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_zip.py::test_metadata - AssertionError
FAILED tests/comparators/test_zip.py::test_extra_fields - AssertionError
= 2 failed, 745 passed, 33 skipped, 6 deselected, 1 xfailed, 2 xpassed in 74.40s (0:01:14) =</pre>
