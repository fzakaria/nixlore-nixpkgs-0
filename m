From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.approvaltests: 17.1.1 -> 17.2.1
Date: Tue, 17 Mar 2026 04:35:15 +0000
Message-ID: <500627.c4072278832@nixpkgs.nixlore.dev>
In-Reply-To: <500627@nixpkgs.nixlore.dev>
References: <500627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500627#issuecomment-4072278832
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500627`
Commit: `ee3843cd37d7af97f05c4b49f103932e53da7d69`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-databaselibrary.dist
- python314Packages.robotframework-databaselibrary
- python314Packages.robotframework-databaselibrary.dist

  :white_check_mark: 24 packages built:

- python313Packages.approval-utilities
- python313Packages.approval-utilities.dist
- python313Packages.approvaltests
- python313Packages.approvaltests.dist
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-assertion-engine.dist
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-pythonlibcore.dist
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-selenium2library.dist
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-seleniumlibrary.dist
- python314Packages.approval-utilities
- python314Packages.approval-utilities.dist
- python314Packages.approvaltests
- python314Packages.approvaltests.dist
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-assertion-engine.dist
- python314Packages.robotframework-pythonlibcore
- python314Packages.robotframework-pythonlibcore.dist
- python314Packages.robotframework-selenium2library
- python314Packages.robotframework-selenium2library.dist
- python314Packages.robotframework-seleniumlibrary
- python314Packages.robotframework-seleniumlibrary.dist

---

Error logs: `x86_64-linux`

python313Packages.robotframework-databaselibrary
<pre>        ^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/pyprojecttoml.py&quot;, line 294, in _expand_directive
    return _expand.read_attr(directive[&quot;attr&quot;], package_dir, root_dir)
           ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/expand.py&quot;, line 190, in read_attr
    module = _load_spec(spec, module_name)
  File &quot;/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/expand.py&quot;, line 211, in _load_spec
    spec.loader.exec_module(module)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/build/source/src/DatabaseLibrary/__init__.py&quot;, line 19, in &lt;module&gt;
    from DatabaseLibrary.query import Query
  File &quot;/build/source/src/DatabaseLibrary/query.py&quot;, line 21, in &lt;module&gt;
    import sqlparse
ModuleNotFoundError: No module named &#x27;sqlparse&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.robotframework-databaselibrary
<pre>        ^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/pyprojecttoml.py&quot;, line 294, in _expand_directive
    return _expand.read_attr(directive[&quot;attr&quot;], package_dir, root_dir)
           ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/expand.py&quot;, line 190, in read_attr
    module = _load_spec(spec, module_name)
  File &quot;/nix/store/1ka308382jpbyxryikmfn0misl56smr3-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/expand.py&quot;, line 211, in _load_spec
    spec.loader.exec_module(module)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/build/source/src/DatabaseLibrary/__init__.py&quot;, line 19, in &lt;module&gt;
    from DatabaseLibrary.query import Query
  File &quot;/build/source/src/DatabaseLibrary/query.py&quot;, line 21, in &lt;module&gt;
    import sqlparse
ModuleNotFoundError: No module named &#x27;sqlparse&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
