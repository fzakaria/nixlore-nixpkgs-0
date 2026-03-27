From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autodocsumm: 0.2.14 -> 0.2.15
Date: Fri, 27 Mar 2026 18:24:01 +0000
Message-ID: <504084.c4144445112@nixpkgs.nixlore.dev>
In-Reply-To: <504084@nixpkgs.nixlore.dev>
References: <504084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504084#issuecomment-4144445112
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#504084](https://github.com/NixOS/nixpkgs/pull/504084)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504084`
Commit: [`fd3864d82f5e3cd025f79d29a148f0ded3cd36de`](https://github.com/NixOS/nixpkgs/commit/fd3864d82f5e3cd025f79d29a148f0ded3cd36de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd3864d82f5e3cd025f79d29a148f0ded3cd36de..pull/504084/head))
Merge: [`108305ed78ceb6a1203ffc717019b7001c332314`](https://github.com/NixOS/nixpkgs/commit/108305ed78ceb6a1203ffc717019b7001c332314)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23661054826

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 4 packages built:

- python313Packages.autodocsumm
- python313Packages.autodocsumm.dist
- python314Packages.autodocsumm
- python314Packages.autodocsumm.dist

---

Error logs: `x86_64-linux`

python313Packages.sphinx-toolbox
<pre>Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/layout.py -&gt; sphinx_toolbox/latex/layout.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/succinct_seealso.py -&gt; sphinx_toolbox/latex/succinct_seealso.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/__init__.py -&gt; sphinx_toolbox/latex/__init__.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/toc.py -&gt; sphinx_toolbox/latex/toc.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/py.typed -&gt; sphinx_toolbox/py.typed
Writing sphinx_toolbox-4.1.2.dist-info/LICENSE
Writing sphinx_toolbox-4.1.2.dist-info/entry_points.txt
Writing sphinx_toolbox-4.1.2.dist-info/METADATA
Writing sphinx_toolbox-4.1.2.dist-info/WHEEL
Writing sphinx_toolbox-4.1.2.dist-info/RECORD
Wheel created at /build/sphinx_toolbox-4.1.2/dist/sphinx_toolbox-4.1.2-py3-none-any.whl
Successfully built sphinx_toolbox-4.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 4 packages built:

- python313Packages.autodocsumm
- python313Packages.autodocsumm.dist
- python314Packages.autodocsumm
- python314Packages.autodocsumm.dist

---

Error logs: `aarch64-linux`

python313Packages.sphinx-toolbox
<pre>Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/layout.py -&gt; sphinx_toolbox/latex/layout.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/succinct_seealso.py -&gt; sphinx_toolbox/latex/succinct_seealso.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/__init__.py -&gt; sphinx_toolbox/latex/__init__.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/toc.py -&gt; sphinx_toolbox/latex/toc.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/py.typed -&gt; sphinx_toolbox/py.typed
Writing sphinx_toolbox-4.1.2.dist-info/LICENSE
Writing sphinx_toolbox-4.1.2.dist-info/entry_points.txt
Writing sphinx_toolbox-4.1.2.dist-info/METADATA
Writing sphinx_toolbox-4.1.2.dist-info/WHEEL
Writing sphinx_toolbox-4.1.2.dist-info/RECORD
Wheel created at /build/sphinx_toolbox-4.1.2/dist/sphinx_toolbox-4.1.2-py3-none-any.whl
Successfully built sphinx_toolbox-4.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 4 packages built:

- python313Packages.autodocsumm
- python313Packages.autodocsumm.dist
- python314Packages.autodocsumm
- python314Packages.autodocsumm.dist

---

Error logs: `x86_64-darwin`

python313Packages.sphinx-toolbox
<pre>Copying /nix/build/nix-26842-1067583170/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/typehints.py -&gt; sphinx_toolbox/more_autodoc/typehints.py
Copying /nix/build/nix-26842-1067583170/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/regex.py -&gt; sphinx_toolbox/more_autodoc/regex.py
Copying /nix/build/nix-26842-1067583170/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/column_widths.py -&gt; sphinx_toolbox/more_autosummary/column_widths.py
Copying /nix/build/nix-26842-1067583170/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/__init__.py -&gt; sphinx_toolbox/more_autosummary/__init__.py
Copying /nix/build/nix-26842-1067583170/sphinx_toolbox-4.1.2/sphinx_toolbox/py.typed -&gt; sphinx_toolbox/py.typed
Writing sphinx_toolbox-4.1.2.dist-info/LICENSE
Writing sphinx_toolbox-4.1.2.dist-info/entry_points.txt
Writing sphinx_toolbox-4.1.2.dist-info/METADATA
Writing sphinx_toolbox-4.1.2.dist-info/WHEEL
Writing sphinx_toolbox-4.1.2.dist-info/RECORD
Wheel created at /nix/build/nix-26842-1067583170/sphinx_toolbox-4.1.2/dist/sphinx_toolbox-4.1.2-py3-none-any.whl
Successfully built sphinx_toolbox-4.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>

python314Packages.sphinx-toolbox
<pre>Copying /nix/build/nix-26842-1067583169/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/typehints.py -&gt; sphinx_toolbox/more_autodoc/typehints.py
Copying /nix/build/nix-26842-1067583169/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/regex.py -&gt; sphinx_toolbox/more_autodoc/regex.py
Copying /nix/build/nix-26842-1067583169/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/column_widths.py -&gt; sphinx_toolbox/more_autosummary/column_widths.py
Copying /nix/build/nix-26842-1067583169/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/__init__.py -&gt; sphinx_toolbox/more_autosummary/__init__.py
Copying /nix/build/nix-26842-1067583169/sphinx_toolbox-4.1.2/sphinx_toolbox/py.typed -&gt; sphinx_toolbox/py.typed
Writing sphinx_toolbox-4.1.2.dist-info/LICENSE
Writing sphinx_toolbox-4.1.2.dist-info/entry_points.txt
Writing sphinx_toolbox-4.1.2.dist-info/METADATA
Writing sphinx_toolbox-4.1.2.dist-info/WHEEL
Writing sphinx_toolbox-4.1.2.dist-info/RECORD
Wheel created at /nix/build/nix-26842-1067583169/sphinx_toolbox-4.1.2/dist/sphinx_toolbox-4.1.2-py3-none-any.whl
Successfully built sphinx_toolbox-4.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 4 packages built:

- python313Packages.autodocsumm
- python313Packages.autodocsumm.dist
- python314Packages.autodocsumm
- python314Packages.autodocsumm.dist

---

Error logs: `aarch64-darwin`

python313Packages.sphinx-toolbox
<pre>Copying /nix/build/nix-5160-220850905/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/typehints.py -&gt; sphinx_toolbox/more_autodoc/typehints.py
Copying /nix/build/nix-5160-220850905/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/regex.py -&gt; sphinx_toolbox/more_autodoc/regex.py
Copying /nix/build/nix-5160-220850905/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/column_widths.py -&gt; sphinx_toolbox/more_autosummary/column_widths.py
Copying /nix/build/nix-5160-220850905/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/__init__.py -&gt; sphinx_toolbox/more_autosummary/__init__.py
Copying /nix/build/nix-5160-220850905/sphinx_toolbox-4.1.2/sphinx_toolbox/py.typed -&gt; sphinx_toolbox/py.typed
Writing sphinx_toolbox-4.1.2.dist-info/LICENSE
Writing sphinx_toolbox-4.1.2.dist-info/entry_points.txt
Writing sphinx_toolbox-4.1.2.dist-info/METADATA
Writing sphinx_toolbox-4.1.2.dist-info/WHEEL
Writing sphinx_toolbox-4.1.2.dist-info/RECORD
Wheel created at /nix/build/nix-5160-220850905/sphinx_toolbox-4.1.2/dist/sphinx_toolbox-4.1.2-py3-none-any.whl
Successfully built sphinx_toolbox-4.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>

python314Packages.sphinx-toolbox
<pre>Copying /nix/build/nix-5160-220850904/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/typehints.py -&gt; sphinx_toolbox/more_autodoc/typehints.py
Copying /nix/build/nix-5160-220850904/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/regex.py -&gt; sphinx_toolbox/more_autodoc/regex.py
Copying /nix/build/nix-5160-220850904/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/column_widths.py -&gt; sphinx_toolbox/more_autosummary/column_widths.py
Copying /nix/build/nix-5160-220850904/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/__init__.py -&gt; sphinx_toolbox/more_autosummary/__init__.py
Copying /nix/build/nix-5160-220850904/sphinx_toolbox-4.1.2/sphinx_toolbox/py.typed -&gt; sphinx_toolbox/py.typed
Writing sphinx_toolbox-4.1.2.dist-info/LICENSE
Writing sphinx_toolbox-4.1.2.dist-info/entry_points.txt
Writing sphinx_toolbox-4.1.2.dist-info/METADATA
Writing sphinx_toolbox-4.1.2.dist-info/WHEEL
Writing sphinx_toolbox-4.1.2.dist-info/RECORD
Wheel created at /nix/build/nix-5160-220850904/sphinx_toolbox-4.1.2/dist/sphinx_toolbox-4.1.2-py3-none-any.whl
Successfully built sphinx_toolbox-4.1.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>
