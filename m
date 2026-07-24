From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: pin pytest to 9.0
Date: Fri, 24 Jul 2026 17:52:24 +0000
Message-ID: <545267.c5072853309@nixpkgs.nixlore.dev>
In-Reply-To: <545267@nixpkgs.nixlore.dev>
References: <545267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545267#issuecomment-5072853309
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545267`
Commit: `0f00451ae0701aa51d0a9e3c013e11ab3a09b0cb`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- crewai
- python313Packages.clu
- python313Packages.crewai
- python313Packages.dm-sonnet
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python313Packages.tensorflow-datasets
- python314Packages.crewai
- python314Packages.pandantic
- python314Packages.pandera

  :white_check_mark: 20 packages built:

- adscan
- alpaca
- contact
- convertx
- markitdown-mcp
- meshtastic
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- python314Packages.unstructured-inference
- tocpdf
- unstructured-api

---

Error logs: `x86_64-linux`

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
  - pandas-stubs&lt;3.0.0.0,&gt;=2.0.3.230814 not satisfied by version 3.0.3.260530</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7070 warnings in 302.90s (0:05:02) =</pre>

python314Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7068 warnings in 348.52s (0:05:48) =</pre>
