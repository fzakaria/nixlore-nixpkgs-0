From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: 3.0.3.260530 -> 3.0.5.260730
Date: Mon, 17 Aug 2026 03:25:39 +0000
Message-ID: <548612.c5311415333@nixpkgs.nixlore.dev>
In-Reply-To: <548612@nixpkgs.nixlore.dev>
References: <548612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548612#issuecomment-5311415333
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548612`
Commit: `7aa85a36717e13cdf0b350bb0c5b0758cab045f0`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python314Packages.pandantic
- python314Packages.pandera

  :white_check_mark: 14 packages built:

- markitdown
- markitdown-mcp
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

Error logs: `aarch64-darwin`

python313Packages.pandantic
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pandantic-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pandantic-1.0.0-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.0.0 not satisfied by version 3.0.4
  - pandas-stubs&lt;3.0.0.0,&gt;=2.0.3.230814 not satisfied by version 3.0.5.260730</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /nix/var/nix/builds/nix-34706-2327182130/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /nix/var/nix/builds/nix-34706-2327182130/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/builds/nix-34706-2327182130/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4115 passed, 17 skipped, 29 deselected, 29 xfailed, 7067 warnings in 205.81s (0:03:25) =</pre>

python314Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /nix/var/nix/builds/nix-34706-2327182132/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /nix/var/nix/builds/nix-34706-2327182132/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/builds/nix-34706-2327182132/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4115 passed, 17 skipped, 29 deselected, 29 xfailed, 7066 warnings in 201.28s (0:03:21) =</pre>
