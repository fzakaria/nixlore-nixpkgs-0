From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-language-pack: 0.13.0 -> 1.4.1
Date: Thu, 26 Mar 2026 06:05:58 +0000
Message-ID: <503590.c4131942117@nixpkgs.nixlore.dev>
In-Reply-To: <503590@nixpkgs.nixlore.dev>
References: <503590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503590#issuecomment-4131942117
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503590`
Commit: [`c0b37ed5047ea9f3d32c2b4bea957394ae5579f5`](https://github.com/NixOS/nixpkgs/commit/c0b37ed5047ea9f3d32c2b4bea957394ae5579f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0b37ed5047ea9f3d32c2b4bea957394ae5579f5..pull/503590/head))
Merge: [`efb3d71e6a6a63dbff996041a9a5991985ebaac9`](https://github.com/NixOS/nixpkgs/commit/efb3d71e6a6a63dbff996041a9a5991985ebaac9)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/23577425270

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 8 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist

---

Error logs: `x86_64-linux`

aider-chat
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

vectorcode
<pre>  File &quot;/nix/store/mlm819wsc4irrg7f79r9m2xfkxsi5cmy-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/mcp_main.py&quot;, line 159, in vectorise_files
    await task

  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/asyncio/tasks.py&quot;, line 634, in _wait_for_one
    return f.result() if resolve else f
           ~~~~~~~~^^

  File &quot;/nix/store/mlm819wsc4irrg7f79r9m2xfkxsi5cmy-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/subcommands/vectorise.py&quot;, line 125, in chunked_add
    chunks: list[Chunk | str] = list(
                                ~~~~^
        TreeSitterChunker(configs).chunk(full_path_str)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^

  File &quot;/nix/store/mlm819wsc4irrg7f79r9m2xfkxsi5cmy-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/chunking.py&quot;, line 407, in chunk
    parser = get_parser(cast(SupportedLanguage, name.lower()))

tree_sitter_language_pack.LanguageNotFoundError: Download error: Failed to fetch manifest from https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.2.1/parsers.json: io: failed to lookup address information: Temporary failure in name resolution
================ 15 failed, 224 passed, 17 deselected in 16.96s ================</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist

  :white_check_mark: 8 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist

---

Error logs: `aarch64-linux`

aider-chat
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 15 packages failed to build:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 8 packages built:

- python313Packages.grep-ast
- python313Packages.grep-ast.dist
- python313Packages.tree-sitter-language-pack
- python313Packages.tree-sitter-language-pack.dist
- python314Packages.grep-ast
- python314Packages.grep-ast.dist
- python314Packages.tree-sitter-language-pack
- python314Packages.tree-sitter-language-pack.dist

---

Error logs: `aarch64-darwin`

aider-chat
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3230-3460754383/source/dist /nix/build/nix-3230-3460754383/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-3230-3460754383/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

aider-chat-full
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3230-3460754421/source/dist /nix/build/nix-3230-3460754421/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-3230-3460754421/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

aider-chat-with-bedrock
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3230-3460754384/source/dist /nix/build/nix-3230-3460754384/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-3230-3460754384/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

aider-chat-with-browser
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3230-3460754407/source/dist /nix/build/nix-3230-3460754407/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-3230-3460754407/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

aider-chat-with-help
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3230-3460754420/source/dist /nix/build/nix-3230-3460754420/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-3230-3460754420/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

aider-chat-with-playwright
<pre>adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-3230-3460754390/source/dist /nix/build/nix-3230-3460754390/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-3230-3460754390/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

vectorcode
<pre>  File &quot;/nix/store/jb8najyjc8lzfirgd7wag0ib2y5wf4gm-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/mcp_main.py&quot;, line 159, in vectorise_files
    await task

  File &quot;/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/asyncio/tasks.py&quot;, line 634, in _wait_for_one
    return f.result() if resolve else f
           ~~~~~~~~^^

  File &quot;/nix/store/jb8najyjc8lzfirgd7wag0ib2y5wf4gm-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/subcommands/vectorise.py&quot;, line 125, in chunked_add
    chunks: list[Chunk | str] = list(
                                ~~~~^
        TreeSitterChunker(configs).chunk(full_path_str)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^

  File &quot;/nix/store/jb8najyjc8lzfirgd7wag0ib2y5wf4gm-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/chunking.py&quot;, line 407, in chunk
    parser = get_parser(cast(SupportedLanguage, name.lower()))

tree_sitter_language_pack.LanguageNotFoundError: Download error: Failed to fetch manifest from https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.2.1/parsers.json: io: failed to lookup address information: nodename nor servname provided, or not known
================ 15 failed, 224 passed, 17 deselected in 37.13s ================</pre>
