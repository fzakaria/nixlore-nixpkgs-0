From: "powpingdone" <powpingdone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter-grammars.tree-sitter-slint: init tree-sitter-slint
Date: Wed, 13 Aug 2025 17:21:17 +0000
Message-ID: <433440.c3184801302@nixpkgs.nixlore.dev>
In-Reply-To: <433440@nixpkgs.nixlore.dev>
References: <433440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433440#issuecomment-3184801302
X-GitHub-Login: powpingdone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433440`

Logs: https://github.com/powpingdone/nixpkgs-review-gha/actions/runs/16944385101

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
========================= 1 failed, 1 warning in 0.02s =========================</pre>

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
  /nix/build/nix-build-python3.12-python-tree-sitter-slint-0.25.6.drv-7972-1571044044/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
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
  /nix/build/nix-build-python3.13-python-tree-sitter-slint-0.25.6.drv-7972-1571044045/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.30s =========================</pre>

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
  /nix/build/nix-build-python3.12-python-tree-sitter-slint-0.25.6.drv-19823-3127134356/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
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
  /nix/build/nix-build-python3.13-python-tree-sitter-slint-0.25.6.drv-19823-3127134357/python-tree-sitter-slint-source/tests/test_language.py:11: DeprecationWarning: int argument support is deprecated
    lang = Language(language())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_language.py::test_language - ValueError: Incompatible Language version 15. Must be between 13 and 14
========================= 1 failed, 1 warning in 0.03s =========================</pre>
