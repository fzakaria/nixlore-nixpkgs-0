From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Sun, 09 Nov 2025 13:31:01 +0000
Message-ID: <459340.c3508322093@nixpkgs.nixlore.dev>
In-Reply-To: <459340@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#issuecomment-3508322093
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459340`
Commit: `0ceeb60e5d135591be3f4f8a1500ab863f764f56`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- autotools-language-server
- autotools-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- vscode-extensions.ms-python.python
- ycmd

---
### `aarch64-linux`

  :white_check_mark: 24 packages built:

- autotools-language-server
- autotools-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- vscode-extensions.ms-python.python
- ycmd

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pygerber
- python312Packages.pygerber.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist

  :white_check_mark: 20 packages built:

- autotools-language-server
- autotools-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- vscode-extensions.ms-python.python
- ycmd

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pygerber
- python312Packages.pygerber.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist

  :white_check_mark: 20 packages built:

- autotools-language-server
- autotools-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- vscode-extensions.ms-python.python
- ycmd

---

Error logs: `x86_64-darwin`

python312Packages.pygerber
<pre>DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IHDR&#x27; 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IDAT&#x27; 41 15498
=============================== warnings summary ===============================
test/examples/test_examples.py::test_readme_example_1
test/examples/test_examples.py::test_readme_example_2
test/examples/test_examples.py::test_render_copper_from_buffer
test/examples/test_examples.py::test_render_copper_from_string
test/examples/test_examples.py::test_render_copper_from_path
test/examples/test_examples.py::test_render_copper_from_buffer_into_buffer
test/examples/test_examples.py::test_render_copper_from_string_into_buffer
test/examples/test_examples.py::test_render_copper_from_path_into_buffer
  /nix/store/bxm5p56zj8nwd4bfqhp9xwvg6z3247pn-python3.12-pygerber-2.4.3/lib/python3.12/site-packages/pygerber/backend/rasterized_2d/backend_cls.py:187: DeprecationWarning: &#x27;mode&#x27; parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
    self.drawing_target.target_image = Image.fromarray(rgba_img, &quot;RGBA&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: &#x27;open&#x27;
== 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed, 8 warnings in 8.35s ==</pre>

python313Packages.pygerber
<pre>DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IHDR&#x27; 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IDAT&#x27; 41 15498
=============================== warnings summary ===============================
test/examples/test_examples.py::test_readme_example_1
test/examples/test_examples.py::test_readme_example_2
test/examples/test_examples.py::test_render_copper_from_buffer
test/examples/test_examples.py::test_render_copper_from_string
test/examples/test_examples.py::test_render_copper_from_path
test/examples/test_examples.py::test_render_copper_from_buffer_into_buffer
test/examples/test_examples.py::test_render_copper_from_string_into_buffer
test/examples/test_examples.py::test_render_copper_from_path_into_buffer
  /nix/store/4n6bcsl3dmrjcfn6l2zr2lx3a67rvaqz-python3.13-pygerber-2.4.3/lib/python3.13/site-packages/pygerber/backend/rasterized_2d/backend_cls.py:187: DeprecationWarning: &#x27;mode&#x27; parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
    self.drawing_target.target_image = Image.fromarray(rgba_img, &quot;RGBA&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: &#x27;open&#x27;
= 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed, 8 warnings in 10.25s ==</pre>

---

Error logs: `aarch64-darwin`

python312Packages.pygerber
<pre>DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IHDR&#x27; 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IDAT&#x27; 41 15498
=============================== warnings summary ===============================
test/examples/test_examples.py::test_readme_example_1
test/examples/test_examples.py::test_readme_example_2
test/examples/test_examples.py::test_render_copper_from_buffer
test/examples/test_examples.py::test_render_copper_from_string
test/examples/test_examples.py::test_render_copper_from_path
test/examples/test_examples.py::test_render_copper_from_buffer_into_buffer
test/examples/test_examples.py::test_render_copper_from_string_into_buffer
test/examples/test_examples.py::test_render_copper_from_path_into_buffer
  /nix/store/2rvdsa45yw0lfhpa40v6d4ln6hygr9ld-python3.12-pygerber-2.4.3/lib/python3.12/site-packages/pygerber/backend/rasterized_2d/backend_cls.py:187: DeprecationWarning: &#x27;mode&#x27; parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
    self.drawing_target.target_image = Image.fromarray(rgba_img, &quot;RGBA&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: &#x27;open&#x27;
== 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed, 8 warnings in 5.33s ==</pre>

python313Packages.pygerber
<pre>DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    root:tokenizer.py:38 Created %s GerberX3 tokenizer.
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IHDR&#x27; 16 13
DEBUG    PIL.PngImagePlugin:PngImagePlugin.py:201 STREAM b&#x27;IDAT&#x27; 41 15498
=============================== warnings summary ===============================
test/examples/test_examples.py::test_readme_example_1
test/examples/test_examples.py::test_readme_example_2
test/examples/test_examples.py::test_render_copper_from_buffer
test/examples/test_examples.py::test_render_copper_from_string
test/examples/test_examples.py::test_render_copper_from_path
test/examples/test_examples.py::test_render_copper_from_buffer_into_buffer
test/examples/test_examples.py::test_render_copper_from_string_into_buffer
test/examples/test_examples.py::test_render_copper_from_path_into_buffer
  /nix/store/qnpwxifwmrmvxy6ci0gg87np63l18yz4-python3.13-pygerber-2.4.3/lib/python3.13/site-packages/pygerber/backend/rasterized_2d/backend_cls.py:187: DeprecationWarning: &#x27;mode&#x27; parameter is deprecated and will be removed in Pillow 13 (2026-10-15)
    self.drawing_target.target_image = Image.fromarray(rgba_img, &quot;RGBA&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/gerberx3/test_console/test_commands.py::test_project_render_with_file_type_tags - FileNotFoundError: [Errno 2] No such file or directory: &#x27;open&#x27;
== 1 failed, 426 passed, 2 skipped, 8 xfailed, 1 xpassed, 8 warnings in 5.39s ==</pre>
