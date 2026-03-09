From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2026.1 -> 1.2026.2
Date: Mon, 09 Mar 2026 19:14:46 +0000
Message-ID: <498263.c4026130417@nixpkgs.nixlore.dev>
In-Reply-To: <498263@nixpkgs.nixlore.dev>
References: <498263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498263#issuecomment-4026130417
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498263`
Commit: [`b7cc75a69889c3eacc859d39db340b916af7ec5a`](https://github.com/NixOS/nixpkgs/commit/b7cc75a69889c3eacc859d39db340b916af7ec5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7cc75a69889c3eacc859d39db340b916af7ec5a..pull/498263/head))
Merge: [`14035a8a15f85ca1f388954fbc74ffb9376fe9b4`](https://github.com/NixOS/nixpkgs/commit/14035a8a15f85ca1f388954fbc74ffb9376fe9b4)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22870208231

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist

  :white_check_mark: 19 packages built:

- autosuspend
- autosuspend.dist
- autosuspend.doc
- autosuspend.man
- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml
- python313Packages.mkdocs-build-plantuml.dist
- python313Packages.plantuml-markdown
- python313Packages.plantuml-markdown.dist
- python313Packages.sphinxcontrib-plantuml
- python313Packages.sphinxcontrib-plantuml.dist
- python314Packages.mkdocs-build-plantuml
- python314Packages.mkdocs-build-plantuml.dist
- python314Packages.plantuml-markdown
- python314Packages.plantuml-markdown.dist
- python314Packages.sphinxcontrib-plantuml
- python314Packages.sphinxcontrib-plantuml.dist
- vscode-extensions.jebbs.plantuml

---

Error logs: `x86_64-linux`

python313Packages.sphinx-markdown-builder
<pre>Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/expected/blocks.md.rej
patching file tests/expected/index.md
Hunk #1 FAILED at 64.
1 out of 1 hunk FAILED -- saving rejects to file tests/expected/index.md.rej
patching file tests/source/ExampleRSTFile.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/ExampleRSTFile.rst.rej
patching file tests/source/blocks.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/blocks.rst.rej
patching file tests/test_builder.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_builder.py.rej</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist

  :white_check_mark: 19 packages built:

- autosuspend
- autosuspend.dist
- autosuspend.doc
- autosuspend.man
- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml
- python313Packages.mkdocs-build-plantuml.dist
- python313Packages.plantuml-markdown
- python313Packages.plantuml-markdown.dist
- python313Packages.sphinxcontrib-plantuml
- python313Packages.sphinxcontrib-plantuml.dist
- python314Packages.mkdocs-build-plantuml
- python314Packages.mkdocs-build-plantuml.dist
- python314Packages.plantuml-markdown
- python314Packages.plantuml-markdown.dist
- python314Packages.sphinxcontrib-plantuml
- python314Packages.sphinxcontrib-plantuml.dist
- vscode-extensions.jebbs.plantuml

---

Error logs: `aarch64-linux`

python313Packages.sphinx-markdown-builder
<pre>Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/expected/blocks.md.rej
patching file tests/expected/index.md
Hunk #1 FAILED at 64.
1 out of 1 hunk FAILED -- saving rejects to file tests/expected/index.md.rej
patching file tests/source/ExampleRSTFile.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/ExampleRSTFile.rst.rej
patching file tests/source/blocks.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/blocks.rst.rej
patching file tests/test_builder.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_builder.py.rej</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist

  :white_check_mark: 15 packages built:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml
- python313Packages.mkdocs-build-plantuml.dist
- python313Packages.plantuml-markdown
- python313Packages.plantuml-markdown.dist
- python313Packages.sphinxcontrib-plantuml
- python313Packages.sphinxcontrib-plantuml.dist
- python314Packages.mkdocs-build-plantuml
- python314Packages.mkdocs-build-plantuml.dist
- python314Packages.plantuml-markdown
- python314Packages.plantuml-markdown.dist
- python314Packages.sphinxcontrib-plantuml
- python314Packages.sphinxcontrib-plantuml.dist
- vscode-extensions.jebbs.plantuml

---

Error logs: `x86_64-darwin`

python313Packages.sphinx-markdown-builder
<pre>Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/expected/blocks.md.rej
patching file tests/expected/index.md
Hunk #1 FAILED at 64.
1 out of 1 hunk FAILED -- saving rejects to file tests/expected/index.md.rej
patching file tests/source/ExampleRSTFile.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/ExampleRSTFile.rst.rej
patching file tests/source/blocks.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/blocks.rst.rej
patching file tests/test_builder.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_builder.py.rej</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist

  :white_check_mark: 15 packages built:

- plantuml
- plantuml-c4
- python313Packages.mkdocs-build-plantuml
- python313Packages.mkdocs-build-plantuml.dist
- python313Packages.plantuml-markdown
- python313Packages.plantuml-markdown.dist
- python313Packages.sphinxcontrib-plantuml
- python313Packages.sphinxcontrib-plantuml.dist
- python314Packages.mkdocs-build-plantuml
- python314Packages.mkdocs-build-plantuml.dist
- python314Packages.plantuml-markdown
- python314Packages.plantuml-markdown.dist
- python314Packages.sphinxcontrib-plantuml
- python314Packages.sphinxcontrib-plantuml.dist
- vscode-extensions.jebbs.plantuml

---

Error logs: `aarch64-darwin`

python313Packages.sphinx-markdown-builder
<pre>Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/expected/blocks.md.rej
patching file tests/expected/index.md
Hunk #1 FAILED at 64.
1 out of 1 hunk FAILED -- saving rejects to file tests/expected/index.md.rej
patching file tests/source/ExampleRSTFile.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/ExampleRSTFile.rst.rej
patching file tests/source/blocks.rst
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/source/blocks.rst.rej
patching file tests/test_builder.py
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/test_builder.py.rej</pre>
