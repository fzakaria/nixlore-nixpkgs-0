From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.106.4 -> 1.106.6
Date: Fri, 30 Oct 2026 21:31:01 +0000
Message-ID: <581105.c6533879015@nixpkgs.nixlore.dev>
In-Reply-To: <581105@nixpkgs.nixlore.dev>
References: <581105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581105#issuecomment-6533879015
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581105`
Commit: `5cf353aaf5680d44413b1bbbe2b41825b0097958`

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- cai
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling

  ✅ 67 packages built:

- litellm
- python313Packages.banks
- python313Packages.dspy
- python313Packages.litellm
- python313Packages.litellm-proxy-extras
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
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python314Packages.banks
- python314Packages.dspy
- python314Packages.litellm
- python314Packages.litellm-proxy-extras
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
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- shell-gpt
- paperless-ngx
- tandoor-recipes

---

cai
<pre>    return _build_backend().build_wheel(
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        wheel_directory, config_settings, metadata_directory
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/1ikb5d0q3czq6dp7mym6xdxz25wq35fx-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/1ikb5d0q3czq6dp7mym6xdxz25wq35fx-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/1ikb5d0q3czq6dp7mym6xdxz25wq35fx-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 529, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/1ikb5d0q3czq6dp7mym6xdxz25wq35fx-python3.14-hatchling-1.31.0/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 135, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
         ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/var/nix/builds/nix-70869-3565037825/source/src/cai/caibench/cyber_ranges/CobaltGroupRansomware/c2/payload.py&#x27;

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
