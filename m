From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: 4.6.2 -> 4.7.0
Date: Sat, 17 Oct 2026 00:18:11 +0000
Message-ID: <574505.c6227230617@nixpkgs.nixlore.dev>
In-Reply-To: <574505@nixpkgs.nixlore.dev>
References: <574505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574505#issuecomment-6227230617
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574505 --additional-package pre-commit.tests.check-meta-hooks`
Commit: `23e4f68808cfb32d209d08f94e96d7c31fb9d74f`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- pre-commit.tests.check-meta-hooks

  :white_check_mark: 7 packages built:

- changedetection-io
- jj-pre-push
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- tt-smi
- tt-system-tools

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- pre-commit.tests.check-meta-hooks

  :white_check_mark: 7 packages built:

- changedetection-io
- jj-pre-push
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- tt-smi
- tt-system-tools

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- changedetection-io
- jj-pre-push
- pre-commit
- pre-commit.tests.check-meta-hooks
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng

---

pre-commit
<pre>
    def test_dotnet_combo_proj2(tmp_path):
        _setup_dotnet_combo(tmp_path)
        ret = run_language(tmp_path, dotnet, &#x27;proj2&#x27;)
&gt;       assert ret == (0, b&#x27;Hello from dotnet!\n&#x27;)
E       AssertionError: assert (-9, b&#x27;&#x27;) == (0, b&#x27;Hello from dotnet!\n&#x27;)
E
E         At index 0 diff: -9 != 0
E         Use -v to get more diff

tests/languages/dotnet_test.py:154: AssertionError
=========================== short test summary info ============================
FAILED tests/commands/install_uninstall_test.py::test_install_existing_hooks_no_overwrite - assert 1 == 0
FAILED tests/commands/install_uninstall_test.py::test_uninstall_restores_legacy_hooks - assert 1 == 0
FAILED tests/languages/dotnet_test.py::test_dotnet_csproj - AssertionError: assert (-9, b&#x27;&#x27;) == (0, b&#x27;Hello from dotnet!\n&#x27;)
FAILED tests/languages/dotnet_test.py::test_dotnet_csproj_prefix - AssertionError: assert (-9, b&#x27;&#x27;) == (0, b&#x27;Hello from dotnet!\n&#x27;)
FAILED tests/languages/dotnet_test.py::test_dotnet_sln - AssertionError: assert (-9, b&#x27;&#x27;) == (0, b&#x27;Hello from dotnet!\n&#x27;)
FAILED tests/languages/dotnet_test.py::test_dotnet_combo_proj1 - AssertionError: assert (-9, b&#x27;&#x27;) == (0, b&#x27;Hello from dotnet!\n&#x27;)
FAILED tests/languages/dotnet_test.py::test_dotnet_combo_proj2 - AssertionError: assert (-9, b&#x27;&#x27;) == (0, b&#x27;Hello from dotnet!\n&#x27;)
============= 7 failed, 729 passed, 1 skipped, 3 xfailed in 15.96s =============</pre>
