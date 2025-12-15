From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Mon, 15 Dec 2025 16:07:04 +0000
Message-ID: <471049.c3656443157@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3656443157
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471049`
Commit: [`d3552757b7c00de553ebc5a5e77883521521659a`](https://github.com/NixOS/nixpkgs/commit/d3552757b7c00de553ebc5a5e77883521521659a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3552757b7c00de553ebc5a5e77883521521659a..pull/471049/head))
Merge: [`6cdb9f7fc9b6e6b763a8ac6354166d5185e264f3`](https://github.com/NixOS/nixpkgs/commit/6cdb9f7fc9b6e6b763a8ac6354166d5185e264f3)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/20238535315

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `x86_64-darwin`

python312Packages.fastcan
<pre>pythonImportsCheckPhase completed in 56 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest ../build/source/tests/
============================= test session starts ==============================
platform darwin -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /private/tmp
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: cache could not write path /private/tmp/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/private/tmp/.pytest_cache/v/cache/nodeids&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.00s ==============================
ERROR: file or directory not found: ../build/source/tests/
</pre>

python313Packages.fastcan
<pre>Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
pythonImportsCheckPhase completed in 56 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest ../build/source/tests/
============================= test session starts ==============================
platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /private/tmp
collecting ...
collected 0 items

============================ no tests ran in 0.01s =============================
ERROR: file or directory not found: ../build/source/tests/
</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `aarch64-darwin`

python312Packages.fastcan
<pre>Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest ../build/source/tests/
============================= test session starts ==============================
platform darwin -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /private/tmp
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /private/tmp/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/private/tmp/pytest-cache-files-sp76o90z&#x27; -&gt; &#x27;/private/tmp/.pytest_cache&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.00s ==============================
ERROR: file or directory not found: ../build/source/tests/
</pre>

python313Packages.fastcan
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest ../build/source/tests/
============================= test session starts ==============================
platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /private/tmp
collecting ...
collected 0 items

============================ no tests ran in 0.00s =============================
ERROR: file or directory not found: ../build/source/tests/
</pre>
