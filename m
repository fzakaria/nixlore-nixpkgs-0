From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-ai-generativelanguage: adjust dependencies
Date: Sat, 03 Jan 2026 00:13:02 +0000
Message-ID: <476421.c3706515237@nixpkgs.nixlore.dev>
In-Reply-To: <476421@nixpkgs.nixlore.dev>
References: <476421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476421#issuecomment-3706515237
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476421`
Commit: `3ec403ac1fb788593baee9781a2ef5dbdda5aad7`

---
### `x86_64-linux`

  :x: 66 packages failed to build:

- open-webui
- open-webui.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.langchain-mongodb
- python313Packages.langchain-mongodb.dist
- python313Packages.langgraph-checkpoint-mongodb
- python313Packages.langgraph-checkpoint-mongodb.dist
- python313Packages.langgraph-store-mongodb
- python313Packages.langgraph-store-mongodb.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.flyingsquid
- python314Packages.flyingsquid.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.langgraph.dist
- python314Packages.open-interpreter
- python314Packages.open-interpreter.dist
- python314Packages.pgmpy
- python314Packages.pgmpy.dist

  :white_check_mark: 143 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- frigate
- gpt-cli
- gpt-cli.dist
- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- pentestgpt
- pentestgpt.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.google-ai-generativelanguage
- python313Packages.google-ai-generativelanguage.dist
- python313Packages.google-generativeai
- python313Packages.google-generativeai.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-core
- python313Packages.langchain-core.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.langchain-google-genai
- python313Packages.langchain-google-genai.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.langchain-ollama
- python313Packages.langchain-ollama.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-perplexity
- python313Packages.langchain-perplexity.dist
- python313Packages.langchain-tests
- python313Packages.langchain-tests.dist
- python313Packages.langchain-text-splitters
- python313Packages.langchain-text-splitters.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-checkpoint-sqlite
- python313Packages.langgraph-checkpoint-sqlite.dist
- python313Packages.langgraph-checkpoint.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.langsmith
- python313Packages.langsmith.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python314Packages.google-ai-generativelanguage
- python314Packages.google-ai-generativelanguage.dist
- python314Packages.google-generativeai
- python314Packages.google-generativeai.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
- python314Packages.langchain-core
- python314Packages.langchain-core.dist
- python314Packages.langchain-google-genai
- python314Packages.langchain-google-genai.dist
- python314Packages.langchain-groq
- python314Packages.langchain-groq.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.langchain-ollama
- python314Packages.langchain-ollama.dist
- python314Packages.langchain-perplexity
- python314Packages.langchain-perplexity.dist
- python314Packages.langchain-tests
- python314Packages.langchain-tests.dist
- python314Packages.langchain-text-splitters
- python314Packages.langchain-text-splitters.dist
- python314Packages.langgraph-checkpoint
- python314Packages.langgraph-checkpoint-sqlite
- python314Packages.langgraph-checkpoint-sqlite.dist
- python314Packages.langgraph-checkpoint.dist
- python314Packages.langsmith
- python314Packages.langsmith.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- shell-gpt
- shell-gpt.dist

---

Error logs: `x86_64-linux`

python313Packages.langchain-community
<pre>WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum &gt; $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
[parameters: (0, 0, &#x27;r&#x27;, &#x27;p&#x27;, &#x27;f&#x27;, &#x27;pg_catalog&#x27;, &#x27;schema_a&#x27;, &#x27;user&#x27;)]
(Background on this error at: https://sqlalche.me/e/20/f405)
FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
 Emitted warnings: [].
== 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 18.06s ===
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 186327
API Key: foooo
post: trace=019b8127-0b1b-7d83-b3d8-b4533ffff51f,id=019b8127-0b1b-7d83-b3d8-b4533ffff51f; trace=019b8127-0b1b-7d83-b3d8-b4533ffff51f,id=019b8127-0b22-7ad1-82a1-32001e537910; trace=019b8127-0b1b-7d83-b3d8-b4533ffff51f,id=019b8127-0b23-7fa3-9b82-6565df2043c8; trace=019b8127-0b1b-7d83-b3d8-b4533ffff51f,id=019b8127-0b24-75b0-83b8-918afa97f08c; trace=019b8127-0b1b-7d83-b3d8-b4533ffff51f,id=019b8127-0b24-75b0-83b8-919e21a81b47; trace=019b8127-0b25-7253-8ac4-fc6b76818ce7,id=019b8127-0b25-7253-8ac4-fc6b76818ce7; trace=019b8127-0b25-7253-8ac4-fc6b76818ce7,id=019b8127-0b26-74e1-9025-d9edd59dc274; trace=019b8127-0b25-7253-8ac4-fc6b76818ce7,id=019b8127-0b26-74e1-9025-d9f29cdff332; trace=019b8127-0b25-7253-8ac4-fc6b76818ce7,id=019b8127-0b27-7712-91f7-26f2c6b5821d; trace=019b8127-0b25-7253-8ac4-fc6b76818ce7,id=019b8127-0b27-7712-91f7-270e821b4d0b; trace=019b8127-0b28-7f10-b833-1be54a4f9517,id=019b8127-0b28-7f10-b833-1be54a4f9517; trace=019b8127-0b28-7f10-b833-1be54a4f9517,id=019b8127-0b29-79a3-8cb6-8018d3f061b5; trace=019b8127-0b28-7f10-b833-1be54a4f9517,id=019b8127-0b29-79a3-8cb6-8022c32f87a8; trace=019b8127-0b38-7a93-8b17-66bbfdaa7956,id=019b8127-0b38-7a93-8b17-66bbfdaa7956; trace=019b8127-0b38-7a93-8b17-66bbfdaa7956,id=019b8127-0b39-7331-accd-0496ad228e07; trace=019b8127-0b38-7a93-8b17-66bbfdaa7956,id=019b8127-0b39-7331-accd-04a92fc9f878; trace=019b8127-0b3a-7ff3-b82d-3447ddba31d8,id=019b8127-0b3a-7ff3-b82d-3447ddba31d8; trace=019b8127-0b3a-7ff3-b82d-3447ddba31d8,id=019b8127-0b3b-7b91-85b8-a2f561dd44e1; trace=019b8127-0b3c-73d3-a954-0d6422d6e76a,id=019b8127-0b3c-73d3-a954-0d6422d6e76a; trace=019b8127-0b3c-73d3-a954-0d6422d6e76a,id=019b8127-0b3c-73d3-a954-0d7521b695b9; trace=019b8127-0b3c-73d3-a954-0d6422d6e76a,id=019b8127-0b3d-7ac3-a3bf-c8143f30e5e6; trace=019b8127-0b3e-7a42-8ed6-439077b59aeb,id=019b8127-0b3e-7a42-8ed6-439077b59aeb; trace=019b8127-0b3e-7a42-8ed6-439077b59aeb,id=019b8127-0b3e-7a42-8ed6-43acde09ccb0; trace=019b8127-0b64-79d1-807a-10ad0e5bfdfd,id=019b8127-0b64-79d1-807a-10ad0e5bfdfd; trace=019b8127-0b68-7522-9848-b39c3036c936,id=019b8127-0b68-7522-9848-b39c3036c936; trace=019b8127-0b68-7522-9848-b39c3036c936,id=019b8127-0b68-7522-9848-b3ad0062cf69; trace=019b8127-0b69-7623-9792-ec5abe29bde9,id=019b8127-0b69-7623-9792-ec5abe29bde9; trace=019b8127-0b69-7623-9792-ec5abe29bde9,id=019b8127-0b69-7623-9792-ec6f03f44cf8; trace=019b8127-0b6c-73e2-b206-3a8442167210,id=019b8127-0b6c-73e2-b206-3a8442167210; trace=019b8127-0b6c-73e2-b206-3a8442167210,id=019b8127-0b6d-7861-b7bd-1f8c233e38b1; trace=019b8127-0b70-7b82-85f9-51a04f90fa19,id=019b8127-0b70-7b82-85f9-51a04f90fa19; trace=019b8127-0b70-7b82-85f9-51a04f90fa19,id=019b8127-0b70-7b82-85f9-51bcb0ee50e1; trace=019b8127-0b74-7dd0-8c68-211eb049c490,id=019b8127-0b74-7dd0-8c68-211eb049c490; trace=019b8127-0b74-7dd0-8c68-211eb049c490,id=019b8127-0b74-7dd0-8c68-212610a8eb7b; trace=019b8127-0b74-7dd0-8c68-211eb049c490,id=019b8127-0b74-7dd0-8c68-213ccb007a40; trace=019b8127-0b74-7dd0-8c68-211eb049c490,id=019b8127-0b75-7262-b396-8245cf9d637d; trace=019b8127-0b74-7dd0-8c68-211eb049c490,id=019b8127-0b76-7880-bcac-c506730dd1ef; trace=019b8127-0b79-7701-8ba2-cb3dff067678,id=019b8127-0b79-7701-8ba2-cb3dff067678; trace=019b8127-0b79-7701-8ba2-cb3dff067678,id=019b8127-0b79-7701-8ba2-cb4c5029f15c; trace=019b8127-0b79-7701-8ba2-cb3dff067678,id=019b8127-0b7a-7870-ac75-98b421ed21e6; trace=019b8127-0b79-7701-8ba2-cb3dff067678,id=019b8127-0b7b-7441-a188-b00c808d6eae; trace=019b8127-0b79-7701-8ba2-cb3dff067678,id=019b8127-0b7b-7441-a188-b014020becfb; trace=019b8127-0b81-7080-9bda-30e617ec62b2,id=019b8127-0b81-7080-9bda-30e617ec62b2; trace=019b8127-0b81-7080-9bda-30e617ec62b2,id=019b8127-0b83-7540-8b32-4cbcd283034f; trace=019b8127-0b81-7080-9bda-30e617ec62b2,id=019b8127-0b83-7540-8b32-4cc15756c1fa; trace=019b8127-0b81-7080-9bda-30e617ec62b2,id=019b8127-0b84-7f02-958d-61734ebc2033; trace=019b8127-0b81-7080-9bda-30e617ec62b2,id=019b8127-0b84-7f02-958d-61805ac93c35; trace=019b8127-0c6d-7821-8011-4fec437a0df1,id=019b8127-0c6d-7821-8011-4fec437a0df1; trace=019b8127-0c71-78a3-b575-7bf126a8e4e0,id=019b8127-0c71-78a3-b575-7bf126a8e4e0; trace=019b8127-13cd-7bd3-8c44-7caac790fd4d,id=019b8127-13cd-7bd3-8c44-7caac790fd4d
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 87260
API Key: foooo
post: trace=019b8127-14dc-7432-819f-a8b9dac9e930,id=019b8127-14dc-7432-819f-a8b9dac9e930; trace=019b8127-150c-7183-b5a3-4b75943011b2,id=019b8127-150c-7183-b5a3-4b75943011b2; trace=019b8127-1544-7b71-8edd-ce75de63ff55,id=019b8127-1544-7b71-8edd-ce75de63ff55; trace=019b8127-157b-79d3-967f-a63ecf5f643c,id=019b8127-157b-79d3-967f-a63ecf5f643c; trace=019b8127-1f15-73a0-8e76-a9f0faf2817b,id=019b8127-1f15-73a0-8e76-a9f0faf2817b; trace=019b8127-1f19-7df1-8278-782acba9a9cd,id=019b8127-1f19-7df1-8278-782acba9a9cd; trace=019b8127-1f1c-7550-afe8-ba1bb3ed3c06,id=019b8127-1f1c-7550-afe8-ba1bb3ed3c06; trace=019b8127-1f42-7f21-82e8-4025d265e44c,id=019b8127-1f42-7f21-82e8-4025d265e44c; trace=019b8127-1f47-7573-897b-47b747e0eb24,id=019b8127-1f47-7573-897b-47b747e0eb24; trace=019b8127-1f8e-7383-977d-bd34d43c0421,id=019b8127-1f8e-7383-977d-bd34d43c0421; trace=019b8127-1f92-7173-a4fc-b6543794afaa,id=019b8127-1f92-7173-a4fc-b6543794afaa; trace=019b8127-1f95-7420-819d-f92437e21a15,id=019b8127-1f95-7420-819d-f92437e21a15; trace=019b8127-1fa0-7bf0-acb0-3afd5cafd247,id=019b8127-1fa0-7bf0-acb0-3afd5cafd247; trace=019b8127-1fb7-7de0-b20a-c36b55417cd3,id=019b8127-1fb7-7de0-b20a-c36b55417cd3; trace=019b8127-1fbc-7a82-8f1c-6929c5f7ac1d,id=019b8127-1fbc-7a82-8f1c-6929c5f7ac1d; trace=019b8127-1fbf-7381-8dd1-7b1febaefefb,id=019b8127-1fbf-7381-8dd1-7b1febaefefb; trace=019b8127-1fc2-7b91-bbde-9b39210e9a63,id=019b8127-1fc2-7b91-bbde-9b39210e9a63; trace=019b8127-1fc5-7041-adb5-8a75cadc6542,id=019b8127-1fc5-7041-adb5-8a75cadc6542; trace=019b8127-1fc9-7483-b72a-25beb22f6cec,id=019b8127-1fc9-7483-b72a-25beb22f6cec; trace=019b8127-2150-70a2-9ca5-eb57402ce31c,id=019b8127-2150-70a2-9ca5-eb57402ce31c; trace=019b8127-2151-7402-a6d7-a5b300ea9444,id=019b8127-2151-7402-a6d7-a5b300ea9444; trace=019b8127-2152-7eb0-9114-7b2ba1faab45,id=019b8127-2152-7eb0-9114-7b2ba1faab45; trace=019b8127-2156-71e0-81bf-2eab17cb8cc1,id=019b8127-2156-71e0-81bf-2eab17cb8cc1; trace=019b8127-2158-7f50-9fff-0626ed561f70,id=019b8127-2158-7f50-9fff-0626ed561f70; trace=019b8127-2159-77b2-90da-3c4ab844b14e,id=019b8127-2159-77b2-90da-3c4ab844b14e; trace=019b8127-217d-76d2-ac46-f970d96d2107,id=019b8127-217d-76d2-ac46-f970d96d2107; trace=019b8127-2191-7b61-83d0-4a68888a6f9e,id=019b8127-2191-7b61-83d0-4a68888a6f9e; trace=019b8127-2196-79c3-ad69-222b42fad2cb,id=019b8127-2196-79c3-ad69-222b42fad2cb; trace=019b8127-21a1-7e83-8de2-6f9e96d7780e,id=019b8127-21a1-7e83-8de2-6f9e96d7780e; trace=019b8127-21d8-7310-8eae-278a66e40d89,id=019b8127-21d8-7310-8eae-278a66e40d89; trace=019b8127-21de-7011-b4f5-2c095430a277,id=019b8127-21de-7011-b4f5-2c095430a277; trace=019b8127-21e3-7d11-9002-f5d48536e093,id=019b8127-21e3-7d11-9002-f5d48536e093; trace=019b8127-21ee-78c1-ae0a-682c976ab04f,id=019b8127-21ee-78c1-ae0a-682c976ab04f; trace=019b8127-21f3-7171-931a-6cc90f6973e4,id=019b8127-21f3-7171-931a-6cc90f6973e4; trace=019b8127-21f4-7ec1-a404-20fa974f9431,id=019b8127-21f4-7ec1-a404-20fa974f9431; trace=019b8127-21fb-7c93-84ef-6cca41647404,id=019b8127-21fb-7c93-84ef-6cca41647404; trace=019b8127-21fd-7a73-8822-9b4b11f89f48,id=019b8127-21fd-7a73-8822-9b4b11f89f48; trace=019b8127-2203-7dd3-aea4-78506d5a1526,id=019b8127-2203-7dd3-aea4-78506d5a1526; trace=019b8127-2204-7171-a2e2-83a07685b48e,id=019b8127-2204-7171-a2e2-83a07685b48e; trace=019b8127-220e-7612-8e55-237603d04342,id=019b8127-220e-7612-8e55-237603d04342; trace=019b8127-2211-7940-a00f-59c4faeb1db9,id=019b8127-2211-7940-a00f-59c4faeb1db9; trace=019b8127-2219-74c2-8c01-d2ed3124add0,id=019b8127-2219-74c2-8c01-d2ed3124add0; trace=019b8127-2221-7342-aff7-310659afdb01,id=019b8127-2221-7342-aff7-310659afdb01; trace=019b8127-2226-7982-9fbb-7374e8a80109,id=019b8127-2226-7982-9fbb-7374e8a80109; trace=019b8127-2231-7552-b2d9-5a7014acd783,id=019b8127-2231-7552-b2d9-5a7014acd783; trace=019b8127-223e-7982-8c54-f830fad5bb18,id=019b8127-223e-7982-8c54-f830fad5bb18; trace=019b8127-224b-7a03-b1ef-b5c233092341,id=019b8127-224b-7a03-b1ef-b5c233092341; trace=019b8127-26de-7ed1-97a1-96fde0cb3797,id=019b8127-26de-7ed1-97a1-96fde0cb3797; trace=019b8127-26e2-72f2-bdc4-eeeeddec105e,id=019b8127-26e2-72f2-bdc4-eeeeddec105e; trace=019b8127-26e6-77d3-ad14-5268ce061a61,id=019b8127-26e6-77d3-ad14-5268ce061a61
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 49647
API Key: foooo
post: trace=019b8127-26e9-7903-88fe-beaa3203153c,id=019b8127-26e9-7903-88fe-beaa3203153c; trace=019b8127-26ed-7ef3-b414-82e1c883f027,id=019b8127-26ed-7ef3-b414-82e1c883f027; trace=019b8127-26f1-7123-9b85-8741fbdaadc1,id=019b8127-26f1-7123-9b85-8741fbdaadc1; trace=019b8127-26f4-70c2-85e7-daebe6900b44,id=019b8127-26f4-70c2-85e7-daebe6900b44; trace=019b8127-26f8-7f91-851b-141fcdba56e9,id=019b8127-26f8-7f91-851b-141fcdba56e9; trace=019b8127-26fb-7433-a02c-81e323d8f87d,id=019b8127-26fb-7433-a02c-81e323d8f87d; trace=019b8127-26fe-7b62-b9c1-aa107a16ef18,id=019b8127-26fe-7b62-b9c1-aa107a16ef18; trace=019b8127-2702-7b80-b815-dc3e1285bd30,id=019b8127-2702-7b80-b815-dc3e1285bd30; trace=019b8127-2705-7f83-a3ec-266c2769c812,id=019b8127-2705-7f83-a3ec-266c2769c812; trace=019b8127-2709-7971-b45e-f75877f2d10e,id=019b8127-2709-7971-b45e-f75877f2d10e; trace=019b8127-270c-7530-82e0-f965eff1db03,id=019b8127-270c-7530-82e0-f965eff1db03; trace=019b8127-270d-78a2-94f4-b7eb20e27ac7,id=019b8127-270d-78a2-94f4-b7eb20e27ac7; trace=019b8127-2710-7803-8131-bdc189ba9976,id=019b8127-2710-7803-8131-bdc189ba9976; trace=019b8127-272a-7ea1-8823-cfb9b5008e51,id=019b8127-272a-7ea1-8823-cfb9b5008e51; trace=019b8127-272e-7463-adea-3a1102f11093,id=019b8127-272e-7463-adea-3a1102f11093; trace=019b8127-2731-7950-a414-ba8e68887e3d,id=019b8127-2731-7950-a414-ba8e68887e3d; trace=019b8127-2734-77d3-bbff-9b334ad0fe63,id=019b8127-2734-77d3-bbff-9b334ad0fe63; trace=019b8127-2739-7573-98b5-27510eb4b64a,id=019b8127-2739-7573-98b5-27510eb4b64a; trace=019b8127-2743-7ce3-a437-5eb57357cc09,id=019b8127-2743-7ce3-a437-5eb57357cc09; trace=019b8127-2761-72a3-9a22-c41988e614e8,id=019b8127-2761-72a3-9a22-c41988e614e8; trace=019b8127-2762-7da1-89e3-e88df8a7b0fd,id=019b8127-2762-7da1-89e3-e88df8a7b0fd; trace=019b8127-2765-7753-9d66-21d278686f76,id=019b8127-2765-7753-9d66-21d278686f76; trace=019b8127-2766-7cd2-94d7-9f51e3d65bf3,id=019b8127-2766-7cd2-94d7-9f51e3d65bf3; trace=019b8127-2769-71d3-b9a5-c4f8ee0016b8,id=019b8127-2769-71d3-b9a5-c4f8ee0016b8; trace=019b8127-276a-7310-b058-be1bb6adc46f,id=019b8127-276a-7310-b058-be1bb6adc46f; trace=019b8127-276c-7a31-aaf2-e7cda8dd730b,id=019b8127-276c-7a31-aaf2-e7cda8dd730b; trace=019b8127-276d-7d72-91ec-84598e207b44,id=019b8127-276d-7d72-91ec-84598e207b44; trace=019b8127-2770-7971-add7-136897af9179,id=019b8127-2770-7971-add7-136897af9179; trace=019b8127-2771-74b3-ba79-eee3d132aef5,id=019b8127-2771-74b3-ba79-eee3d132aef5; trace=019b8127-2774-7123-825d-a0fa18f8698d,id=019b8127-2774-7123-825d-a0fa18f8698d; trace=019b8127-2775-7213-9636-c4bc46e03a8d,id=019b8127-2775-7213-9636-c4bc46e03a8d; trace=019b8127-2778-78b1-a95f-eafd83823c77,id=019b8127-2778-78b1-a95f-eafd83823c77; trace=019b8127-2779-7321-9f50-d89beca6856e,id=019b8127-2779-7321-9f50-d89beca6856e; trace=019b8127-277c-7130-b808-f2de3eb12999,id=019b8127-277c-7130-b808-f2de3eb12999; trace=019b8127-277d-7cc0-813e-21d2286f8990,id=019b8127-277d-7cc0-813e-21d2286f8990; trace=019b8127-2780-72b3-895f-3e50008ea42e,id=019b8127-2780-72b3-895f-3e50008ea42e; trace=019b8127-2781-7523-aa18-3312030d363e,id=019b8127-2781-7523-aa18-3312030d363e; trace=019b8127-2784-70f3-98c4-b5f2c8391357,id=019b8127-2784-70f3-98c4-b5f2c8391357; trace=019b8127-2785-79c0-9673-e98f0a7289a9,id=019b8127-2785-79c0-9673-e98f0a7289a9; trace=019b8127-28a2-7ae1-a4e2-e8632adc6d6a,id=019b8127-28a2-7ae1-a4e2-e8632adc6d6a; trace=019b8127-28a6-7b02-bd1c-d9ad737d3c94,id=019b8127-28a6-7b02-bd1c-d9ad737d3c94; trace=019b8127-28ab-7da0-a0e7-d59c5e505fcc,id=019b8127-28ab-7da0-a0e7-d59c5e505fcc; trace=019b8127-28af-7c32-8470-0e5d939e565c,id=019b8127-28af-7c32-8470-0e5d939e565c; trace=019b8127-299e-7491-9341-7df89cb31b58,id=019b8127-299e-7491-9341-7df89cb31b58; trace=019b8127-29a2-7142-8e9e-c9e75b22cec5,id=019b8127-29a2-7142-8e9e-c9e75b22cec5; trace=019b8127-29a5-7ac3-92ba-5fe6a9921e2b,id=019b8127-29a5-7ac3-92ba-5fe6a9921e2b; trace=019b8127-29a9-7211-8787-703cda540f32,id=019b8127-29a9-7211-8787-703cda540f32; trace=019b8127-29ae-7c60-95ed-9fc24048f29d,id=019b8127-29ae-7c60-95ed-9fc24048f29d</pre>

python314Packages.pgmpy
<pre>    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/nka950z7rk9smv94ywkvswx1nxwh1n7r-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/nka950z7rk9smv94ywkvswx1nxwh1n7r-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 119, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 27, in parse_version
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/ast.py&quot;, line 506, in visit
    return visitor(node)
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/ast.py&quot;, line 514, in generic_visit
    self.visit(item)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/ast.py&quot;, line 506, in visit
    return visitor(node)
  File &quot;&lt;string&gt;&quot;, line 24, in visit_Assign
AttributeError: &#x27;Constant&#x27; object has no attribute &#x27;s&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
