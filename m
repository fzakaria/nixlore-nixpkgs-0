From: "herruzo99" <herruzo99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.108.0 -> 1.113.0
Date: Thu, 10 Dec 2026 18:15:00 +0000
Message-ID: <600360.c7595875735@nixpkgs.nixlore.dev>
In-Reply-To: <600360@nixpkgs.nixlore.dev>
References: <600360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600360#issuecomment-7595875735
X-GitHub-Login: herruzo99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600360`
Commit: `cc1bb1d8466b051ea1ad2bb505ecc87ad974324b`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- crewai
- python313Packages.llama-cloud
- python313Packages.crewai
- python313Packages.openai-agents
- python314Packages.crewai

  ✅ 86 packages built:

- agentic-radar
- aider-chat
- aider-chat-with-bedrock
- cai
- aider-chat-full
- aider-chat-with-playwright
- changedetection-io
- cartography
- aider-chat-with-browser
- headroom
- litellm
- python313Packages.banks
- aider-chat-with-help
- python313Packages.dspy
- python313Packages.litellm
- python313Packages.litellm-proxy-extras
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- hindsight-api-slim
- newelle
- python313Packages.google-cloud-aiplatform
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-database
- paperless-ngx
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-embeddings-openai
- python314Packages.banks
- python314Packages.dspy
- python314Packages.google-cloud-aiplatform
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
- python314Packages.llama-index-readers-database
- python313Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-vector-stores-postgres
- shell-gpt
- python314Packages.llama-index-node-parser-docling
- python313Packages.llama-index-readers-file
- python314Packages.llama-index-readers-docling
- python314Packages.openai-agents
- tandoor-recipes

---

Error logs: `x86_64-linux`

crewai
<pre>    warnings.warn(

lib/crewai/tests/rag/chromadb/test_metadata_filter.py::test_search_applies_flat_metadata_filter
lib/crewai/tests/rag/chromadb/test_metadata_filter.py::test_search_applies_flat_metadata_filter
lib/crewai/tests/rag/chromadb/test_metadata_filter.py::test_search_applies_flat_metadata_filter
  /nix/store/b64243iz8v1mjfkw270sqbphq8djgs58-python3.14-chromadb-1.5.9/lib/python3.14/site-packages/chromadb/api/types.py:946: DeprecationWarning: The EmbeddingFunction class does not implement build_from_config(). This will be required in a future version.
    or self.build_from_config(self.get_config()) is NotImplemented

../../../../nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-q9sax23r&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-go7cy7uk&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sqlite_connection_lifecycle.py::test_parallel_processes_initialize_flow_db[False] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lw...
=== 1 failed, 4371 passed, 66 skipped, 166244 warnings in 990.83s (0:16:30) ====</pre>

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
============ 2 failed, 494 passed, 3983 skipped, 2 errors in 47.72s ============</pre>

python313Packages.crewai
<pre>    warnings.warn(

lib/crewai/tests/rag/chromadb/test_metadata_filter.py::test_search_applies_flat_metadata_filter
lib/crewai/tests/rag/chromadb/test_metadata_filter.py::test_search_applies_flat_metadata_filter
lib/crewai/tests/rag/chromadb/test_metadata_filter.py::test_search_applies_flat_metadata_filter
  /nix/store/f1hmymrk21kymcm33rll257yzy5bl8iz-python3.13-chromadb-1.5.9/lib/python3.13/site-packages/chromadb/api/types.py:946: DeprecationWarning: The EmbeddingFunction class does not implement build_from_config(). This will be required in a future version.
    or self.build_from_config(self.get_config()) is NotImplemented

../../../../nix/store/1svxqwzvvd9w517vg4k3rx1mfmd17kyq-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/1svxqwzvvd9w517vg4k3rx1mfmd17kyq-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-8y_pf5zk&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/1svxqwzvvd9w517vg4k3rx1mfmd17kyq-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/1svxqwzvvd9w517vg4k3rx1mfmd17kyq-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-0s3ryvu4&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_conversation.py::test_overlapping_agent_turns_are_rejected_before_mutating_history[session-b-True-False] - assert False
=== 1 failed, 4371 passed, 66 skipped, 158393 warnings in 927.56s (0:15:27) ====</pre>

python313Packages.openai-agents
<pre>  /nix/store/8bszidcw4qwnrajypiwsb6ah06hg62gi-python3.13-websockets-17.0.1/lib/python3.13/site-packages/websockets/legacy/__init__.py:6: DeprecationWarning: websockets.legacy is deprecated; see https://websockets.readthedocs.io/en/stable/howto/upgrade.html for upgrade instructions
    warnings.warn(  # deprecated in 14.0 - 2024-11-09

tests/realtime/test_twilio_example.py::test_transport_closes_before_disconnect_is_received[False]
  /nix/store/vk405vg085z7k157ax1mr7f6zwgdvrfv-python3.13-uvicorn-0.51.0/lib/python3.13/site-packages/uvicorn/protocols/websockets/websockets_impl.py:40: UvicornDeprecationWarning: The `websockets` implementation is deprecated, and `--ws websockets` will point at the `websockets-sansio` implementation in a future release. Use `--ws websockets-sansio` or `--ws auto` to switch now.
    warnings.warn(

tests/realtime/test_twilio_example.py::test_transport_closes_before_disconnect_is_received[False]
tests/realtime/test_twilio_example.py::test_transport_closes_before_disconnect_is_received[True]
  /nix/store/8bszidcw4qwnrajypiwsb6ah06hg62gi-python3.13-websockets-17.0.1/lib/python3.13/site-packages/websockets/legacy/server.py:1168: DeprecationWarning: remove second argument of ws_handler
    warnings.warn(&quot;remove second argument of ws_handler&quot;, DeprecationWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/extensions/memory/test_advanced_sqlite_session.py::test_pop_item_claim_is_unique_across_processes - assert False
 +  where False = all(&lt;generator object test_pop_item_claim_is_unique_across_processes.&lt;locals&gt;.&lt;genexpr&gt; at 0x7fff538a72a0&gt;)
FAILED tests/extensions/memory/test_advanced_sqlite_session.py::test_concurrent_structure_table_claims_leave_one_coherent_owner - assert False
 +  where False = wait(timeout=30)
 +    where wait = &lt;Event at 0x7fff516f7bf0 unset&gt;.wait
= 2 failed, 11594 passed, 101 skipped, 19 deselected, 8 warnings in 1206.75s (0:20:06) =</pre>

python314Packages.crewai
<pre>lib/crewai/tests/test_project.py::test_agent_llm_given_as_a_mapping_in_yaml
  /build/source/lib/crewai/tests/test_project.py:261: DeprecationWarning: function_calling_llm is deprecated and will be removed in a future release.
    assert isinstance(researcher.function_calling_llm, BaseLLM)

lib/crewai/tests/test_project.py::test_agent_llm_given_as_a_mapping_in_yaml
  /build/source/lib/crewai/tests/test_project.py:262: DeprecationWarning: function_calling_llm is deprecated and will be removed in a future release.
    assert researcher.function_calling_llm.temperature == 0.1

../../../../nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469
  /nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-6ikfrhd0&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423
  /nix/store/9fkgiyhry8cx0qb9z79z90z3l04hdy1a-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-x74dhdwz&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_sqlite_connection_lifecycle.py::test_parallel_processes_initialize_flow_db[False] - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lw...
=== 1 failed, 4371 passed, 66 skipped, 166235 warnings in 978.98s (0:16:18) ====</pre>
