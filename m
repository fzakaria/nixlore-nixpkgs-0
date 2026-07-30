From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.petl: 1.7.19 -> 1.7.20
Date: Thu, 30 Jul 2026 20:19:06 +0000
Message-ID: <545850.c5135849239@nixpkgs.nixlore.dev>
In-Reply-To: <545850@nixpkgs.nixlore.dev>
References: <545850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545850#issuecomment-5135849239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545850`
Commit: `0050d2007cde5d81dafaebad9ce895f191e881f6`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.crawl4ai
- python313Packages.daft
- python313Packages.pandera
- python314Packages.crawl4ai
- python314Packages.daft
- python314Packages.pandera
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 48 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- beancount-ing-diba
- fava
- fava-investor
- open-webui
- phonemizer
- python313Packages.beancount-periodic
- python313Packages.beangulp
- python313Packages.csvw
- python313Packages.fava
- python313Packages.fava-dashboards
- python313Packages.fava-investor
- python313Packages.fava-portfolio-returns
- python313Packages.frictionless
- python313Packages.kokoro
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.misaki
- python313Packages.petl
- python313Packages.phonemizer
- python313Packages.segments
- python313Packages.sentence-transformers
- python313Packages.svgdigitizer
- python313Packages.txtai
- python314Packages.beancount-periodic
- python314Packages.beangulp
- python314Packages.csvw
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-investor
- python314Packages.fava-portfolio-returns
- python314Packages.frictionless
- python314Packages.kokoro
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.misaki
- python314Packages.petl
- python314Packages.phonemizer
- python314Packages.segments
- python314Packages.sentence-transformers
- python314Packages.svgdigitizer
- python314Packages.txtai

---

Error logs: `x86_64-linux`

python313Packages.daft
<pre>   Compiling daft-functions-binary v0.7.14 (/build/source/src/daft-functions-binary)
   Compiling daft-functions-serde v0.0.0 (/build/source/src/daft-functions-serde)
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling tikv-jemallocator v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 71m 03s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 1 hours 11 minutes 31 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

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
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7070 warnings in 637.70s (0:10:37) =</pre>

python314Packages.daft
<pre>   Compiling daft-geo v0.7.14 (/build/source/src/daft-geo)
   Compiling daft-functions-binary v0.7.14 (/build/source/src/daft-functions-binary)
   Compiling tikv-jemalloc-ctl v0.6.1
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling tikv-jemallocator v0.6.1
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 57m 23s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 57 minutes 49 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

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
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7068 warnings in 541.89s (0:09:01) =</pre>
