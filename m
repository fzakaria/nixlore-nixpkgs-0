From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint: 4.0.7 -> 4.1.3
Date: Thu, 29 Oct 2026 00:52:18 +0000
Message-ID: <575066.c6484792269@nixpkgs.nixlore.dev>
In-Reply-To: <575066@nixpkgs.nixlore.dev>
References: <575066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575066#issuecomment-6484792269
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575066`
Commit: `835760b14d4cd3a3427b06d0751e87ccdac85cb8`

---
### `x86_64-linux`

  ❌ 37 packages failed to build:

- aw-watcher-afk
- activitywatch
- python313Packages.diff-cover
- python313Packages.colcon-library-path
- python313Packages.dragonfly
- python313Packages.pylint
- python313Packages.pylint-celery
- python313Packages.pylint-flask
- python313Packages.pylint-odoo
- python313Packages.pylint-plugin-utils
- python313Packages.iplotx
- python313Packages.pylint-django
- python313Packages.pyls-isort
- python313Packages.pyls-memestra
- python313Packages.pylsp-rope
- python313Packages.pynput
- python313Packages.pylsp-mypy
- python313Packages.pynputfix
- python313Packages.pyls-flake8
- python313Packages.pytest-pylint
- python313Packages.python-lsp-black
- python313Packages.pytest-docker
- python313Packages.python-lsp-server
- python313Packages.fontbakery
- python313Packages.python-lsp-ruff
- python313Packages.setuptools-lint
- python313Packages.sagemaker-core
- python314Packages.dragonfly
- python313Packages.sagemaker
- python313Packages.notobuilder
- python313Packages.pyls-spyder
- python314Packages.pylint-odoo
- python314Packages.pylint-django
- python313Packages.pyppeteer-ng
- tuir
- python313Packages.spyder
- sasview

  ✅ 51 packages built:

- cmake-format
- buku
- bitwarden-menu
- cmake-language-server
- conan
- fontbakery
- gup
- keepmenu
- duplicity
- duply
- deja-dup
- nagstamon
- nbqa
- pylint
- openfreebuds
- open-adventure
- pokete
- changedetection-io
- owocr
- python314Packages.colcon-library-path
- python314Packages.diff-cover
- python314Packages.fontbakery
- python314Packages.pylint
- python314Packages.pylint-celery
- python314Packages.pylint-flask
- python314Packages.pylint-plugin-utils
- python314Packages.pyls-isort
- python314Packages.pyls-spyder
- python314Packages.pylsp-mypy
- python314Packages.pylsp-rope
- python314Packages.pynput
- python314Packages.pynputfix
- python314Packages.pyls-flake8
- python314Packages.pyls-memestra
- python314Packages.pytest-pylint
- python314Packages.python-lsp-black
- python314Packages.pytest-docker
- python314Packages.python-lsp-server
- python314Packages.python-lsp-ruff
- python314Packages.setuptools-lint
- python314Packages.sagemaker-core
- ranger
- python314Packages.notobuilder
- remarkable-mouse
- python314Packages.pyppeteer-ng
- sqlfluff
- streamdeck-ui
- python314Packages.iplotx
- python314Packages.spyder
- thonny
- spyder

---

Error logs: `x86_64-linux`

python313Packages.pylint
<pre>E       AssertionError: assert &#x27;🤖 **Effect o...mmit v2.14.2*&#x27; == &#x27;🤖 **Effect o...mmit v2.14.2*&#x27;
E           🤖 **Effect of this PR on checked open source code:** 🤖
E
E
E           **Effect on [astroid](https://github.com/pylint-dev/astroid):**
E
E           New messages:
E           ...
E
E         ...Full output truncated (19 lines hidden), use &#x27;-vv&#x27; to show

tests/testutils/_primer/test_primer.py:159: AssertionError
----------------------------- Captured stdout call -----------------------------
Now emitted:
{&#x27;type&#x27;: &#x27;warning&#x27;, &#x27;module&#x27;: &#x27;astroid.helpers&#x27;, &#x27;obj&#x27;: &#x27;&#x27;, &#x27;line&#x27;: 12, &#x27;column&#x27;: 0, &#x27;endLine&#x27;: 12, &#x27;endColumn&#x27;: 18, &#x27;path&#x27;: &#x27;tests/.pylint_primer_tests/pylint-dev/astroid/astroid/helpers.py&#x27;, &#x27;symbol&#x27;: &#x27;unused-import&#x27;, &#x27;message&#x27;: &#x27;Unused import os&#x27;, &#x27;messageId&#x27;: &#x27;W0611&#x27;, &#x27;confidence&#x27;: &#x27;UNDEFINED&#x27;, &#x27;absolutePath&#x27;: &#x27;tests/.pylint_primer_tests/pylint-dev/astroid/astroid/helpers.py&#x27;}
No longer emitted:
{&#x27;type&#x27;: &#x27;warning&#x27;, &#x27;module&#x27;: &#x27;astroid.helpers&#x27;, &#x27;obj&#x27;: &#x27;&#x27;, &#x27;line&#x27;: 12, &#x27;column&#x27;: 0, &#x27;endLine&#x27;: 12, &#x27;endColumn&#x27;: 18, &#x27;path&#x27;: &#x27;tests/.pylint_primer_tests/pylint-dev/astroid/astroid/helpers.py&#x27;, &#x27;symbol&#x27;: &#x27;unused-variable&#x27;, &#x27;message&#x27;: &quot;Unused variable &#x27;result&#x27;&quot;, &#x27;messageId&#x27;: &#x27;W0612&#x27;, &#x27;confidence&#x27;: &#x27;UNDEFINED&#x27;, &#x27;absolutePath&#x27;: &#x27;tests/.pylint_primer_tests/pylint-dev/astroid/astroid/helpers.py&#x27;}
=========================== short test summary info ============================
FAILED tests/testutils/_primer/test_primer.py::TestPrimer::test_compare[similar_symbols_not_paired] - AssertionError: assert &#x27;🤖 **Effect o...mmit v2.14.2*&#x27; == &#x27;🤖 **Effect o......
=========== 1 failed, 1143 passed, 236 skipped, 5 xfailed in 28.62s ============</pre>

python314Packages.dragonfly
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/6b85m50g4cnn5gb852s2dhijfk3k4sqw-python3.14-dragonfly-0.35.0-dist
checking for references to /build/ in /nix/store/6b85m50g4cnn5gb852s2dhijfk3k4sqw-python3.14-dragonfly-0.35.0-dist...
patching script interpreter paths in /nix/store/6b85m50g4cnn5gb852s2dhijfk3k4sqw-python3.14-dragonfly-0.35.0-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/s8vkzbp09p9cfgimwnvw5kgrmhfa644v-python3.14-dragonfly-0.35.0
checking for references to /build/ in /nix/store/s8vkzbp09p9cfgimwnvw5kgrmhfa644v-python3.14-dragonfly-0.35.0...
patching script interpreter paths in /nix/store/s8vkzbp09p9cfgimwnvw5kgrmhfa644v-python3.14-dragonfly-0.35.0
stripping (with command strip and flags -S -p) in /nix/store/s8vkzbp09p9cfgimwnvw5kgrmhfa644v-python3.14-dragonfly-0.35.0/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: dragonfly
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for dragonfly
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python314Packages.pylint-odoo
<pre>adding &#x27;pylint_odoo/checkers/odoo_addons.py&#x27;
adding &#x27;pylint_odoo/checkers/odoo_base_checker.py&#x27;
adding &#x27;pylint_odoo/checkers/vim_comment.py&#x27;
adding &#x27;pylint_odoo-10.0.8.dist-info/METADATA&#x27;
adding &#x27;pylint_odoo-10.0.8.dist-info/WHEEL&#x27;
adding &#x27;pylint_odoo-10.0.8.dist-info/top_level.txt&#x27;
adding &#x27;pylint_odoo-10.0.8.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pylint_odoo-10.0.8-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pylint_odoo-10.0.8...OK
Repacking wheel as ./pylint_odoo-10.0.8-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pylint_odoo-10.0.8-py3-none-any.whl
  - pylint not installed
  - pylint not installed</pre>

python314Packages.pylint-django
<pre>unpacking source archive /nix/store/y4kfnmc2khx096m4hdldgm579rnjrm0h-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pylint_django-2.8.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pylint_django-2.8.0-py3-none-any.whl
  - pylint not installed</pre>

tuir
<pre>    with codecs.open(data[&#x27;filename&#x27;], &#x27;r+&#x27;, &#x27;utf-8&#x27;) as fp:

tests/test_terminal.py::test_terminal_open_editor[True]
tests/test_terminal.py::test_terminal_open_editor[False]
tests/test_terminal.py::test_terminal_open_editor_error
tests/test_terminal.py::test_terminal_open_editor_error
tests/test_terminal.py::test_terminal_open_editor_error
tests/test_terminal.py::test_terminal_open_editor_error
  /build/source/tuir/terminal.py:768: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(filepath, &#x27;r&#x27;, &#x27;utf-8&#x27;) as fp:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_objects.py::test_patch_webbrowser - AssertionError: assert False
FAILED tests/test_terminal.py::test_terminal_text_input[True] - TypeError: decode() argument &#x27;encoding&#x27; must be str, not MockStdscr
FAILED tests/test_terminal.py::test_terminal_text_input[False] - TypeError: decode() argument &#x27;encoding&#x27; must be str, not MockStdscr
FAILED tests/test_terminal.py::test_terminal_prompt_input[True] - TypeError: decode() argument &#x27;encoding&#x27; must be str, not MockStdscr
FAILED tests/test_terminal.py::test_terminal_prompt_input[False] - TypeError: decode() argument &#x27;encoding&#x27; must be str, not MockStdscr
FAILED tests/test_terminal.py::test_terminal_open_browser_display - _pickle.PicklingError: Can&#x27;t pickle local object &lt;function Terminal.open_br...
===== 6 failed, 326 passed, 2 skipped, 1 xfailed, 12399 warnings in 42.67s =====</pre>
