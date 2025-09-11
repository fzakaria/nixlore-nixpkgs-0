From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blacken-docs: 1.19.1 -> 1.20.0
Date: Thu, 11 Sep 2025 05:37:55 +0000
Message-ID: <441634.c3277956111@nixpkgs.nixlore.dev>
In-Reply-To: <441634@nixpkgs.nixlore.dev>
References: <441634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441634#issuecomment-3277956111
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441634`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17634734102

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- nbqa
- nbqa.dist

  :white_check_mark: 4 packages built:

- blacken-docs (python313Packages.blacken-docs)
- blacken-docs.dist (python313Packages.blacken-docs.dist)
- python312Packages.blacken-docs
- python312Packages.blacken-docs.dist

---

Error logs: `x86_64-linux`

nbqa
<pre>            f&quot;{expected_path_2}:cell_1:5:8: F401 [*] `nbqa` imported but unused\n&quot;
        )
&gt;       assert &quot;\n&quot;.join(sorted(out.replace(&quot;\r\n&quot;, &quot;\n&quot;).splitlines())) == &quot;\n&quot;.join(
            sorted(expected_out.splitlines())
        )
E       AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
E
E         - tests/data/notebook_for_testing.ipynb:cell_1:1:8: F401 [*] `os` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:3:8: F401 [*] `glob` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:5:8: F401 [*] `nbqa` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:1: E402 Module level import not at top of file
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:20: F401 [*] `random.randint` imported but unused[90...
E
E         ...Full output truncated (9 lines hidden), use &#x27;-vv&#x27; to show

tests/tools/test_ruff_works.py:73: AssertionError
=========================== short test summary info ============================
FAILED tests/tools/test_ruff_works.py::test_ruff_works[/build/source/tests/data/notebook_for_testing.ipynb-/build/source/tests/data/notebook_for_testing_copy.ipynb-/build/source/tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
FAILED tests/tools/test_ruff_works.py::test_ruff_works[tests/data/notebook_for_testing.ipynb-tests/data/notebook_for_testing_copy.ipynb-tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
=========== 2 failed, 99 passed, 3 skipped, 14 deselected in 35.05s ============</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- nbqa
- nbqa.dist

  :white_check_mark: 4 packages built:

- blacken-docs (python313Packages.blacken-docs)
- blacken-docs.dist (python313Packages.blacken-docs.dist)
- python312Packages.blacken-docs
- python312Packages.blacken-docs.dist

---

Error logs: `aarch64-linux`

nbqa
<pre>            f&quot;{expected_path_2}:cell_1:5:8: F401 [*] `nbqa` imported but unused\n&quot;
        )
&gt;       assert &quot;\n&quot;.join(sorted(out.replace(&quot;\r\n&quot;, &quot;\n&quot;).splitlines())) == &quot;\n&quot;.join(
            sorted(expected_out.splitlines())
        )
E       AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
E
E         - tests/data/notebook_for_testing.ipynb:cell_1:1:8: F401 [*] `os` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:3:8: F401 [*] `glob` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:5:8: F401 [*] `nbqa` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:1: E402 Module level import not at top of file
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:20: F401 [*] `random.randint` imported but unused[90...
E
E         ...Full output truncated (9 lines hidden), use &#x27;-vv&#x27; to show

tests/tools/test_ruff_works.py:73: AssertionError
=========================== short test summary info ============================
FAILED tests/tools/test_ruff_works.py::test_ruff_works[/build/source/tests/data/notebook_for_testing.ipynb-/build/source/tests/data/notebook_for_testing_copy.ipynb-/build/source/tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
FAILED tests/tools/test_ruff_works.py::test_ruff_works[tests/data/notebook_for_testing.ipynb-tests/data/notebook_for_testing_copy.ipynb-tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
=========== 2 failed, 99 passed, 3 skipped, 14 deselected in 28.32s ============</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nbqa
- nbqa.dist

  :white_check_mark: 4 packages built:

- blacken-docs (python313Packages.blacken-docs)
- blacken-docs.dist (python313Packages.blacken-docs.dist)
- python312Packages.blacken-docs
- python312Packages.blacken-docs.dist

---

Error logs: `x86_64-darwin`

nbqa
<pre>            f&quot;{expected_path_2}:cell_1:5:8: F401 [*] `nbqa` imported but unused\n&quot;
        )
&gt;       assert &quot;\n&quot;.join(sorted(out.replace(&quot;\r\n&quot;, &quot;\n&quot;).splitlines())) == &quot;\n&quot;.join(
            sorted(expected_out.splitlines())
        )
E       AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
E
E         - tests/data/notebook_for_testing.ipynb:cell_1:1:8: F401 [*] `os` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:3:8: F401 [*] `glob` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:5:8: F401 [*] `nbqa` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:1: E402 Module level import not at top of file
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:20: F401 [*] `random.randint` imported but unused[90...
E
E         ...Full output truncated (9 lines hidden), use &#x27;-vv&#x27; to show

tests/tools/test_ruff_works.py:73: AssertionError
=========================== short test summary info ============================
FAILED tests/tools/test_ruff_works.py::test_ruff_works[/nix/build/nix-build-nbqa-1.9.1.drv-4703-4274949840/source/tests/data/notebook_for_testing.ipynb-/nix/build/nix-build-nbqa-1.9.1.drv-4703-4274949840/source/tests/data/notebook_for_testing_copy.ipynb-/nix/build/nix-build-nbqa-1.9.1.drv-4703-4274949840/source/tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
FAILED tests/tools/test_ruff_works.py::test_ruff_works[tests/data/notebook_for_testing.ipynb-tests/data/notebook_for_testing_copy.ipynb-tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
====== 2 failed, 99 passed, 3 skipped, 14 deselected in 84.96s (0:01:24) =======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nbqa
- nbqa.dist

  :white_check_mark: 4 packages built:

- blacken-docs (python313Packages.blacken-docs)
- blacken-docs.dist (python313Packages.blacken-docs.dist)
- python312Packages.blacken-docs
- python312Packages.blacken-docs.dist

---

Error logs: `aarch64-darwin`

nbqa
<pre>            f&quot;{expected_path_2}:cell_1:5:8: F401 [*] `nbqa` imported but unused\n&quot;
        )
&gt;       assert &quot;\n&quot;.join(sorted(out.replace(&quot;\r\n&quot;, &quot;\n&quot;).splitlines())) == &quot;\n&quot;.join(
            sorted(expected_out.splitlines())
        )
E       AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
E
E         - tests/data/notebook_for_testing.ipynb:cell_1:1:8: F401 [*] `os` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:3:8: F401 [*] `glob` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:5:8: F401 [*] `nbqa` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:1: E402 Module level import not at top of file
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:20: F401 [*] `random.randint` imported but unused[90...
E
E         ...Full output truncated (9 lines hidden), use &#x27;-vv&#x27; to show

tests/tools/test_ruff_works.py:73: AssertionError
=========================== short test summary info ============================
FAILED tests/tools/test_ruff_works.py::test_ruff_works[/nix/build/nix-build-nbqa-1.9.1.drv-8435-1165305521/source/tests/data/notebook_for_testing.ipynb-/nix/build/nix-build-nbqa-1.9.1.drv-8435-1165305521/source/tests/data/notebook_for_testing_copy.ipynb-/nix/build/nix-build-nbqa-1.9.1.drv-8435-1165305521/source/tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
FAILED tests/tools/test_ruff_works.py::test_ruff_works[tests/data/notebook_for_testing.ipynb-tests/data/notebook_for_testing_copy.ipynb-tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
=========== 2 failed, 99 passed, 3 skipped, 14 deselected in 51.36s ============</pre>
