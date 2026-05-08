From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-genai: 1.67.0 -> 1.74.0
Date: Fri, 08 May 2026 22:56:55 +0000
Message-ID: <515940.c4410457467@nixpkgs.nixlore.dev>
In-Reply-To: <515940@nixpkgs.nixlore.dev>
References: <515940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515940#issuecomment-4410457467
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

  :x: 41 packages failed to build:

- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- frigate
- gpt-cli
- gpt-cli.dist
- ha-mcp
- ha-mcp.dist
- mcp-nixos
- mcp-nixos.dist
- newelle
- open-webui
- open-webui.dist
- oterm
- oterm.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.instructor
- python313Packages.instructor.dist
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
- python314Packages.chatlas
- python314Packages.chatlas.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- shell-gpt
- shell-gpt.dist
- tests.home-assistant-components.google_generative_ai_conversation

  :white_check_mark: 6 packages built:

- python313Packages.chatlas
- python313Packages.chatlas.dist
- python313Packages.google-genai
- python313Packages.google-genai.dist
- python314Packages.google-genai
- python314Packages.google-genai.dist

---

Error logs: `x86_64-linux`

python313Packages.langchain-google-genai
<pre>E             Omitting 8 identical items, use -vv to show
E             Differing items:
E             {&#x27;grounding_supports&#x27;: [{&#x27;confidence_scores&#x27;: [0.95], &#x27;grounding_chunk_indices&#x27;: [0], &#x27;rendered_parts&#x27;: None, &#x27;segment&#x27;: {&#x27;end_index&#x27;: 13, &#x27;...
E
E             ...Full output truncated (2 lines hidden), use &#x27;-vv&#x27; to show

tests/unit_tests/test_chat_models.py:1557: AssertionError

------------------------------------------- benchmark: 1 tests ------------------------------------------
Name (time in s)        Min     Max    Mean  StdDev  Median     IQR  Outliers     OPS  Rounds  Iterations
---------------------------------------------------------------------------------------------------------
test_init_time       1.5411  2.2488  1.8550  0.2552  1.8538  0.2429       2;0  0.5391       5           1
---------------------------------------------------------------------------------------------------------

Legend:
  Outliers: 1 Standard Deviation from Mean; 1.5 IQR (InterQuartile Range) from 1st Quartile and 3rd Quartile.
  OPS: Operations Per Second, computed as 1 / Mean
=========================== short test summary info ============================
FAILED tests/unit_tests/test_chat_models.py::test_response_to_result_grounding_metadata[raw_response2-expected_grounding_metadata2] - AssertionError: assert {&#x27;google_maps...images&#x27;], ...} == {&#x27;google_maps...im...
================= 1 failed, 252 passed, 3 deselected in 46.37s =================</pre>
