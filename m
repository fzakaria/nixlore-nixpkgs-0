From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygls: pin at 1.3.1, init at 2.0.0a1
Date: Sun, 24 Aug 2025 12:22:18 +0000
Message-ID: <436449.c3218067340@nixpkgs.nixlore.dev>
In-Reply-To: <436449@nixpkgs.nixlore.dev>
References: <436449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436449#issuecomment-3218067340
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436449`
Commit: `511bcd8bde6bffb25e19415877af53b159c30e12`

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- cmake-language-server
- cmake-language-server.dist
- nginx-language-server
- nginx-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.atopile
- python313Packages.atopile.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- systemd-language-server
- systemd-language-server.dist
- vectorcode
- vectorcode.dist
- vimPlugins.YouCompleteMe
- vimPlugins.vectorcode-nvim
- vscode-extensions.ms-python.python
- ycmd

  :white_check_mark: 8 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- python312Packages.pygls
- python312Packages.pygls.dist
- python313Packages.pygls
- python313Packages.pygls.dist
- textlsp
- textlsp.dist

---

Error logs: `x86_64-linux`

cmake-language-server
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: cmake_language_server
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:10: in <module>
    from pygls.server import LanguageServer
E   ImportError: cannot import name 'LanguageServer' from 'pygls.server' (/nix/store/lqkzy761bjsji75i7kg9320p43h26x4r-python3.13-pygls-2.0.0a1/lib/python3.13/site-packages/pygls/server.py)</pre>

nginx-language-server
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nginx_language_server-0.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/nginx_language_server-0.9.0...OK
Repacking wheel as ./nginx_language_server-0.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nginx_language_server-0.9.0-py3-none-any.whl
  - pygls<2.0.0,>=1.3.1 not satisfied by version 2.0.0a1</pre>

python312Packages.jedi-language-server
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jedi_language_server-0.45.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jedi_language_server-0.45.1-py3-none-any.whl
  - pygls<2.0.0,>=1.1.0 not satisfied by version 2.0.0a1</pre>

python312Packages.pytest-lsp
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pytest_lsp
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <lambda>
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/844l32kz56ahvip6wdkdkxwlbmcjac14-python3.12-pytest-lsp-0.4.3/lib/python3.12/site-packages/pytest_lsp/__init__.py", line 1, in <module>
    from .checks import LspSpecificationWarning
  File "/nix/store/844l32kz56ahvip6wdkdkxwlbmcjac14-python3.12-pytest-lsp-0.4.3/lib/python3.12/site-packages/pytest_lsp/checks.py", line 264, in <module>
    params: types.WorkspaceConfigurationParams,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'lsprotocol.types' has no attribute 'WorkspaceConfigurationParams'</pre>

python312Packages.ufmt
<pre>    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/mock.py", line 1375, in decoration_helper
    arg = exit_stack.enter_context(patching)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/contextlib.py", line 526, in enter_context
    result = _enter(cm)
             ^^^^^^^^^^
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/unittest/mock.py", line 1451, in __enter__
    self.target = self.getter()
                  ^^^^^^^^^^^^^
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/pkgutil.py", line 528, in resolve_name
    result = getattr(result, p)
             ^^^^^^^^^^^^^^^^^^
AttributeError: module 'ufmt' has no attribute 'lsp'

----------------------------------------------------------------------
Ran 28 tests in 2.286s

FAILED (errors=1)</pre>

python313Packages.pytest-lsp
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 1, in <lambda>
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/71b3mpgq0ky4rgrbn91fk2bvc1kb1kbl-python3.13-pytest-lsp-0.4.3/lib/python3.13/site-packages/pytest_lsp/__init__.py", line 1, in <module>
    from .checks import LspSpecificationWarning
  File "/nix/store/71b3mpgq0ky4rgrbn91fk2bvc1kb1kbl-python3.13-pytest-lsp-0.4.3/lib/python3.13/site-packages/pytest_lsp/checks.py", line 264, in <module>
    params: types.WorkspaceConfigurationParams,
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: module 'lsprotocol.types' has no attribute 'WorkspaceConfigurationParams'</pre>

ufmt
<pre>                                ^^^^^
                                keywargs) as (newargs, newkeywargs):
                                ^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/contextlib.py", line 141, in __enter__
    return next(self.gen)
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/mock.py", line 1405, in decoration_helper
    arg = exit_stack.enter_context(patching)
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/contextlib.py", line 530, in enter_context
    result = _enter(cm)
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/unittest/mock.py", line 1481, in __enter__
    self.target = self.getter()
                  ~~~~~~~~~~~^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/pkgutil.py", line 528, in resolve_name
    result = getattr(result, p)
AttributeError: module 'ufmt' has no attribute 'lsp'

----------------------------------------------------------------------
Ran 28 tests in 2.074s

FAILED (errors=1)</pre>

systemd-language-server
<pre>Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The "poetry.dev-dependencies" section is deprecated and will be removed in a future version. Use "poetry.group.dev.dependencies" instead.
Successfully built systemd_language_server-0.3.5-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for systemd_language_server-0.3.5-py3-none-any.whl
  - lxml<6.0.0,>=5.0.0 not satisfied by version 6.0.0
  - pygls<2.0,>=1.3 not satisfied by version 2.0.0a1</pre>
