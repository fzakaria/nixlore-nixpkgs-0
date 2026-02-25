From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.instructor: 1.14.4 -> 1.14.5
Date: Wed, 25 Feb 2026 20:00:46 +0000
Message-ID: <494122.c3961696069@nixpkgs.nixlore.dev>
In-Reply-To: <494122@nixpkgs.nixlore.dev>
References: <494122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494122#issuecomment-3961696069
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494122`
Commit: `5d68b3de51a5808021a649403ab5db1d4dcb936f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)

  :white_check_mark: 6 packages built:

- python313Packages.instructor
- python313Packages.instructor.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- shell-gpt
- shell-gpt.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)

  :white_check_mark: 6 packages built:

- python313Packages.instructor
- python313Packages.instructor.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- shell-gpt
- shell-gpt.dist

---
### `x86_64-darwin`

  :white_check_mark: 6 packages built:

- python313Packages.instructor
- python313Packages.instructor.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- shell-gpt
- shell-gpt.dist

---
### `aarch64-darwin`

  :white_check_mark: 6 packages built:

- python313Packages.instructor
- python313Packages.instructor.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- shell-gpt
- shell-gpt.dist

---

Error logs: `x86_64-linux`

crewai
<pre>  /nix/store/lkl47vib5c59aimgz9f8ryqnpl8i8bqb-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-b012bm6_&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/llms/test_tool_call_streaming.py::TestGeminiToolCallStreaming::test_gemini_streaming_emits_tool_call_events - ImportError: Google Gen AI native provider not available, to install: uv ad...
FAILED tests/llms/test_tool_call_streaming.py::TestGeminiToolCallStreaming::test_gemini_streaming_multiple_tool_calls_unique_ids - ImportError: Google Gen AI native provider not available, to install: uv ad...
FAILED tests/llms/test_tool_call_streaming.py::TestAzureToolCallStreaming::test_azure_streaming_emits_tool_call_events - ImportError: Azure AI Inference native provider not available, to install: ...
FAILED tests/llms/test_tool_call_streaming.py::TestAnthropicToolCallStreaming::test_anthropic_streaming_emits_tool_call_events - ModuleNotFoundError: No module named &#x27;anthropic&#x27;
FAILED tests/utilities/test_events.py::test_agent_emits_execution_error_event - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;invoke&#x27;
FAILED tests/llms/test_tool_call_streaming.py::TestOpenAIToolCallStreaming::test_openai_streaming_emits_tool_call_events - openai.APIConnectionError: Connection error.
FAILED tests/llms/test_tool_call_streaming.py::TestToolCallStreamingEventStructure::test_tool_call_event_accumulates_arguments - openai.APIConnectionError: Connection error.
FAILED tests/llms/test_tool_call_streaming.py::TestToolCallStreamingEventStructure::test_tool_call_events_have_consistent_tool_id - openai.APIConnectionError: Connection error.
FAILED tests/llms/test_tool_call_streaming.py::TestMixedStreamingEvents::test_streaming_distinguishes_text_and_tool_calls - openai.APIConnectionError: Connection error.
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/agents/test_a2a_trust_completion_status.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/age...
ERROR tests/agents/test_agent_a2a_wrapping.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/age...
===== 9 failed, 1213 passed, 1 skipped, 9044 warnings, 5 errors in 16.59s ======</pre>

---

Error logs: `aarch64-linux`

crewai
<pre>  /nix/store/ymrm6q2syggj4hampp8npj7qy1dw7mpn-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-_hkhlvsm&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utilities/test_events.py::test_agent_emits_execution_error_event - AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;invoke&#x27;
FAILED tests/llms/test_tool_call_streaming.py::TestToolCallStreamingEventStructure::test_tool_call_events_have_consistent_tool_id - openai.APIConnectionError: Connection error.
FAILED tests/llms/test_tool_call_streaming.py::TestOpenAIToolCallStreaming::test_openai_streaming_emits_tool_call_events - openai.APIConnectionError: Connection error.
FAILED tests/llms/test_tool_call_streaming.py::TestMixedStreamingEvents::test_streaming_distinguishes_text_and_tool_calls - openai.APIConnectionError: Connection error.
FAILED tests/llms/test_tool_call_streaming.py::TestGeminiToolCallStreaming::test_gemini_streaming_emits_tool_call_events - ImportError: Google Gen AI native provider not available, to install: uv ad...
FAILED tests/llms/test_tool_call_streaming.py::TestGeminiToolCallStreaming::test_gemini_streaming_multiple_tool_calls_unique_ids - ImportError: Google Gen AI native provider not available, to install: uv ad...
FAILED tests/llms/test_tool_call_streaming.py::TestAzureToolCallStreaming::test_azure_streaming_emits_tool_call_events - ImportError: Azure AI Inference native provider not available, to install: ...
FAILED tests/llms/test_tool_call_streaming.py::TestAnthropicToolCallStreaming::test_anthropic_streaming_emits_tool_call_events - ModuleNotFoundError: No module named &#x27;anthropic&#x27;
FAILED tests/llms/test_tool_call_streaming.py::TestToolCallStreamingEventStructure::test_tool_call_event_accumulates_arguments - openai.APIConnectionError: Connection error.
ERROR tests/a2a/test_a2a_integration.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_agent_card.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/a2a/utils/test_task.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/a2a...
ERROR tests/agents/test_a2a_trust_completion_status.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/age...
ERROR tests/agents/test_agent_a2a_wrapping.py - ImportError while importing test module &#x27;/build/source/lib/crewai/tests/age...
===== 9 failed, 1213 passed, 1 skipped, 2841 warnings, 5 errors in 20.58s ======</pre>
