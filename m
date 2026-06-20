From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint: 4.0.5 -> 4.0.6
Date: Sat, 20 Jun 2026 02:45:48 +0000
Message-ID: <532179.c4756102100@nixpkgs.nixlore.dev>
In-Reply-To: <532179@nixpkgs.nixlore.dev>
References: <532179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532179#issuecomment-4756102100
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532179`
Commit: `4c7e224a8a5a4becb63fb51b354195b39940d1fa`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- conan

  :white_check_mark: 81 packages built:

- activitywatch
- aw-watcher-afk
- bitwarden-menu
- buku
- changedetection-io
- cmake-format
- cmake-language-server
- deja-dup
- duplicity
- duply
- gup
- keepmenu
- nagstamon
- nbqa
- open-adventure
- openfreebuds
- owocr
- pokete
- pylint (python313Packages.pylint)
- python313Packages.colcon-library-path
- python313Packages.diff-cover
- python313Packages.dragonfly
- python313Packages.iplotx
- python313Packages.lerobot
- python313Packages.pylint-celery
- python313Packages.pylint-django
- python313Packages.pylint-flask
- python313Packages.pylint-odoo
- python313Packages.pylint-plugin-utils
- python313Packages.pyls-flake8
- python313Packages.pyls-isort
- python313Packages.pyls-memestra
- python313Packages.pyls-spyder
- python313Packages.pylsp-mypy
- python313Packages.pylsp-rope
- python313Packages.pynput
- python313Packages.pynputfix
- python313Packages.pyppeteer-ng
- python313Packages.pytest-docker
- python313Packages.pytest-pylint
- python313Packages.python-lsp-black
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-server
- python313Packages.sagemaker
- python313Packages.sagemaker-core
- python313Packages.setuptools-lint
- spyder (python313Packages.spyder)
- python314Packages.colcon-library-path
- python314Packages.diff-cover
- python314Packages.dragonfly
- python314Packages.iplotx
- python314Packages.pylint
- python314Packages.pylint-celery
- python314Packages.pylint-django
- python314Packages.pylint-flask
- python314Packages.pylint-odoo
- python314Packages.pylint-plugin-utils
- python314Packages.pyls-flake8
- python314Packages.pyls-isort
- python314Packages.pyls-memestra
- python314Packages.pyls-spyder
- python314Packages.pylsp-mypy
- python314Packages.pylsp-rope
- python314Packages.pynput
- python314Packages.pynputfix
- python314Packages.pyppeteer-ng
- python314Packages.pytest-docker
- python314Packages.pytest-pylint
- python314Packages.python-lsp-black
- python314Packages.python-lsp-ruff
- python314Packages.python-lsp-server
- python314Packages.sagemaker-core
- python314Packages.setuptools-lint
- python314Packages.spyder
- ranger
- remarkable-mouse
- sasview
- sqlfluff
- streamdeck-ui
- thonny
- tuir

---

conan
<pre>        copied = copy(None, &quot;dir/*&quot;, src, dst)

        # The pattern &quot;dir/*&quot; doesn&#x27;t match to the symlink file &quot;dir_link&quot; so it is not copied
        assert copied == [dst_dir_file]
        assert not os.path.exists(dst_dir_link)

        # This pattern &quot;dir*&quot; match both the symlink &quot;dir_link&quot; and the folder &quot;dir/&quot;
        copied = copy(None, &quot;dir*&quot;, src, dst)

        assert copied == [dst_dir_file, dst_dir_link]
&gt;       assert os.listdir(dst) == os.listdir(src)
E       AssertionError: assert [&#x27;dir&#x27;, &#x27;dir_link&#x27;] == [&#x27;dir_link&#x27;, &#x27;dir&#x27;]
E
E         At index 0 diff: &#x27;dir&#x27; != &#x27;dir_link&#x27;
E         Use -v to get more diff

test/unittests/tools/files/test_tool_copy.py:145: AssertionError
=========================== short test summary info ============================
FAILED test/unittests/tools/files/test_tool_copy.py::TestToolCopy::test_linked_folder_copy_from_linked_folder - AssertionError: assert [&#x27;dir&#x27;, &#x27;dir_link&#x27;] == [&#x27;dir_link&#x27;, &#x27;dir&#x27;]
====== 1 failed, 4912 passed, 152 skipped, 1 xpassed in 98.48s (0:01:38) =======</pre>
