From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: clean up dependencies
Date: Wed, 07 Jan 2026 16:12:54 +0000
Message-ID: <477777.c3719626654@nixpkgs.nixlore.dev>
In-Reply-To: <477777@nixpkgs.nixlore.dev>
References: <477777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477777#issuecomment-3719626654
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477777`
Commit: `3f28381ed832489028255a31118f72f0966a6475`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 8 packages built:

- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist

---

Error logs: `x86_64-linux`

python313Packages.gradio
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
test/components/test_dataframe.py:5: in &lt;module&gt;
    import polars as pl
E   ModuleNotFoundError: No module named &#x27;polars&#x27;
=============================== warnings summary ===============================
../../nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/b8qii7jl15264p3j9wjvp6rp8cqhjl6y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: GRADIO_ANALYTICS_ENABLED

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

client/python/test/test_utils.py:26
  /build/source/client/python/test/test_utils.py:26: PytestCollectionWarning: cannot collect test class &#x27;TestEnum&#x27; because it has a __init__ constructor (from: client/python/test/test_utils.py)
    class TestEnum(Enum):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR test/components/test_dataframe.py
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========================= 2 warnings, 1 error in 3.06s =========================</pre>
