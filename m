From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.langchain-{community,experimental,mongodb}: fixes
Date: Mon, 05 Jan 2026 03:10:07 +0000
Message-ID: <476504.c3708789474@nixpkgs.nixlore.dev>
In-Reply-To: <476504@nixpkgs.nixlore.dev>
References: <476504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476504#issuecomment-3708789474
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476504`
Commit: `524e342fb8a311f2a8b55147b75559ea1db0e5a4`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist

  :white_check_mark: 14 packages built:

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
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist

---

Error logs: `aarch64-darwin`

python314Packages.langchain-mongodb
<pre>ERROR tests/unit_tests/test_tools.py::TestListMongoDBDatabaseToolUnit::test_init_from_env - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestListMongoDBDatabaseToolUnit::test_has_name - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestListMongoDBDatabaseToolUnit::test_has_input_schema - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestListMongoDBDatabaseToolUnit::test_input_schema_matches_invoke_params - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestQueryMongoDBCheckerToolUnit::test_no_overrides_DO_NOT_OVERRIDE - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestQueryMongoDBCheckerToolUnit::test_init - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestQueryMongoDBCheckerToolUnit::test_init_from_env - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestQueryMongoDBCheckerToolUnit::test_has_name - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestQueryMongoDBCheckerToolUnit::test_has_input_schema - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::TestQueryMongoDBCheckerToolUnit::test_input_schema_matches_invoke_params - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_tools.py::test_database_parse_command - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::test_initialization - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::test_init_from_texts - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::TestMongoDBAtlasVectorSearch::test_from_documents - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::TestMongoDBAtlasVectorSearch::test_from_texts - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::TestMongoDBAtlasVectorSearch::test_from_texts_with_metadatas - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::TestMongoDBAtlasVectorSearch::test_from_texts_with_metadatas_and_pre_filter - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::TestMongoDBAtlasVectorSearch::test_mmr - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
ERROR tests/unit_tests/test_vectorstores.py::TestMongoDBAtlasVectorSearch::test_auto_create_index - DeprecationWarning: &#x27;asyncio.get_event_loop_policy&#x27; is deprecated and slate...
============================== 58 errors in 2.34s ==============================</pre>
