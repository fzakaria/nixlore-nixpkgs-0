From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytag: 2.3.0 -> 2.3.2
Date: Thu, 10 Dec 2026 10:34:45 +0000
Message-ID: <600045.c7583112713@nixpkgs.nixlore.dev>
In-Reply-To: <600045@nixpkgs.nixlore.dev>
References: <600045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600045#issuecomment-7583112713
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600045`
Commit: `0284da039681fb2c2c4a3c07e96945bf6c52e997`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- music-assistant
- python313Packages.llama-cloud

  ✅ 68 packages built:

- aider-chat-with-help
- aider-chat-full
- newelle
- nocturne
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
- python313Packages.pyatv
- python313Packages.tinytag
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
- paperless-ngx
- python314Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.tinytag
- python314Packages.pyatv
- tests.home-assistant-components.apple_tv

---

music-assistant
<pre>            await controller.close()

        # Assertions
&gt;       assert len(captured_rows) == 1, f&quot;expected exactly one analysis row; got {len(captured_rows)}&quot;
E       AssertionError: expected exactly one analysis row; got 0
E       assert 0 == 1
E        +  where 0 = len([])

tests/integration/test_background_scan_streaming.py:144: AssertionError
=============================== warnings summary ===============================
tests/providers/msx_bridge/test_party_qr_cover.py::test_stamp_qr_on_cover_composites
  /build/source/tests/providers/msx_bridge/test_party_qr_cover.py:125: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    assert any(px == (255, 255, 255) for px in list(quadrant.getdata()))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
43 snapshots passed.
=========================== short test summary info ============================
FAILED tests/integration/test_background_scan_streaming.py::test_streaming_background_scan_loudness_end_to_end - AssertionError: expected exactly one analysis row; got 0
====== 1 failed, 13891 passed, 10 skipped, 1 warning in 679.01s (0:11:19) ======</pre>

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
DEBUG    llama_cloud._base_client:_base_client.py:1041 HTTP Response: GET http://127.0.0.1:4010/api/v1/pipelines?pipeline_name=docs&amp;project_id=proj-1 &quot;200 OK&quot; Headers({&#x27;content-length&#x27;: &#x27;140&#x27;, &#x27;content-type&#x27;: &#x27;application/json&#x27;})
=========================== short test summary info ============================
FAILED tests/test_index_api_utils.py::test_name_lookup_reads_the_live_pipeline_by_id - pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;Pip...
FAILED tests/test_index_api_utils.py::test_name_lookup_reports_a_pipeline_deleted_after_listing_as_not_found - pydantic.errors.PydanticUserError: `TypeAdapter[typing.List[ForwardRef(&#x27;Pip...
ERROR tests/test_index_api_utils.py::test_name_lookup_reads_the_live_pipeline_by_id - AssertionError: RESPX: some routes were not called!
ERROR tests/test_index_api_utils.py::test_name_lookup_reports_a_pipeline_deleted_after_listing_as_not_found - AssertionError: RESPX: some routes were not called!
============ 2 failed, 494 passed, 3983 skipped, 2 errors in 22.47s ============</pre>
