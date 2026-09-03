From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.10.0 -> 3.10.3
Date: Thu, 03 Sep 2026 16:57:29 +0000
Message-ID: <555442.c5529162787@nixpkgs.nixlore.dev>
In-Reply-To: <555442@nixpkgs.nixlore.dev>
References: <555442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555442#issuecomment-5529162787
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555442`
Commit: `898f2911099e5165b8fa9aa601dca46b3f1782c3`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 87 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- heretic
- open-webui
- paperless-ngx
- python313Packages.cltk
- python313Packages.dataprep-ml
- python313Packages.heretic-llm
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.lm-eval
- python313Packages.mindsdb-evaluator
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.niaarm
- python313Packages.type-infer
- python313Packages.whisperx
- python314Packages.cltk
- python314Packages.dataprep-ml
- python314Packages.heretic-llm
- python314Packages.llama-index
- python314Packages.llama-index-cli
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
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.lm-eval
- python314Packages.mindsdb-evaluator
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.niaarm
- python314Packages.type-infer
- python314Packages.whisperx
- ramalama
- unstructured-api
- whisperx

  :white_check_mark: 27 packages built:

- datatrove
- kubexhunt
- mealie
- poetryPlugins.poetry-audit-plugin
- python313Packages.g2pkk
- python313Packages.hakuin
- python313Packages.ingredient-parser-nlp
- python313Packages.nltk
- python313Packages.rouge-score
- python313Packages.safety
- python313Packages.textblob
- python313Packages.textstat
- python313Packages.ttstokenizer
- python313Packages.unstructured
- python313Packages.wiktextract
- python314Packages.g2pkk
- python314Packages.hakuin
- python314Packages.ingredient-parser-nlp
- python314Packages.nltk
- python314Packages.rouge-score
- python314Packages.safety
- python314Packages.textblob
- python314Packages.textstat
- python314Packages.ttstokenizer
- python314Packages.unstructured
- python314Packages.wiktextract
- safety-cli

---

Error logs: `aarch64-darwin`

python313Packages.niaarm
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built niaarm-0.3.14-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/2q2ypmz067v8p2lvby3yrasp7h/source/dist /nix/var/nix/b/2q2ypmz067v8p2lvby3yrasp7h/source
Unpacking to: unpacked/niaarm-0.3.14...OK
Repacking wheel as ./niaarm-0.3.14-py3-none-any.whl...OK
/nix/var/nix/b/2q2ypmz067v8p2lvby3yrasp7h/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for niaarm-0.3.14-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.1.1 not satisfied by version 3.0.4</pre>

python313Packages.type-infer
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built type_infer-0.0.26-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/2dcmxpc826zhl0jdj81xiz10ax/source/dist /nix/var/nix/b/2dcmxpc826zhl0jdj81xiz10ax/source
Unpacking to: unpacked/type_infer-0.0.26...OK
Repacking wheel as ./type_infer-0.0.26-py3-none-any.whl...OK
/nix/var/nix/b/2dcmxpc826zhl0jdj81xiz10ax/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for type_infer-0.0.26-py3-none-any.whl
  - pandas&lt;3,&gt;=2 not satisfied by version 3.0.4</pre>

python314Packages.niaarm
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built niaarm-0.3.14-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/2v35p3zvl8q031pjcckvwkrsqs/source/dist /nix/var/nix/b/2v35p3zvl8q031pjcckvwkrsqs/source
Unpacking to: unpacked/niaarm-0.3.14...OK
Repacking wheel as ./niaarm-0.3.14-py3-none-any.whl...OK
/nix/var/nix/b/2v35p3zvl8q031pjcckvwkrsqs/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for niaarm-0.3.14-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.1.1 not satisfied by version 3.0.4</pre>

python314Packages.type-infer
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built type_infer-0.0.26-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/727h0dngq48p0r96p8lw0dxx5s/source/dist /nix/var/nix/b/727h0dngq48p0r96p8lw0dxx5s/source
Unpacking to: unpacked/type_infer-0.0.26...OK
Repacking wheel as ./type_infer-0.0.26-py3-none-any.whl...OK
/nix/var/nix/b/727h0dngq48p0r96p8lw0dxx5s/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for type_infer-0.0.26-py3-none-any.whl
  - pandas&lt;3,&gt;=2 not satisfied by version 3.0.4</pre>
