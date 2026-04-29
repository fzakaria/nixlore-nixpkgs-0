From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cssutils: 2.14.0 -> 2.15.0
Date: Wed, 29 Apr 2026 03:30:23 +0000
Message-ID: <514467.c4340623353@nixpkgs.nixlore.dev>
In-Reply-To: <514467@nixpkgs.nixlore.dev>
References: <514467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514467#issuecomment-4340623353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514467`
Commit: `4d387c2ed01118b8322923b70ad199787784b0f6`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx-toolbox
- python313Packages.sphinx-toolbox.dist
- python314Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox.dist

  :white_check_mark: 28 packages built:

- gnomecast
- gnomecast.dist
- pretalx
- pretalx.dist
- pretalx.static
- python313Packages.cssutils
- python313Packages.cssutils.dist
- python313Packages.dict2css
- python313Packages.dict2css.dist
- python313Packages.premailer
- python313Packages.premailer.dist
- python313Packages.pycaption
- python313Packages.pycaption.dist
- python313Packages.tinycss
- python313Packages.tinycss.dist
- python314Packages.cssutils
- python314Packages.cssutils.dist
- python314Packages.dict2css
- python314Packages.dict2css.dist
- python314Packages.premailer
- python314Packages.premailer.dist
- python314Packages.pycaption
- python314Packages.pycaption.dist
- python314Packages.tinycss
- python314Packages.tinycss.dist
- slobdict
- whoogle-search
- whoogle-search.dist

---

Error logs: `x86_64-linux`

python313Packages.sphinx-toolbox
<pre>Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/github/__init__.py -&gt; sphinx_toolbox/github/__init__.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/github/issues.py -&gt; sphinx_toolbox/github/issues.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/github/repos_and_users.py -&gt; sphinx_toolbox/github/repos_and_users.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/column_widths.py -&gt; sphinx_toolbox/more_autosummary/column_widths.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autosummary/__init__.py -&gt; sphinx_toolbox/more_autosummary/__init__.py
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
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>

python314Packages.sphinx-toolbox
<pre>Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/more_autodoc/overloads.py -&gt; sphinx_toolbox/more_autodoc/overloads.py
Copying /build/sphinx_toolbox-4.1.2/sphinx_toolbox/latex/layout.py -&gt; sphinx_toolbox/latex/layout.py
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
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sphinx_toolbox-4.1.2-py3-none-any.whl
  - ruamel-yaml&lt;=0.18.16,&gt;=0.16.12 not satisfied by version 0.19.1
  - sphinx-tabs&lt;=3.4.7,&gt;=1.2.1 not satisfied by version 3.5.0</pre>
