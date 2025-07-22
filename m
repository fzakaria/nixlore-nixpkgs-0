From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testcontainers: 4.10.0 -> 4.12.0
Date: Tue, 22 Jul 2025 12:37:55 +0000
Message-ID: <427405.c3102538436@nixpkgs.nixlore.dev>
In-Reply-To: <427405@nixpkgs.nixlore.dev>
References: <427405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427405#issuecomment-3102538436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427405`
Commit: `310c43aba3f33646da4d8ecf8516b1c2ba9f5278`

---
### `x86_64-linux`

  :x: 49 packages failed to build:

- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- private-gpt
- private-gpt.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 89 packages built:

- gpt-cli
- gpt-cli.dist
- home-assistant-component-tests.home_connect
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- open-webui
- open-webui.dist
- python312Packages.aio-pika
- python312Packages.aio-pika.dist
- python312Packages.aiohomeconnect
- python312Packages.aiohomeconnect.dist
- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.cohere
- python312Packages.cohere.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.fireworks-ai
- python312Packages.fireworks-ai.dist
- python312Packages.httpx-sse
- python312Packages.httpx-sse.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-fireworks
- python312Packages.langchain-fireworks.dist
- python312Packages.langchain-mistralai
- python312Packages.langchain-mistralai.dist
- python312Packages.langgraph
- python312Packages.langgraph-sdk
- python312Packages.langgraph-sdk.dist
- python312Packages.langgraph.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.llm-command-r
- python312Packages.llm-command-r.dist
- python312Packages.llm-grok
- python312Packages.llm-grok.dist
- python312Packages.llm-mistral
- python312Packages.llm-mistral.dist
- python312Packages.llmx
- python312Packages.llmx.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.sse-starlette
- python312Packages.sse-starlette.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.testcontainers
- python312Packages.testcontainers.dist
- python313Packages.aio-pika
- python313Packages.aio-pika.dist
- python313Packages.aiohomeconnect
- python313Packages.aiohomeconnect.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.httpx-sse
- python313Packages.httpx-sse.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langgraph
- python313Packages.langgraph-sdk
- python313Packages.langgraph-sdk.dist
- python313Packages.langgraph.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-grok
- python313Packages.llm-grok.dist
- python313Packages.llm-mistral
- python313Packages.llm-mistral.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.sse-starlette
- python313Packages.sse-starlette.dist
- python313Packages.testcontainers
- python313Packages.testcontainers.dist

---

Error logs: `x86_64-linux`

python313Packages.mcp
<pre>      |     assert len(notifications_received) > 0
      | AssertionError: assert 0 > 0
      |  +  where 0 = len([])
      +------------------------------------
---------------------------- Captured stderr setup -----------------------------
INFO:     Started server process [537]
INFO:     Waiting for application startup.
INFO:     Application startup complete.
INFO:     Uvicorn running on http://127.0.0.1:40475 (Press CTRL+C to quit)
------------------------------ Captured log call -------------------------------
ERROR    mcp.client.streamable_http:streamable_http.py:160 Error parsing SSE message
Traceback (most recent call last):
  File "/nix/store/kav8qcnx0jfk5gjv0nyvdg023gdhs34m-python3.13-mcp-1.9.4/lib/python3.13/site-packages/mcp/client/streamable_http.py", line 149, in _handle_sse_event
    await read_stream_writer.send(session_message)
  File "/nix/store/1g8gkyj9mn6nb5lb294jf3b94fdyy575-python3.13-anyio-4.9.0/lib/python3.13/site-packages/anyio/streams/memory.py", line 255, in send
    raise BrokenResourceError from None
anyio.BrokenResourceError
=========================== short test summary info ============================
FAILED tests/shared/test_streamable_http.py::test_streamablehttp_client_get_stream - ExceptionGroup: unhandled errors in a TaskGroup (1 sub-exception)
=================== 1 failed, 327 passed, 1 skipped in 8.62s ===================</pre>
