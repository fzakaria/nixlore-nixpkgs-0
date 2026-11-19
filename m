From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint: 4.1.3 -> 4.1.4
Date: Thu, 19 Nov 2026 07:05:13 +0000
Message-ID: <588428.c7002273470@nixpkgs.nixlore.dev>
In-Reply-To: <588428@nixpkgs.nixlore.dev>
References: <588428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588428#issuecomment-7002273470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588428`
Commit: `3ee5730ecbf384c879f33b4e25667af4b176428d`

---
### `x86_64-linux`

  ❌ 30 packages failed to build:

- python313Packages.diff-cover
- python313Packages.colcon-library-path
- python313Packages.dragonfly2
- python313Packages.pylint
- python313Packages.pylint-celery
- python313Packages.pylint-django
- python313Packages.pylint-flask
- python313Packages.pylint-odoo
- python313Packages.pylint-plugin-utils
- python313Packages.iplotx
- python313Packages.pyls-flake8
- python313Packages.pyls-memestra
- python313Packages.pylsp-mypy
- python313Packages.pylsp-rope
- python313Packages.pynput
- python313Packages.pyls-spyder
- python313Packages.fontbakery
- python313Packages.pytest-pylint
- python313Packages.pynputfix
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-server
- python313Packages.python-lsp-black
- python313Packages.pytest-docker
- python313Packages.setuptools-lint
- python313Packages.sagemaker-core
- python313Packages.sagemaker
- python313Packages.pyls-isort
- python313Packages.notobuilder
- tuir
- python313Packages.spyder

  ✅ 55 packages built:

- cmake-format
- buku
- aw-watcher-afk
- bitwarden-menu
- cmake-language-server
- conan
- fontbakery
- gup
- keepmenu
- duplicity
- activitywatch
- duply
- open-adventure
- deja-dup
- pokete
- pylint
- nbqa
- openfreebuds
- nagstamon
- owocr
- python314Packages.diff-cover
- python314Packages.colcon-library-path
- python314Packages.fontbakery
- python314Packages.dragonfly2
- python314Packages.pylint
- python314Packages.pylint-celery
- python314Packages.pylint-flask
- python314Packages.pylint-odoo
- python314Packages.pylint-plugin-utils
- python314Packages.pylint-django
- python314Packages.pyls-isort
- python314Packages.pyls-flake8
- python314Packages.pyls-spyder
- python314Packages.pylsp-mypy
- python314Packages.pylsp-rope
- python314Packages.pynput
- python314Packages.pynputfix
- python314Packages.pytest-docker
- python314Packages.pytest-pylint
- python314Packages.python-lsp-black
- python314Packages.pyls-memestra
- python314Packages.python-lsp-server
- python314Packages.python-lsp-ruff
- python314Packages.setuptools-lint
- python314Packages.sagemaker-core
- python314Packages.notobuilder
- ranger
- remarkable-mouse
- python314Packages.iplotx
- sqlfluff
- streamdeck-ui
- thonny
- python314Packages.spyder
- spyder
- sasview

---

python313Packages.pylint
<pre>            content = f.read()
        with open(expected_file, encoding=&quot;utf8&quot;) as f:
            expected = f.read()
        # rstrip so the expected.txt can end with a newline
&gt;       assert content == expected.rstrip(&quot;\n&quot;)
E       AssertionError: assert &#x27;🤖 **Effect o...mmit v2.14.2*&#x27; == &#x27;🤖 According ...mmit v2.14.2*&#x27;
E         - 🤖 According to the primer, this change has **no effect** on the checked open source code. 🤖🎉
E         + 🤖 **Effect of this PR on checked open source code:** 🤖
E         +
E         +
E         + **Effect on [astroid](https://github.com/pylint-dev/astroid):**
E         +
E         + Changed messages:...
E
E         ...Full output truncated (8 lines hidden), use &#x27;-vv&#x27; to show

tests/testutils/_primer/test_primer.py:159: AssertionError
=========================== short test summary info ============================
FAILED tests/testutils/_primer/test_primer.py::TestPrimer::test_compare[no_change] - AssertionError: assert &#x27;🤖 **Effect o...mmit v2.14.2*&#x27; == &#x27;🤖 According ......
=========== 1 failed, 1143 passed, 236 skipped, 5 xfailed in 43.80s ============</pre>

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
===== 6 failed, 326 passed, 2 skipped, 1 xfailed, 12399 warnings in 51.03s =====</pre>
