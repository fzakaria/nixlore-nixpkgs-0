From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Wed, 27 Aug 2025 01:20:33 +0000
Message-ID: <437306.c3226375951@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#issuecomment-3226375951
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437306`
Commit: `05ef344c11bb102c58b2b07da24e9b7b1eafea29`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- autotools-language-server
- autotools-language-server.dist
- python312Packages.lsp-tree-sitter
- python312Packages.lsp-tree-sitter.dist
- python313Packages.lsp-tree-sitter
- python313Packages.lsp-tree-sitter.dist

  :x: 7 packages failed to build:

- python313Packages.atopile
- python313Packages.atopile.dist
- systemd-language-server
- systemd-language-server.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 35 packages built:

- bitbake-language-server
- bitbake-language-server.dist
- cmake-language-server
- cmake-language-server.dist
- nginx-language-server
- nginx-language-server.dist
- python312Packages.jedi-language-server
- python312Packages.jedi-language-server.dist
- python312Packages.lsprotocol2023
- python312Packages.lsprotocol2023.dist
- python312Packages.pygerber
- python312Packages.pygerber.dist
- python312Packages.pygls
- python312Packages.pygls.dist
- python312Packages.pytest-lsp
- python312Packages.pytest-lsp.dist
- python312Packages.ufmt
- python312Packages.ufmt.dist
- python313Packages.jedi-language-server
- python313Packages.jedi-language-server.dist
- python313Packages.lsprotocol2023
- python313Packages.lsprotocol2023.dist
- python313Packages.pygerber
- python313Packages.pygerber.dist
- python313Packages.pygls
- python313Packages.pygls.dist
- python313Packages.pytest-lsp
- python313Packages.pytest-lsp.dist
- ufmt (python313Packages.ufmt)
- ufmt.dist (python313Packages.ufmt.dist)
- textlsp
- textlsp.dist
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- ycmd

---

Error logs: `x86_64-linux`

systemd-language-server
<pre>@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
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
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for systemd_language_server-0.3.5-py3-none-any.whl
  - lxml<6.0.0,>=5.0.0 not satisfied by version 6.0.0</pre>

vectorcode
<pre> - Adding src/vectorcode/subcommands/query/__init__.py -> vectorcode/subcommands/query/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/__init__.py -> vectorcode/subcommands/query/reranker/__init__.py
 - Adding src/vectorcode/subcommands/query/reranker/base.py -> vectorcode/subcommands/query/reranker/base.py
 - Adding src/vectorcode/subcommands/query/reranker/cross_encoder.py -> vectorcode/subcommands/query/reranker/cross_encoder.py
 - Adding src/vectorcode/subcommands/query/reranker/naive.py -> vectorcode/subcommands/query/reranker/naive.py
 - Adding src/vectorcode/subcommands/update.py -> vectorcode/subcommands/update.py
 - Adding src/vectorcode/subcommands/vectorise.py -> vectorcode/subcommands/vectorise.py
 - Adding vectorcode-0.7.7.dist-info/RECORD -> vectorcode-0.7.7.dist-info/RECORD
Successfully built vectorcode-0.7.7-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/vectorcode-0.7.7...OK
Repacking wheel as ./vectorcode-0.7.7-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vectorcode-0.7.7-py3-none-any.whl
  - wheel<0.46.0 not satisfied by version 0.46.1</pre>
