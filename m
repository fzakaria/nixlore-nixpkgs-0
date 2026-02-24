From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.approvaltests: 17.1.0 -> 17.1.1
Date: Tue, 24 Feb 2026 05:04:25 +0000
Message-ID: <493487.c3949072055@nixpkgs.nixlore.dev>
In-Reply-To: <493487@nixpkgs.nixlore.dev>
References: <493487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493487#issuecomment-3949072055
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493487`
Commit: `c0ea5abf9dd0901ef6e7b27e84d535052af5a2b7`

---
### `aarch64-darwin`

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

Error logs: `aarch64-darwin`

python313Packages.robotframework-databaselibrary
<pre>        ^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/pyprojecttoml.py&quot;, line 294, in _expand_directive
    return _expand.read_attr(directive[&quot;attr&quot;], package_dir, root_dir)
           ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/expand.py&quot;, line 190, in read_attr
    module = _load_spec(spec, module_name)
  File &quot;/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/config/expand.py&quot;, line 211, in _load_spec
    spec.loader.exec_module(module)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/b/5jxc02ax5ks57dyz8mjsxb3d6m/source/src/DatabaseLibrary/__init__.py&quot;, line 19, in &lt;module&gt;
    from DatabaseLibrary.query import Query
  File &quot;/nix/var/nix/b/5jxc02ax5ks57dyz8mjsxb3d6m/source/src/DatabaseLibrary/query.py&quot;, line 21, in &lt;module&gt;
    import sqlparse
ModuleNotFoundError: No module named &#x27;sqlparse&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.robotframework-databaselibrary
<pre>        ^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/h7ilfinldc9r0wz0isrfhvwfgr54xvzg-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/pyprojecttoml.py&quot;, line 294, in _expand_directive
    return _expand.read_attr(directive[&quot;attr&quot;], package_dir, root_dir)
           ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/h7ilfinldc9r0wz0isrfhvwfgr54xvzg-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/expand.py&quot;, line 190, in read_attr
    module = _load_spec(spec, module_name)
  File &quot;/nix/store/h7ilfinldc9r0wz0isrfhvwfgr54xvzg-python3.14-setuptools-80.10.1/lib/python3.14/site-packages/setuptools/config/expand.py&quot;, line 211, in _load_spec
    spec.loader.exec_module(module)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/var/nix/b/00mzcj846069bb4xp8miiqxcv0/source/src/DatabaseLibrary/__init__.py&quot;, line 19, in &lt;module&gt;
    from DatabaseLibrary.query import Query
  File &quot;/nix/var/nix/b/00mzcj846069bb4xp8miiqxcv0/source/src/DatabaseLibrary/query.py&quot;, line 21, in &lt;module&gt;
    import sqlparse
ModuleNotFoundError: No module named &#x27;sqlparse&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
