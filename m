From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentence-transformers: 5.4.1 -> 5.6.1
Date: Fri, 31 Jul 2026 23:07:25 +0000
Message-ID: <544940.c5148206862@nixpkgs.nixlore.dev>
In-Reply-To: <544940@nixpkgs.nixlore.dev>
References: <544940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544940#issuecomment-5148206862
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544940`
Commit: `9bee9265dea67c6b6f762183044b1b70b5ab191a`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.crawl4ai
- python313Packages.daft
- python314Packages.crawl4ai
- python314Packages.daft
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 16 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.txtai
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- python314Packages.txtai

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.crawl4ai
- python313Packages.daft
- python314Packages.crawl4ai
- python314Packages.daft

  :white_check_mark: 16 packages built:

- aider-chat-full
- aider-chat-with-help
- open-webui
- paperless-ngx
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.txtai
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- python314Packages.txtai

---

python313Packages.daft
<pre>warning: `daft-scan` (lib) generated 1 warning
   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 19m 43s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 20 minutes 35 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python314Packages.daft
<pre>   Compiling daft-distributed v0.7.14 (/build/source/src/daft-distributed)
   Compiling daft-shuffles v0.7.14 (/build/source/src/daft-shuffles)
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 19m 41s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_x86_64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_x86_64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 20 minutes 28 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_x86_64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

---

python313Packages.daft
<pre>   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft-sql v0.7.14 (/build/source/src/daft-sql)
warning: `daft-context` (lib) generated 3 warnings
warning: `daft-logical-plan` (lib) generated 1 warning
warning: `daft-scan` (lib) generated 1 warning
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 8m 07s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_aarch64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_aarch64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_aarch64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 8 minutes 23 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_aarch64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>

python314Packages.daft
<pre>   Compiling daft-sql v0.7.14 (/build/source/src/daft-sql)
   Compiling daft-local-execution v0.7.14 (/build/source/src/daft-local-execution)
   Compiling daft-distributed v0.7.14 (/build/source/src/daft-distributed)
warning: `daft-scan` (lib) generated 1 warning
warning: `daft-logical-plan` (lib) generated 1 warning
   Compiling daft v0.7.14 (/build/source)
    Finished `release` profile [optimized] target(s) in 8m 01s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_aarch64.
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/daft-0.7.14-cp310-abi3-linux_aarch64.whl
/build/source/dist /build/source
Unpacking to: unpacked/daft-0.7.14...OK
Repacking wheel as ./daft-0.7.14-cp310-abi3-linux_aarch64.whl...OK
/build/source
Finished maturinBuildHook
buildPhase completed in 8 minutes 18 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for daft-0.7.14-cp310-abi3-linux_aarch64.whl
  - pyarrow&lt;24.0.0,&gt;=8.0.0 not satisfied by version 24.0.0
  - tqdm&lt;4.68.0 not satisfied by version 4.68.4</pre>
