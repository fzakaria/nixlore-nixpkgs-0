From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-slint: init tree-sitter-slint
Date: Mon, 11 Aug 2025 04:13:45 +0000
Message-ID: <432680.c3173220904@nixpkgs.nixlore.dev>
In-Reply-To: <432680@nixpkgs.nixlore.dev>
References: <432680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432680#issuecomment-3173220904
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432680`

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/16870654877

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-slint
- python312Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-slint

---

Error logs: `x86_64-linux`

python312Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.04s =========================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.03s =========================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-slint
- python312Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-slint

---

Error logs: `aarch64-linux`

python312Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.03s =========================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /build/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.02s =========================</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-slint
- python312Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-slint

---

Error logs: `x86_64-darwin`

python312Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-build-python3.12-python-tree-sitter-slint-0.25.6.drv-4023-2207621930/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.23s =========================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-build-python3.13-python-tree-sitter-slint-0.25.6.drv-4023-2207621931/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.27s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.tree-sitter-grammars.tree-sitter-slint
- python312Packages.tree-sitter-grammars.tree-sitter-slint.dist
- python313Packages.tree-sitter-grammars.tree-sitter-slint
- python313Packages.tree-sitter-grammars.tree-sitter-slint.dist

  :white_check_mark: 2 packages built:

- diffsitter
- tree-sitter-grammars.tree-sitter-slint

---

Error logs: `aarch64-darwin`

python312Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-build-python3.12-python-tree-sitter-slint-0.25.6.drv-5577-1082475784/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.04s =========================</pre>

python313Packages.tree-sitter-grammars.tree-sitter-slint
<pre>
=================================== FAILURES ===================================
________________________________ test_language _________________________________

    def test_language():
      lang = Language(language())
      assert lang is not None
>     parser = Parser(lang)
E     ValueError: Incompatible Language version 15. Must be between 13 and 14

tests/test_language.py:13: ValueError
=============================== warnings summary ===============================
tests/test_language.py::test_language
  /nix/build/nix-build-python3.13-python-tree-sitter-slint-0.25.6.drv-5577-1082475785/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.04s =========================</pre>
