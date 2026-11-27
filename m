From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.llama-index-core: 0.14.25 -> 0.14.26
Date: Fri, 27 Nov 2026 07:36:32 +0000
Message-ID: <593924.c7212639527@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924#issuecomment-7212639527
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593924`
Commit: `bde5342185d33d6a811ba893d1deeb55dd55caa7`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python313Packages.llama-index-legacy
- python313Packages.llama-cloud
- python314Packages.llama-index-legacy

  ✅ 61 packages built:

- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-readers-database
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-cli
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-core
- python314Packages.llama-cloud
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-core
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-cli
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-embeddings-huggingface
- newelle
- aider-chat-full
- aider-chat-with-help
- paperless-ngx

---

python313Packages.llama-index-legacy
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built llama_index_legacy-0.9.48.post4-py3-none-any.whl
Finished creating a wheel...
/build/llama_index_legacy-0.9.48.post4/dist /build/llama_index_legacy-0.9.48.post4
Unpacking to: unpacked/llama_index_legacy-0.9.48.post4...OK
Repacking wheel as ./llama_index_legacy-0.9.48.post4-py3-none-any.whl...OK
/build/llama_index_legacy-0.9.48.post4
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llama_index_legacy-0.9.48.post4-py3-none-any.whl
  - openai not installed
  - pandas not installed</pre>

python313Packages.llama-cloud
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/parxnfxfkkm8i0nc2zz13m49k2wnmyh8-python3.13-pydantic-2.13.4/lib/python3.13/site-packages/pydantic/type_adapter.py:441: in validate_python
    return self.validator.validate_python(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;PipelineListItem&#x27;)]]` is not fully defined; you should define `typing.List[ForwardRef(&#x27;PipelineListItem&#x27;)]` and all referenced types, then call `.rebuild()` on the instance.
E
E   For further information visit https://errors.pydantic.dev/2.13/u/class-not-fully-defined
------------------------------ Captured log call -------------------------------
DEBUG    llama_cloud._base_client:_base_client.py:484 Request options: {&#x27;method&#x27;: &#x27;get&#x27;, &#x27;url&#x27;: &#x27;/api/v1/projects/proj-1&#x27;, &#x27;params&#x27;: {}}
DEBUG    llama_cloud._base_client:_base_client.py:1003 Sending HTTP Request: GET http://127.0.0.1:4010/api/v1/projects/proj-1
DEBUG    llama_cloud._base_client:_base_client.py:1041 HTTP Response: GET http://127.0.0.1:4010/api/v1/projects/proj-1 &quot;200 OK&quot; Headers({&#x27;content-length&#x27;: &#x27;55&#x27;, &#x27;content-type&#x27;: &#x27;application/json&#x27;})
DEBUG    llama_cloud._base_client:_base_client.py:484 Request options: {&#x27;method&#x27;: &#x27;get&#x27;, &#x27;url&#x27;: &#x27;/api/v1/pipelines&#x27;, &#x27;params&#x27;: {&#x27;organization_id&#x27;: None, &#x27;pipeline_name&#x27;: &#x27;docs&#x27;, &#x27;project_id&#x27;: &#x27;proj-1&#x27;}}
DEBUG    llama_cloud._base_client:_base_client.py:1003 Sending HTTP Request: GET http://127.0.0.1:4010/api/v1/pipelines?pipeline_name=docs&amp;project_id=proj-1
DEBUG    llama_cloud._base_client:_base_client.py:1041 HTTP Response: GET http://127.0.0.1:4010/api/v1/pipelines?pipeline_name=docs&amp;project_id=proj-1 &quot;200 OK&quot; Headers({&#x27;content-length&#x27;: &#x27;187&#x27;, &#x27;content-type&#x27;: &#x27;application/json&#x27;})
=========================== short test summary info ============================
FAILED tests/test_index_api_utils.py::test_name_lookup_reports_a_pipeline_deleted_after_listing_as_not_found - pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;Pip...
FAILED tests/test_index_api_utils.py::test_name_lookup_reads_the_live_pipeline_by_id - pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;Pip...
ERROR tests/test_index_api_utils.py::test_name_lookup_reads_the_live_pipeline_by_id - AssertionError: RESPX: some routes were not called!
ERROR tests/test_index_api_utils.py::test_name_lookup_reports_a_pipeline_deleted_after_listing_as_not_found - AssertionError: RESPX: some routes were not called!
============ 2 failed, 494 passed, 3983 skipped, 2 errors in 6.83s =============</pre>
