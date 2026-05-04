From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxcontrib-bibtex: fix tests broken by docutils 0.22
Date: Mon, 04 May 2026 12:06:42 +0000
Message-ID: <516126.c4370878837@nixpkgs.nixlore.dev>
In-Reply-To: <516126@nixpkgs.nixlore.dev>
References: <516126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516126#issuecomment-4370878837
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516126`
Commit: `a5a9158c5ca329711bd7280b678cf7310bd20e0c`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx-jupyterbook-latex
- python313Packages.sphinx-jupyterbook-latex.dist
- python314Packages.sphinx-jupyterbook-latex
- python314Packages.sphinx-jupyterbook-latex.dist

  :white_check_mark: 4 packages built:

- python313Packages.sphinxcontrib-bibtex
- python313Packages.sphinxcontrib-bibtex.dist
- python314Packages.sphinxcontrib-bibtex
- python314Packages.sphinxcontrib-bibtex.dist

---

Error logs: `x86_64-linux`

python313Packages.sphinx-jupyterbook-latex
<pre>stripping (with command strip and flags -S -p) in  /nix/store/jrdv1vv8bcmi50m9yivrc7nfyimrj17k-python3.13-sphinx-jupyterbook-latex-1.0.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/h1jx5rwl3r8l55nh8cjv04vq8n95anny-python3.13-sphinx-jupyterbook-latex-1.0.0-dist
checking for references to /build/ in /nix/store/h1jx5rwl3r8l55nh8cjv04vq8n95anny-python3.13-sphinx-jupyterbook-latex-1.0.0-dist...
patching script interpreter paths in /nix/store/h1jx5rwl3r8l55nh8cjv04vq8n95anny-python3.13-sphinx-jupyterbook-latex-1.0.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sphinx_jupyterbook_latex
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:10: in &lt;module&gt;
    from sphinx.testing.path import path
E   ModuleNotFoundError: No module named &#x27;sphinx.testing.path&#x27;</pre>

python314Packages.sphinx-jupyterbook-latex
<pre>stripping (with command strip and flags -S -p) in  /nix/store/i3q0hbmnzyigj30gscz0s1bixl0fa0bf-python3.14-sphinx-jupyterbook-latex-1.0.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/943li7ghlnxvc3m9vlndjkym4b9a0f6x-python3.14-sphinx-jupyterbook-latex-1.0.0-dist
checking for references to /build/ in /nix/store/943li7ghlnxvc3m9vlndjkym4b9a0f6x-python3.14-sphinx-jupyterbook-latex-1.0.0-dist...
patching script interpreter paths in /nix/store/943li7ghlnxvc3m9vlndjkym4b9a0f6x-python3.14-sphinx-jupyterbook-latex-1.0.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sphinx_jupyterbook_latex
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest &#x27;/build/source/tests/conftest.py&#x27;.
tests/conftest.py:10: in &lt;module&gt;
    from sphinx.testing.path import path
E   ModuleNotFoundError: No module named &#x27;sphinx.testing.path&#x27;</pre>
