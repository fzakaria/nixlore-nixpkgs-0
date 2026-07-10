From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas-stubs: 2.3.3.260113 -> 3.0.3.260530
Date: Fri, 10 Jul 2026 16:56:04 +0000
Message-ID: <540420.c4937610535@nixpkgs.nixlore.dev>
In-Reply-To: <540420@nixpkgs.nixlore.dev>
References: <540420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540420#issuecomment-4937610535
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540420`
Commit: `b20b6d4a1ea871c3f98057cdd9c7c6a1ada759c9`

---
### `x86_64-linux`

  :x: 17 packages failed to build:

- alpaca
- crewai (python314Packages.crewai)
- python313Packages.clu
- python313Packages.crewai
- python313Packages.dm-sonnet
- python313Packages.layoutparser
- python313Packages.markitdown
- python313Packages.mlcroissant
- python313Packages.pandantic
- python313Packages.pandera
- python313Packages.tensorflow-datasets
- python313Packages.unstructured-inference
- python314Packages.layoutparser
- python314Packages.pandantic
- python314Packages.pandera
- python314Packages.unstructured-inference
- unstructured-api

  :white_check_mark: 13 packages built:

- adscan
- contact
- convertx
- markitdown-mcp
- meshtastic
- python313Packages.meshtastic
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python314Packages.markitdown
- python314Packages.meshtastic
- python314Packages.pandas-stubs
- python314Packages.pdfplumber
- tocpdf

---

Error logs: `x86_64-linux`

python313Packages.layoutparser
<pre>tests/test_elements.py::test_shape_operations
  /nix/store/3rr3a2hxqi17zzvnv3cx964ma22181hl-python3.13-layoutparser-0.3.4/lib/python3.13/site-packages/layoutparser/elements/layout_elements.py:1030: UserWarning: With `strict=False`, the current Quadrilateral object will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

tests/test_elements.py::test_shape_operations
  /nix/store/3rr3a2hxqi17zzvnv3cx964ma22181hl-python3.13-layoutparser-0.3.4/lib/python3.13/site-packages/layoutparser/elements/layout_elements.py:1051: UserWarning: With `strict=False`, the current Quadrilateral object will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

tests/test_elements.py::test_shape_operations
  /nix/store/3rr3a2hxqi17zzvnv3cx964ma22181hl-python3.13-layoutparser-0.3.4/lib/python3.13/site-packages/layoutparser/elements/layout_elements.py:1035: UserWarning: With `strict=False`, both input Quadrilateral objects will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

tests/test_elements.py::test_shape_operations
  /nix/store/3rr3a2hxqi17zzvnv3cx964ma22181hl-python3.13-layoutparser-0.3.4/lib/python3.13/site-packages/layoutparser/elements/layout_elements.py:1056: UserWarning: With `strict=False`, both input Quadrilateral objects will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_io.py::test_csv - ValueError: Invalid input type for points &lt;class &#x27;str&#x27;&gt;.Please make sure it...
=========== 1 failed, 18 passed, 8 deselected, 11 warnings in 12.56s ===========</pre>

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

python314Packages.layoutparser
<pre>tests/test_elements.py::test_shape_operations
  /nix/store/rp7ld7k7zk6gxrnyfwp2hi2sban853yv-python3.14-layoutparser-0.3.4/lib/python3.14/site-packages/layoutparser/elements/layout_elements.py:1030: UserWarning: With `strict=False`, the current Quadrilateral object will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

tests/test_elements.py::test_shape_operations
  /nix/store/rp7ld7k7zk6gxrnyfwp2hi2sban853yv-python3.14-layoutparser-0.3.4/lib/python3.14/site-packages/layoutparser/elements/layout_elements.py:1051: UserWarning: With `strict=False`, the current Quadrilateral object will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

tests/test_elements.py::test_shape_operations
  /nix/store/rp7ld7k7zk6gxrnyfwp2hi2sban853yv-python3.14-layoutparser-0.3.4/lib/python3.14/site-packages/layoutparser/elements/layout_elements.py:1035: UserWarning: With `strict=False`, both input Quadrilateral objects will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

tests/test_elements.py::test_shape_operations
  /nix/store/rp7ld7k7zk6gxrnyfwp2hi2sban853yv-python3.14-layoutparser-0.3.4/lib/python3.14/site-packages/layoutparser/elements/layout_elements.py:1056: UserWarning: With `strict=False`, both input Quadrilateral objects will be converted to &lt;class &#x27;layoutparser.elements.layout_elements.Rectangle&#x27;&gt; for obtaining the intersection
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_io.py::test_csv - ValueError: Invalid input type for points &lt;class &#x27;str&#x27;&gt;.Please make sure it...
=========== 1 failed, 18 passed, 8 deselected, 11 warnings in 35.56s ===========</pre>
