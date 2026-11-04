From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.litellm: 1.106.6 -> 1.108.0
Date: Wed, 04 Nov 2026 12:59:40 +0000
Message-ID: <583162.c6631261364@nixpkgs.nixlore.dev>
In-Reply-To: <583162@nixpkgs.nixlore.dev>
References: <583162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583162#issuecomment-6631261364
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583162`
Commit: `cb134ada64b72576705daa0184592e2ef7aa4f92`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- cai
- crewai
- python313Packages.crewai
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling
- python314Packages.crewai

  ✅ 70 packages built:

- python313Packages.litellm-proxy-extras
- python313Packages.banks
- python313Packages.litellm
- python313Packages.dspy
- litellm
- newelle
- python313Packages.llama-index
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-legacy
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-openai
- python314Packages.litellm-proxy-extras
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-cloud
- python313Packages.llama-index-graph-stores-neo4j
- python314Packages.banks
- python314Packages.litellm
- python314Packages.dspy
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-llms-openai
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-readers-database
- python314Packages.llama-index
- python314Packages.llama-index-legacy
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-cli
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-core
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.llama-index-node-parser-docling
- python314Packages.llama-index-readers-s3
- shell-gpt
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-llms-openai-like
- python314Packages.llama-index-embeddings-openai
- python313Packages.llama-index-readers-database
- python314Packages.llama-index-llms-ollama
- paperless-ngx
- python314Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-node-parser-docling
- python314Packages.llama-index-llms-openai
- tandoor-recipes

---

Error logs: `x86_64-linux`

cai
<pre>
tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/ast.py:46: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._handle_events&#x27; was never awaited
    return compile(source, filename, mode, flags,
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/voice/test_openai_stt.py::test_inactivity_timeout
  /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/ast.py:46: RuntimeWarning: coroutine &#x27;OpenAISTTTranscriptionSession._stream_audio&#x27; was never awaited
    return compile(source, filename, mode, flags,
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/mcp/test_mcp_util.py::test_get_all_function_tools - AttributeError: &#x27;Tool&#x27; object has no attribute &#x27;inputSchema&#x27;. Did you mean:...
============= 1 failed, 723 passed, 7 warnings in 92.11s (0:01:32) =============

Total CAI Session Cost: $0.000000</pre>

crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
= 12 failed, 3063 passed, 28 skipped, 6469 warnings, 3 errors in 298.27s (0:04:58) =</pre>

python313Packages.crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/xicrs...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
==== 12 failed, 3063 passed, 28 skipped, 3182 warnings, 3 errors in 58.00s =====</pre>

python314Packages.crewai
<pre>    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_true_returns_directly - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_trust_remote_completion_status_false_continues_conversation - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_client_connect_auth.py::test_connect_cancelled_during_initialize_recovers_auth_on_transport_unwind - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_a2a_trust_completion_status.py::test_default_trust_remote_completion_status_is_false - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_401 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_authentication_error_for_403 - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_raises_http_error_for_non_auth_status - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_classifies_mixed_exception_group - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_cancelled_on_enter_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/mcp/test_http_transport_auth.py::test_http_transport_connect_timeout_recovers_auth_on_exit - AttributeError: &lt;module &#x27;mcp.client.streamable_http&#x27; from &#x27;/nix/store/1sqdx...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_agent_with_a2a_creates_successfully - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
FAILED tests/agents/test_agent_a2a_wrapping.py::test_wrapper_is_applied_differently_per_instance - ImportError: cannot import name &#x27;A2AClientHTTPError&#x27; from &#x27;a2a.client.error...
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
= 12 failed, 3063 passed, 28 skipped, 6462 warnings, 3 errors in 299.87s (0:04:59) =</pre>
