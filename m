From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 14:04:48 +0000
Message-ID: <471049.c3660700603@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3660700603
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471049`
Commit: [`c163b1e94f4097413e81298902001f9b6cfbf237`](https://github.com/NixOS/nixpkgs/commit/c163b1e94f4097413e81298902001f9b6cfbf237) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c163b1e94f4097413e81298902001f9b6cfbf237..pull/471049/head))
Merge: [`89d5cc7211f57c58f00412c1d1be67b061e67780`](https://github.com/NixOS/nixpkgs/commit/89d5cc7211f57c58f00412c1d1be67b061e67780)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/20259025550

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `x86_64-linux`

python312Packages.fastcan
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533
  /nix/store/psdyxmfqfgci9zg0jg2wd93dph86dmz8-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>

python313Packages.fastcan
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533
  /nix/store/1amh23481gd0d8604d5mlxj3fiba3sg3-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `aarch64-linux`

python312Packages.fastcan
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../nix/store/qrali8ykpzbqfngwljmh6a14jdjpmb9n-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533
  /nix/store/qrali8ykpzbqfngwljmh6a14jdjpmb9n-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>

python313Packages.fastcan
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533
  /nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>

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
<pre>Check whether the following modules can be imported: fastcan
pythonImportsCheckPhase completed in 50 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-22837-3090335532/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../../store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533
  /nix/store/10qbm884hnign19j4zfaxwiyw1pf16kj-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.03s ==============================</pre>

python313Packages.fastcan
<pre>Check whether the following modules can be imported: fastcan
pythonImportsCheckPhase completed in 50 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-22837-3090335533/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../../store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533
  /nix/store/1c4312acvqqam02x5xmfzxqi80xsk1xx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.02s ==============================</pre>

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
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.12.12, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-7773-2622363655/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../../store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533
  /nix/store/bdghf5p7l2mnv7wx6l6mz5x65mla7gvl-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>

python313Packages.fastcan
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform darwin -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/build/nix-7773-2622363654/source
configfile: pyproject.toml
collecting ...
collected 0 items

=============================== warnings summary ===============================
../../../store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533
  /nix/store/m5hrx2ah4vfvys1vr56gafcr7mp00z5j-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1533: PytestConfigWarning: No files were found in testpaths; consider removing or adjusting your testpaths configuration. Searching recursively from the current directory instead.
    self.args, self.args_source = self._decide_args(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================== 1 warning in 0.01s ==============================</pre>
