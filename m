From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-genai: 1.67.0 -> 1.74.0
Date: Sat, 09 May 2026 04:16:40 +0000
Message-ID: <515940.c4411397267@nixpkgs.nixlore.dev>
In-Reply-To: <515940@nixpkgs.nixlore.dev>
References: <515940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515940#issuecomment-4411397267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515940`
Commit: `fcd13c6d2d75db3b3e387156e25b2ccd2098abbb`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- frigate
- newelle
- open-webui
- open-webui.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- tests.home-assistant-components.google_generative_ai_conversation

  :white_check_mark: 24 packages built:

- gpt-cli
- gpt-cli.dist
- ha-mcp
- ha-mcp.dist
- mcp-nixos
- mcp-nixos.dist
- oterm
- oterm.dist
- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.google-genai
- python314Packages.google-genai.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- shell-gpt
- shell-gpt.dist

---

Error logs: `x86_64-linux`

python313Packages.langchain-google-genai
<pre>E             Omitting 8 identical items, use -vv to show
E             Differing items:
E             {&#x27;grounding_supports&#x27;: [{&#x27;confidence_scores&#x27;: [0.95], &#x27;grounding_chunk_indices&#x27;: [0], &#x27;rendered_parts&#x27;: None, &#x27;segment&#x27;: {&#x27;end_index&#x27;: 13, &#x27;...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/unit_tests/test_chat_models.py:1557: AssertionError

------------------------------------------------ benchmark: 1 tests ------------------------------------------------
Name (time in ms)          Min       Max      Mean   StdDev    Median      IQR  Outliers     OPS  Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------
test_init_time        358.6756  385.8991  365.7144  11.5776  359.7158  11.2643       1;0  2.7344       5           1
--------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response2-expected_grounding_metadata2] - AssertionError: assert {&#x27;google_maps...images&#x27;], ...} == {&#x27;google_maps...im...
================= 1 failed, 252 passed, 3 deselected in 10.58s =================</pre>

python314Packages.langchain-google-genai
<pre>    VersionedUnionType = Union[builtin_types.UnionType, _UnionGenericAlias]

../../../../nix/store/y3k8kwa4kv2a4lwvplx5dmjj99d1x53x-python3.14-langchain-core-1.3.2/lib/python3.14/site-packages/langchain_core/_api/deprecation.py:25
  /nix/store/y3k8kwa4kv2a4lwvplx5dmjj99d1x53x-python3.14-langchain-core-1.3.2/lib/python3.14/site-packages/langchain_core/_api/deprecation.py:25: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1.fields import FieldInfo as FieldInfoV1

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html

------------------------------------------------ benchmark: 1 tests ------------------------------------------------
Name (time in ms)          Min       Max      Mean   StdDev    Median      IQR  Outliers     OPS  Rounds  Iterations
--------------------------------------------------------------------------------------------------------------------
test_init_time        367.7356  524.0374  450.6849  62.7895  432.2379  94.9535       2;0  2.2188       5           1
--------------------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response2-expected_grounding_metadata2] - AssertionError: assert {&#x27;google_maps...images&#x27;], ...} == {&#x27;google_maps...im...
=========== 1 failed, 252 passed, 3 deselected, 2 warnings in 10.95s ===========</pre>

tests.home-assistant-components.google_generative_ai_conversation
<pre>2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.conversation:entity_platform.py:440 Setting up google_generative_ai_conversation.conversation
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.stt:entity_platform.py:440 Setting up google_generative_ai_conversation.stt
2024-05-24 12:00:00.000 INFO     MainThread homeassistant.components.tts:entity_platform.py:440 Setting up google_generative_ai_conversation.tts
=============================== warnings summary ===============================
homeassistant/runner.py:176
  /build/source/homeassistant/runner.py:176: DeprecationWarning: &#x27;asyncio.DefaultEventLoopPolicy&#x27; is deprecated and slated for removal in Python 3.16
    class HassEventLoopPolicy(asyncio.DefaultEventLoopPolicy):  # type: ignore[name-defined,misc]

tests/conftest.py:156
  /build/source/tests/conftest.py:156: DeprecationWarning: &#x27;asyncio.set_event_loop_policy&#x27; is deprecated and slated for removal in Python 3.16
    asyncio.set_event_loop_policy(runner.HassEventLoopPolicy(False))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
2 snapshots passed. 1 snapshot unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/google_generative_ai_conversation/test_conversation.py::test_function_call - AssertionError: assert {&#x27;code_execut...l&#x27;: None, ...} == {&#x27;code_execut...l&#x27;...
================== 1 failed, 104 passed, 2 warnings in 34.15s ==================</pre>
