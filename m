From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: 1.10.0 -> 2.0.1
Date: Tue, 04 Aug 2026 21:51:31 +0000
Message-ID: <543807.c5185031264@nixpkgs.nixlore.dev>
In-Reply-To: <543807@nixpkgs.nixlore.dev>
References: <543807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543807#issuecomment-5185031264
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 543807`
Commit: `c99419b3ff82019ea2045ff19521ed7c13d3f51a`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- angr-management
- angr-management.dist
- python313Packages.angr
- python313Packages.angr.dist
- python313Packages.angrcli
- python313Packages.angrcli.dist
- python313Packages.angrop
- python313Packages.angrop.dist
- python313Packages.habitipy
- python313Packages.habitipy.dist
- python314Packages.angr
- python314Packages.angr.dist
- python314Packages.angrcli
- python314Packages.angrcli.dist
- python314Packages.angrop
- python314Packages.angrop.dist
- python314Packages.habitipy
- python314Packages.habitipy.dist

  :white_check_mark: 32 packages built:

- adenum
- copier
- copier.dist
- flexget
- flexget.dist
- pwntools
- pwntools.dist
- python313Packages.copier
- python313Packages.copier-template-tester
- python313Packages.copier-template-tester.dist
- python313Packages.copier.dist
- python313Packages.plumbum
- python313Packages.plumbum.dist
- python313Packages.pwntools
- python313Packages.pwntools.dist
- python313Packages.rpyc
- python313Packages.rpyc.dist
- python313Packages.streamcontroller-plugin-tools
- python313Packages.streamcontroller-plugin-tools.dist
- python314Packages.copier
- python314Packages.copier-template-tester
- python314Packages.copier-template-tester.dist
- python314Packages.copier.dist
- python314Packages.plumbum
- python314Packages.plumbum.dist
- python314Packages.pwntools
- python314Packages.pwntools.dist
- python314Packages.rpyc
- python314Packages.rpyc.dist
- python314Packages.streamcontroller-plugin-tools
- python314Packages.streamcontroller-plugin-tools.dist
- streamcontroller

---

Error logs: `x86_64-linux`

python313Packages.angr
<pre>    ~~~~^^
  File &quot;/nix/store/sz6128rgqgf4pmrsjkajjmm4byykb5gc-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sz6128rgqgf4pmrsjkajjmm4byykb5gc-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/gnfrcq8mgzlshrw60qk02gh4jq4crmag-python3.13-setuptools-83.0.0/lib/python3.13/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python313Packages.habitipy
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1395, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/n9jilc02jphl687dfhv7baxicifc3yxh-python3.13-habitipy-0.3.3/lib/python3.13/site-packages/habitipy/__init__.py&quot;, line 5, in &lt;module&gt;
    from .api import Habitipy
  File &quot;/nix/store/n9jilc02jphl687dfhv7baxicifc3yxh-python3.13-habitipy-0.3.3/lib/python3.13/site-packages/habitipy/api.py&quot;, line 17, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python314Packages.angr
<pre>    ~~~~^^
  File &quot;/nix/store/zqsnrcfic77hc6v3hzycb7bl6qfp0fwv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 373, in main
    json_out[&quot;return_val&quot;] = hook(**hook_input[&quot;kwargs&quot;])
                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/zqsnrcfic77hc6v3hzycb7bl6qfp0fwv-python3.14-pyproject-hooks-1.2.0/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 143, in get_requires_for_build_wheel
    return hook(config_settings)
  File &quot;/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 333, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/fkfl68z8s63y73y66398j7jrzvqdsddp-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 20, in &lt;module&gt;
Exception: angr requires setuptools-rust to build

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

python314Packages.habitipy
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/jnjnaim0k9nqy099avj9n4w7aips9jpj-python3.14-habitipy-0.3.3/lib/python3.14/site-packages/habitipy/__init__.py&quot;, line 5, in &lt;module&gt;
    from .api import Habitipy
  File &quot;/nix/store/jnjnaim0k9nqy099avj9n4w7aips9jpj-python3.14-habitipy-0.3.3/lib/python3.14/site-packages/habitipy/api.py&quot;, line 17, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>
