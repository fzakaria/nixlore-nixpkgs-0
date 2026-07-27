From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rich-rst: 2.0.2 -> 2.1.0
Date: Mon, 27 Jul 2026 13:05:50 +0000
Message-ID: <538518.c5091664005@nixpkgs.nixlore.dev>
In-Reply-To: <538518@nixpkgs.nixlore.dev>
References: <538518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538518#issuecomment-5091664005
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538518`
Commit: `4db391310c4fbba099f0683f83cf7feb6cbb9d9e`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- mcp-nixos
- python313Packages.emmiai-noether
- python314Packages.emmiai-noether

  :white_check_mark: 31 packages built:

- ark-pixel-font
- bambuddy
- connect-box
- ghcherry
- ha-mcp
- music-assistant
- oterm
- past-time
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pyvista
- python313Packages.rich-rst
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.gstools
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pylitterbot
- python314Packages.pyvista
- python314Packages.rich-rst
- rich-cli
- tests.home-assistant-components.litterrobot

---

mcp-nixos
<pre>        if text_file is None:
            pytest.skip(&quot;no small text file found in first store entry&quot;)

        result = await _store_read(text_file, 2000)
&gt;       assert &quot;Error&quot; not in result
E       assert &#x27;Error&#x27; not in &#x27;File: /nix/...olError&quot;,\n)&#x27;
E
E         &#x27;Error&#x27; is contained here:
E           File: /nix/store/01j633bb0czciw8y4gz8ggy7qsal6xjm-python3.14-h11-0.16.0/lib/python3.14/site-packages/h11/__init__.py
E           Size: 1.5 KB
E
E           # A highish-level implementation of the HTTP/1.1 wire protocol (RFC 7230),
E           # containing no networking code at all, loosely modelled on hyper-h2&#x27;s generic...
E
E         ...Full output truncated (62 lines hidden), use &#x27;-vv&#x27; to show

tests/test_store.py:264: AssertionError
=========================== short test summary info ============================
FAILED tests/test_store.py::TestStoreReadTextFile::test_read_text_file - assert &#x27;Error&#x27; not in &#x27;File: /nix/...olError&quot;,\n)&#x27;
================= 1 failed, 282 passed, 1 deselected in 3.30s ==================</pre>

python313Packages.emmiai-noether
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: noether
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;emmiai-noether&#x27; derivation has version &#x27;2026.4.0&#x27; but .dist-info/METADATA specifies version &#x27;2.0.0&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

No new failures.
