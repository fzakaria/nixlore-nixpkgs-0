From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: init at 0.3.0
Date: Sat, 08 Aug 2026 11:30:39 +0000
Message-ID: <550442.c5225908151@nixpkgs.nixlore.dev>
In-Reply-To: <550442@nixpkgs.nixlore.dev>
References: <550442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550442#issuecomment-5225908151
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550442 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f8c785e92b6be8740764aeedcfa186693e188ab3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.nccl4py
- python314Packages.nccl4py

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

python313Packages.nccl4py
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.14, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source/bindings/nccl4py
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../../../nix/store/6hgkgy9ka3h3zshn28f0qgmbmvc8d5gv-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1624
  /nix/store/6hgkgy9ka3h3zshn28f0qgmbmvc8d5gv-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/config/__init__.py:1624: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>

python314Packages.nccl4py
<pre>Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.14.6, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source/bindings/nccl4py
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../../../nix/store/qlw157v4jw1k1w4c7a041lxz7w0ajxx7-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1624
  /nix/store/qlw157v4jw1k1w4c7a041lxz7w0ajxx7-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1624: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>
