From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-language-pack: 0.13.0 -> 1.4.1
Date: Thu, 26 Mar 2026 09:38:23 +0000
Message-ID: <503590.c4133096737@nixpkgs.nixlore.dev>
In-Reply-To: <503590@nixpkgs.nixlore.dev>
References: <503590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503590#issuecomment-4133096737
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503590`
Commit: [`9ded5bf1539c11a04eed2f67df750fcbc4e5ce87`](https://github.com/NixOS/nixpkgs/commit/9ded5bf1539c11a04eed2f67df750fcbc4e5ce87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ded5bf1539c11a04eed2f67df750fcbc4e5ce87..pull/503590/head))
Merge: [`21865f652c4538ba011e26516eb13d0801204711`](https://github.com/NixOS/nixpkgs/commit/21865f652c4538ba011e26516eb13d0801204711)

Logs: https://github.com/yzx9/nixpkgs-review-gha/actions/runs/23583645962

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
<pre>        extension = os.path.splitext(file_path)[1]
        if extension.startswith(&quot;.&quot;):
            extension = extension[1:]
        logger.debug(f&quot;Checking filetype map for extension &#x27;{extension}&#x27; in {filename}&quot;)
        for _language, patterns in filetype_map.items():
            language = _language.lower()
            for pattern in patterns:
                try:
                    if re.search(pattern, extension):
                        logger.debug(
                            f&quot;&#x27;{filename}&#x27; extension matches pattern &#x27;{pattern}&#x27; for language &#x27;{language}&#x27;. Attempting to load parser.&quot;
                        )
&gt;                       parser = get_parser(cast(SupportedLanguage, language))
                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E                       tree_sitter_language_pack.LanguageNotFoundError: Download error: Failed to fetch manifest from https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.0/parsers.json: io: failed to lookup address information: Temporary failure in name resolution

/nix/store/4xxxncknz8x2cqc5w8rfaqmb3l1xkfnh-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/chunking.py:363: LanguageNotFoundError
=========================== short test summary info ============================
FAILED tests/test_chunking.py::test_treesitter_chunker_parser_from_config_no_parser_found_error - tree_sitter_language_pack.LanguageNotFoundError: Download error: Failed to fetch manifest from https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.0/parsers.json: io: failed to lookup address information: Temporary failure in name resolution
================ 1 failed, 238 passed, 17 deselected in 17.66s =================</pre>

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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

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
/nix/build/nix-7393-184545418/source/dist /nix/build/nix-7393-184545418/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-7393-184545418/source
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
/nix/build/nix-7393-184545419/source/dist /nix/build/nix-7393-184545419/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-7393-184545419/source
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
/nix/build/nix-7393-184545445/source/dist /nix/build/nix-7393-184545445/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-7393-184545445/source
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
/nix/build/nix-7393-184545425/source/dist /nix/build/nix-7393-184545425/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/nix/build/nix-7393-184545425/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - tree-sitter-c-sharp not installed
  - tree-sitter-embedded-template not installed
  - tree-sitter-yaml not installed</pre>

vectorcode
<pre>        extension = os.path.splitext(file_path)[1]
        if extension.startswith(&quot;.&quot;):
            extension = extension[1:]
        logger.debug(f&quot;Checking filetype map for extension &#x27;{extension}&#x27; in {filename}&quot;)
        for _language, patterns in filetype_map.items():
            language = _language.lower()
            for pattern in patterns:
                try:
                    if re.search(pattern, extension):
                        logger.debug(
                            f&quot;&#x27;{filename}&#x27; extension matches pattern &#x27;{pattern}&#x27; for language &#x27;{language}&#x27;. Attempting to load parser.&quot;
                        )
&gt;                       parser = get_parser(cast(SupportedLanguage, language))
                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E                       tree_sitter_language_pack.LanguageNotFoundError: Download error: Failed to fetch manifest from https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.0/parsers.json: io: failed to lookup address information: nodename nor servname provided, or not known

/nix/store/i1w4bhy155gaflsn58kqfddaghsq7qcq-vectorcode-0.7.20/lib/python3.13/site-packages/vectorcode/chunking.py:363: LanguageNotFoundError
=========================== short test summary info ============================
FAILED tests/test_chunking.py::test_treesitter_chunker_parser_from_config_no_parser_found_error - tree_sitter_language_pack.LanguageNotFoundError: Download error: Failed to fetch manifest from https://github.com/kreuzberg-dev/tree-sitter-language-pack/releases/download/v1.3.0/parsers.json: io: failed to lookup address information: nodename nor servname provided, or not known
================ 1 failed, 238 passed, 17 deselected in 21.14s =================</pre>
