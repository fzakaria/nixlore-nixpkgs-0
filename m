From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.litellm: 1.102.1 -> 1.106.2
Date: Thu, 22 Oct 2026 19:06:30 +0000
Message-ID: <568832.c6348988244@nixpkgs.nixlore.dev>
In-Reply-To: <568832@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832#issuecomment-6348988244
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568832`
Commit: `a526785f3faf2df68bc182cb220ada46ce779749`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- cai
- newelle

  ✅ 71 packages built:

- litellm
- paperless-ngx
- python313Packages.azure-ai-contentsafety
- python313Packages.litellm
- python313Packages.dspy
- python313Packages.banks
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-cloud
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llm-sandbox
- python314Packages.azure-ai-contentsafety
- python314Packages.banks
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-readers-docling
- python314Packages.dspy
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index
- python314Packages.llama-index-readers-database
- python314Packages.litellm
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-cli
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llm-sandbox
- python314Packages.llama-index-vector-stores-postgres
- shell-gpt
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-readers-file
- tandoor-recipes

---

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py:806: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    def __setattr__(self, name, value):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
================== 1 failed, 723 passed, 7 warnings in 18.97s ==================

Total CAI Session Cost: $0.000000</pre>

newelle
<pre>Installing /build/source/src/handlers/image_generator/openrouter_image_handler.py to /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/share/newelle/newelle/handlers/image_generator
Running custom install script &#x27;/nix/store/83xd689yld0y8lgk0fc06f542yid4yh7-glib-2.88.3-dev/bin/glib-compile-schemas /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/share/glib-2.0/schemas&#x27;
Running custom install script &#x27;/nix/store/3sm6476r2i5ixh3h7zxj66jx21ah0hm0-gtk4-4.22.4/bin/gtk4-update-icon-cache -q -t -f /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/share/icons/hicolor&#x27;
Running custom install script &#x27;/nix/store/5g57f895rw131qf8yrpkl536rxcc89yn-desktop-file-utils-0.28/bin/update-desktop-database -q /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/share/applications&#x27;
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Removing /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/share/icons/hicolor/icon-theme.cache
Running phase: mimeinfoPreFixupPhase
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0
checking for references to /build/ in /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0...
patching script interpreter paths in /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0
stripping (with command strip and flags -S -p) in /nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/bin
Rewriting #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/l8nw5b9jlakvlxjagwl2h1w9wc5yslf9-newelle-1.5.0/bin/newelle&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument ${gappsWrapperArgs[@]}
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix PATH : /nix/store/igq021mih1grnxs4ipd2d6v8ivg27sr1-lsb_release/bin:/nix/store/kwyi4bq5s2qgwbhz6cs4gjy57c2zdxws-bash-interactive-5.3p20/bin:/nix/store/8280gf6l76z9gqb1hwk3c29ivskspjl2-ffmpeg-9.0.2-bin/bin</pre>
