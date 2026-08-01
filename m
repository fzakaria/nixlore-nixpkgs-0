From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 1.14.0 -> 1.16.5
Date: Sat, 01 Aug 2026 16:24:50 +0000
Message-ID: <536749.c5152306901@nixpkgs.nixlore.dev>
In-Reply-To: <536749@nixpkgs.nixlore.dev>
References: <536749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536749#issuecomment-5152306901
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536749`
Commit: `dd3d93c6afa19a9faa08d3827af5572769c8aa3d`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- pipx
- python313Packages.pipx
- python314Packages.pipx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- pipx
- python313Packages.pipx
- python314Packages.pipx

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- pipx
- python313Packages.pipx
- python314Packages.pipx

---

Error logs: `aarch64-darwin`

pipx
<pre>E       AssertionError: assert &#x27;already in the system PATH&#x27; in &#x27;/nix/var/nix/builds/nix-25329-2387366355/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;
E        +  where &#x27;/nix/var/nix/builds/nix-25329-2387366355/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27; = CaptureResult(out=&#x27;/nix/var/nix/builds/nix-25329-2387366355/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;, err=&#x27;&#x27;).out
E        +    where CaptureResult(out=&#x27;/nix/var/nix/builds/nix-25329-2387366355/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;, err=&#x27;&#x27;) = readouterr()
E        +      where readouterr = &lt;_pytest.capture.CaptureFixture object at 0x1039fdbe0&gt;.readouterr

tests/test_ensurepath.py:174: AssertionError
=============================== warnings summary ===============================
tests/test_venv_inspect.py::test_inspect_venv_indexes_distribution_names_once
  /nix/store/i9q7np6h9bwa3ps6937lpwarkqw0izbf-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py:476: DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
    return self.metadata[&#x27;Name&#x27;]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] tests/test_interpreter.py:62: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:80: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:98: Looks for Python.exe
SKIPPED [1] tests/test_main.py:141: man is not installed
SKIPPED [1] tests/test_shared_libs.py:61: Windows-specific test
FAILED tests/test_ensurepath.py::test_ensure_pipx_paths_global_reports_existing_configuration - AssertionError: assert &#x27;already in the system PATH&#x27; in &#x27;/nix/var/nix/builds...
============= 1 failed, 316 passed, 8 skipped, 1 warning in 10.59s =============</pre>

python313Packages.pipx
<pre>E       AssertionError: assert &#x27;already in the system PATH&#x27; in &#x27;/nix/var/nix/builds/nix-79696-49613621/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;
E        +  where &#x27;/nix/var/nix/builds/nix-79696-49613621/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27; = CaptureResult(out=&#x27;/nix/var/nix/builds/nix-79696-49613621/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;, err=&#x27;&#x27;).out
E        +    where CaptureResult(out=&#x27;/nix/var/nix/builds/nix-79696-49613621/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;, err=&#x27;&#x27;) = readouterr()
E        +      where readouterr = &lt;_pytest.capture.CaptureFixture object at 0x107e852b0&gt;.readouterr

tests/test_ensurepath.py:174: AssertionError
=============================== warnings summary ===============================
tests/test_venv_inspect.py::test_inspect_venv_indexes_distribution_names_once
  /nix/store/nvj4m47x6c3n3kqfk70fk5y598x8c4s8-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py:476: DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
    return self.metadata[&#x27;Name&#x27;]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [1] tests/test_main.py:141: man is not installed
SKIPPED [2] tests/test_interpreter.py:62: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:80: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:98: Looks for Python.exe
SKIPPED [1] tests/test_shared_libs.py:61: Windows-specific test
FAILED tests/test_ensurepath.py::test_ensure_pipx_paths_global_reports_existing_configuration - AssertionError: assert &#x27;already in the system PATH&#x27; in &#x27;/nix/var/nix/builds...
============= 1 failed, 316 passed, 8 skipped, 1 warning in 10.38s =============</pre>

python314Packages.pipx
<pre>E       AssertionError: assert &#x27;already in the system PATH&#x27; in &#x27;/nix/var/nix/builds/nix-79715-3205136696/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;
E        +  where &#x27;/nix/var/nix/builds/nix-79715-3205136696/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27; = CaptureResult(out=&#x27;/nix/var/nix/builds/nix-79715-3205136696/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;, err=&#x27;&#x27;).out
E        +    where CaptureResult(out=&#x27;/nix/var/nix/builds/nix-79715-3205136696/.home/.local/bin is already in the\n    system PATH configuration.\n\nOtherwise pipx is ready to go! ✨ 🌟 ✨\n&#x27;, err=&#x27;&#x27;) = readouterr()
E        +      where readouterr = &lt;_pytest.capture.CaptureFixture object at 0x10d062510&gt;.readouterr

tests/test_ensurepath.py:174: AssertionError
=============================== warnings summary ===============================
tests/test_venv_inspect.py::test_inspect_venv_indexes_distribution_names_once
  /nix/store/i9q7np6h9bwa3ps6937lpwarkqw0izbf-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py:476: DeprecationWarning: Implicit None on return values is deprecated and will raise KeyErrors.
    return self.metadata[&#x27;Name&#x27;]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [2] tests/test_interpreter.py:62: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:80: Looks for Python.exe
SKIPPED [2] tests/test_interpreter.py:98: Looks for Python.exe
SKIPPED [1] tests/test_main.py:141: man is not installed
SKIPPED [1] tests/test_shared_libs.py:61: Windows-specific test
FAILED tests/test_ensurepath.py::test_ensure_pipx_paths_global_reports_existing_configuration - AssertionError: assert &#x27;already in the system PATH&#x27; in &#x27;/nix/var/nix/builds...
============= 1 failed, 316 passed, 8 skipped, 1 warning in 10.44s =============</pre>
