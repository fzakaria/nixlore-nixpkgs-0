From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlmodel: 0.0.24 -> 0.0.31
Date: Sun, 04 Jan 2026 11:00:19 +0000
Message-ID: <476819.c3707973631@nixpkgs.nixlore.dev>
In-Reply-To: <476819@nixpkgs.nixlore.dev>
References: <476819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476819#issuecomment-3707973631
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476819`
Commit: `f414ff52a53b026baab8b898533892196d1e30d1`

---
### `x86_64-linux`

  :x: 38 packages failed to build:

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
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.langchain-community
- python314Packages.langchain-community.dist
- python314Packages.langchain-experimental
- python314Packages.langchain-experimental.dist
- python314Packages.langchain-mongodb
- python314Packages.langchain-mongodb.dist
- python314Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb.dist
- python314Packages.langgraph-store-mongodb
- python314Packages.langgraph-store-mongodb.dist
- python314Packages.reflex
- python314Packages.reflex-chakra
- python314Packages.reflex-chakra.dist
- python314Packages.reflex.dist
- python314Packages.starlette-admin
- python314Packages.starlette-admin.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 82 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- mlflow-server
- mlflow-server.dist
- pentestgpt
- pentestgpt.dist
- python313Packages.databricks-sdk
- python313Packages.databricks-sdk.dist
- python313Packages.langchain
- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python313Packages.langchain-azure-dynamic-sessions
- python313Packages.langchain-azure-dynamic-sessions.dist
- python313Packages.langchain-classic
- python313Packages.langchain-classic.dist
- python313Packages.langchain-deepseek
- python313Packages.langchain-deepseek.dist
- python313Packages.langchain-openai
- python313Packages.langchain-openai.dist
- python313Packages.langchain-xai
- python313Packages.langchain-xai.dist
- python313Packages.langchain.dist
- python313Packages.langgraph
- python313Packages.langgraph-checkpoint-postgres
- python313Packages.langgraph-checkpoint-postgres.dist
- python313Packages.langgraph-prebuilt
- python313Packages.langgraph-prebuilt.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.pgvector
- python313Packages.pgvector.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.sqlalchemy-file
- python313Packages.sqlalchemy-file.dist
- python313Packages.sqlmodel
- python313Packages.sqlmodel.dist
- python313Packages.starlette-admin
- python313Packages.starlette-admin.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.databricks-sdk
- python314Packages.databricks-sdk.dist
- python314Packages.langchain
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
- python314Packages.langchain-azure-dynamic-sessions
- python314Packages.langchain-azure-dynamic-sessions.dist
- python314Packages.langchain-classic
- python314Packages.langchain-classic.dist
- python314Packages.langchain-deepseek
- python314Packages.langchain-deepseek.dist
- python314Packages.langchain-openai
- python314Packages.langchain-openai.dist
- python314Packages.langchain-xai
- python314Packages.langchain-xai.dist
- python314Packages.langchain.dist
- python314Packages.langgraph
- python314Packages.langgraph-checkpoint-postgres
- python314Packages.langgraph-checkpoint-postgres.dist
- python314Packages.langgraph-cli
- python314Packages.langgraph-cli.dist
- python314Packages.langgraph-prebuilt
- python314Packages.langgraph-prebuilt.dist
- python314Packages.langgraph-runtime-inmem
- python314Packages.langgraph-runtime-inmem.dist
- python314Packages.langgraph.dist
- python314Packages.pgvector
- python314Packages.pgvector.dist
- python314Packages.sqlalchemy-file
- python314Packages.sqlalchemy-file.dist
- python314Packages.sqlmodel
- python314Packages.sqlmodel.dist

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
=== 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 8.58s ===
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 186327
API Key: foooo
post: trace=019b88a1-cf1c-77a3-aa4a-e23a5b85c32c,id=019b88a1-cf1c-77a3-aa4a-e23a5b85c32c; trace=019b88a1-cf1c-77a3-aa4a-e23a5b85c32c,id=019b88a1-cf1f-7563-9b31-340558cabcbb; trace=019b88a1-cf1c-77a3-aa4a-e23a5b85c32c,id=019b88a1-cf20-7ae1-b175-f804338f8520; trace=019b88a1-cf1c-77a3-aa4a-e23a5b85c32c,id=019b88a1-cf20-7ae1-b175-f81e5aafc174; trace=019b88a1-cf1c-77a3-aa4a-e23a5b85c32c,id=019b88a1-cf20-7ae1-b175-f82d7d38bf86; trace=019b88a1-cf21-7b52-b31c-354cad2bdb19,id=019b88a1-cf21-7b52-b31c-354cad2bdb19; trace=019b88a1-cf21-7b52-b31c-354cad2bdb19,id=019b88a1-cf21-7b52-b31c-3557e3e01c30; trace=019b88a1-cf21-7b52-b31c-354cad2bdb19,id=019b88a1-cf21-7b52-b31c-356a3d67bbdf; trace=019b88a1-cf21-7b52-b31c-354cad2bdb19,id=019b88a1-cf21-7b52-b31c-35793f11a824; trace=019b88a1-cf21-7b52-b31c-354cad2bdb19,id=019b88a1-cf22-7b22-aa82-c1b38ddbebba; trace=019b88a1-cf22-7b22-aa82-c1cbdd35f8d6,id=019b88a1-cf22-7b22-aa82-c1cbdd35f8d6; trace=019b88a1-cf22-7b22-aa82-c1cbdd35f8d6,id=019b88a1-cf22-7b22-aa82-c1d4ca92560a; trace=019b88a1-cf22-7b22-aa82-c1cbdd35f8d6,id=019b88a1-cf22-7b22-aa82-c1e587036dd5; trace=019b88a1-cf29-7e63-a993-406c6d7ba888,id=019b88a1-cf29-7e63-a993-406c6d7ba888; trace=019b88a1-cf29-7e63-a993-406c6d7ba888,id=019b88a1-cf29-7e63-a993-40757eb0a59e; trace=019b88a1-cf29-7e63-a993-406c6d7ba888,id=019b88a1-cf29-7e63-a993-40895604978b; trace=019b88a1-cf2a-78d3-9cb3-91c59721111d,id=019b88a1-cf2a-78d3-9cb3-91c59721111d; trace=019b88a1-cf2a-78d3-9cb3-91c59721111d,id=019b88a1-cf2a-78d3-9cb3-91d0e2e6c37f; trace=019b88a1-cf2b-7600-85a7-a6f3f17e4915,id=019b88a1-cf2b-7600-85a7-a6f3f17e4915; trace=019b88a1-cf2b-7600-85a7-a6f3f17e4915,id=019b88a1-cf2b-7600-85a7-a70431e6b52d; trace=019b88a1-cf2b-7600-85a7-a6f3f17e4915,id=019b88a1-cf2b-7600-85a7-a71723991157; trace=019b88a1-cf2b-7600-85a7-a723bf4a176a,id=019b88a1-cf2b-7600-85a7-a723bf4a176a; trace=019b88a1-cf2b-7600-85a7-a723bf4a176a,id=019b88a1-cf2b-7600-85a7-a73f9fc704cf; trace=019b88a1-cf39-7d90-8d7c-ab7f967b3b44,id=019b88a1-cf39-7d90-8d7c-ab7f967b3b44; trace=019b88a1-cf3b-7c92-ae8d-9c160044538c,id=019b88a1-cf3b-7c92-ae8d-9c160044538c; trace=019b88a1-cf3b-7c92-ae8d-9c160044538c,id=019b88a1-cf3c-75c0-b12b-7c430da83d12; trace=019b88a1-cf3c-75c0-b12b-7c53f77bec55,id=019b88a1-cf3c-75c0-b12b-7c53f77bec55; trace=019b88a1-cf3c-75c0-b12b-7c53f77bec55,id=019b88a1-cf3c-75c0-b12b-7c6e2ceef390; trace=019b88a1-cf3d-79c1-b7e0-8dbb82f050dc,id=019b88a1-cf3d-79c1-b7e0-8dbb82f050dc; trace=019b88a1-cf3d-79c1-b7e0-8dbb82f050dc,id=019b88a1-cf3e-7ee3-9363-b982770ec052; trace=019b88a1-cf3f-7051-b959-73f30037a522,id=019b88a1-cf3f-7051-b959-73f30037a522; trace=019b88a1-cf3f-7051-b959-73f30037a522,id=019b88a1-cf3f-7051-b959-740bbad6b2c1; trace=019b88a1-cf40-7ac1-92e4-c9b58cfa0d9c,id=019b88a1-cf40-7ac1-92e4-c9b58cfa0d9c; trace=019b88a1-cf40-7ac1-92e4-c9b58cfa0d9c,id=019b88a1-cf40-7ac1-92e4-c9c62af7310d; trace=019b88a1-cf40-7ac1-92e4-c9b58cfa0d9c,id=019b88a1-cf40-7ac1-92e4-c9d7e264e956; trace=019b88a1-cf40-7ac1-92e4-c9b58cfa0d9c,id=019b88a1-cf41-73f3-be93-794e7d766078; trace=019b88a1-cf40-7ac1-92e4-c9b58cfa0d9c,id=019b88a1-cf41-73f3-be93-795f3b8c8211; trace=019b88a1-cf42-7d41-85a1-12e7bce44da1,id=019b88a1-cf42-7d41-85a1-12e7bce44da1; trace=019b88a1-cf42-7d41-85a1-12e7bce44da1,id=019b88a1-cf42-7d41-85a1-12f9b4731b47; trace=019b88a1-cf42-7d41-85a1-12e7bce44da1,id=019b88a1-cf42-7d41-85a1-130a485eaa8b; trace=019b88a1-cf42-7d41-85a1-12e7bce44da1,id=019b88a1-cf43-76b2-b3ad-c6e870a9d0ac; trace=019b88a1-cf42-7d41-85a1-12e7bce44da1,id=019b88a1-cf43-76b2-b3ad-c6fb41408140; trace=019b88a1-cf46-7cd0-8e86-03c2b5c84ddb,id=019b88a1-cf46-7cd0-8e86-03c2b5c84ddb; trace=019b88a1-cf46-7cd0-8e86-03c2b5c84ddb,id=019b88a1-cf47-7be3-bf7c-9a7924094bf3; trace=019b88a1-cf46-7cd0-8e86-03c2b5c84ddb,id=019b88a1-cf47-7be3-bf7c-9a83f93b1e76; trace=019b88a1-cf46-7cd0-8e86-03c2b5c84ddb,id=019b88a1-cf47-7be3-bf7c-9a997032ce85; trace=019b88a1-cf46-7cd0-8e86-03c2b5c84ddb,id=019b88a1-cf47-7be3-bf7c-9aa44419c83f; trace=019b88a1-d0c0-7c80-a6dd-a1cdfd14bc4d,id=019b88a1-d0c0-7c80-a6dd-a1cdfd14bc4d; trace=019b88a1-d0c3-7023-95b2-00d33522de8e,id=019b88a1-d0c3-7023-95b2-00d33522de8e; trace=019b88a1-d62c-7da2-858a-1bd45be7b9d5,id=019b88a1-d62c-7da2-858a-1bd45be7b9d5
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 87260
API Key: foooo
post: trace=019b88a1-d690-76f1-8340-7b59371c97f0,id=019b88a1-d690-76f1-8340-7b59371c97f0; trace=019b88a1-d6a2-79f0-8194-60a0bb5033cb,id=019b88a1-d6a2-79f0-8194-60a0bb5033cb; trace=019b88a1-d6b4-7f43-8d2a-ce6bab82d519,id=019b88a1-d6b4-7f43-8d2a-ce6bab82d519; trace=019b88a1-d6c6-7d21-a820-4a88eefe86fb,id=019b88a1-d6c6-7d21-a820-4a88eefe86fb; trace=019b88a1-daa7-7de2-9907-33e4b26be3f6,id=019b88a1-daa7-7de2-9907-33e4b26be3f6; trace=019b88a1-daa8-7e60-8e70-54ee97acc11f,id=019b88a1-daa8-7e60-8e70-54ee97acc11f; trace=019b88a1-daa9-7410-b24c-54014b73fb32,id=019b88a1-daa9-7410-b24c-54014b73fb32; trace=019b88a1-dab6-78c2-8048-b76fc72ed88c,id=019b88a1-dab6-78c2-8048-b76fc72ed88c; trace=019b88a1-dab8-7202-afdc-e87cf9ac61b8,id=019b88a1-dab8-7202-afdc-e87cf9ac61b8; trace=019b88a1-dad7-70b3-81f8-b621868b56d5,id=019b88a1-dad7-70b3-81f8-b621868b56d5; trace=019b88a1-dad8-7420-846b-feab9ef46a60,id=019b88a1-dad8-7420-846b-feab9ef46a60; trace=019b88a1-dad9-7093-8c3e-15599470c26a,id=019b88a1-dad9-7093-8c3e-15599470c26a; trace=019b88a1-dadd-7502-96a1-7f31ae1b5427,id=019b88a1-dadd-7502-96a1-7f31ae1b5427; trace=019b88a1-dae6-71a0-8a22-25519650fe03,id=019b88a1-dae6-71a0-8a22-25519650fe03; trace=019b88a1-dae7-7c10-9df3-8a30735bd0ee,id=019b88a1-dae7-7c10-9df3-8a30735bd0ee; trace=019b88a1-dae8-7693-99be-0b1518b56a0a,id=019b88a1-dae8-7693-99be-0b1518b56a0a; trace=019b88a1-dae9-7711-8c8f-4af77734b62a,id=019b88a1-dae9-7711-8c8f-4af77734b62a; trace=019b88a1-daea-7e32-a25c-dd14a488325f,id=019b88a1-daea-7e32-a25c-dd14a488325f; trace=019b88a1-daeb-7453-a749-8d1d31aa4a4b,id=019b88a1-daeb-7453-a749-8d1d31aa4a4b; trace=019b88a1-db80-7271-9d5a-5f9bebcc6164,id=019b88a1-db80-7271-9d5a-5f9bebcc6164; trace=019b88a1-db80-7271-9d5a-5fa76c8dc295,id=019b88a1-db80-7271-9d5a-5fa76c8dc295; trace=019b88a1-db80-7271-9d5a-5fb1ad351442,id=019b88a1-db80-7271-9d5a-5fb1ad351442; trace=019b88a1-db82-7973-bc47-96ca4b729259,id=019b88a1-db82-7973-bc47-96ca4b729259; trace=019b88a1-db84-7720-8440-0839c24c711a,id=019b88a1-db84-7720-8440-0839c24c711a; trace=019b88a1-db84-7720-8440-0844a75c59ac,id=019b88a1-db84-7720-8440-0844a75c59ac; trace=019b88a1-db9d-79b3-abcf-f530236afa3c,id=019b88a1-db9d-79b3-abcf-f530236afa3c; trace=019b88a1-dbae-7f73-a4ec-8a31763a5899,id=019b88a1-dbae-7f73-a4ec-8a31763a5899; trace=019b88a1-dbb3-7120-89a8-baf61afb25a7,id=019b88a1-dbb3-7120-89a8-baf61afb25a7; trace=019b88a1-dbb8-7ed1-b83e-602c2f9fa4cc,id=019b88a1-dbb8-7ed1-b83e-602c2f9fa4cc; trace=019b88a1-dbd3-7782-90b5-4f741ed6b2b7,id=019b88a1-dbd3-7782-90b5-4f741ed6b2b7; trace=019b88a1-dbd6-7d43-9f74-35c4040824ce,id=019b88a1-dbd6-7d43-9f74-35c4040824ce; trace=019b88a1-dbd8-7f10-b263-17da4e7601db,id=019b88a1-dbd8-7f10-b263-17da4e7601db; trace=019b88a1-dbe1-7c73-9436-f12d01705c29,id=019b88a1-dbe1-7c73-9436-f12d01705c29; trace=019b88a1-dbe8-7682-8369-7f717f3462dc,id=019b88a1-dbe8-7682-8369-7f717f3462dc; trace=019b88a1-dbe9-7712-abe7-d79c32001e94,id=019b88a1-dbe9-7712-abe7-d79c32001e94; trace=019b88a1-dbef-7302-9b3b-20c1d047a489,id=019b88a1-dbef-7302-9b3b-20c1d047a489; trace=019b88a1-dbf3-7250-86fb-0daa059ce3d0,id=019b88a1-dbf3-7250-86fb-0daa059ce3d0; trace=019b88a1-dbf9-7683-8531-c08137ef7de9,id=019b88a1-dbf9-7683-8531-c08137ef7de9; trace=019b88a1-dbfc-7db2-9194-a10ac91c8502,id=019b88a1-dbfc-7db2-9194-a10ac91c8502; trace=019b88a1-dc07-7612-aff4-99c68e610f48,id=019b88a1-dc07-7612-aff4-99c68e610f48; trace=019b88a1-dc08-7fc0-b52f-03258d55b8e1,id=019b88a1-dc08-7fc0-b52f-03258d55b8e1; trace=019b88a1-dc0c-70e1-9e7a-ba4413bcf79c,id=019b88a1-dc0c-70e1-9e7a-ba4413bcf79c; trace=019b88a1-dc15-7982-be9c-8abd1cc98528,id=019b88a1-dc15-7982-be9c-8abd1cc98528; trace=019b88a1-dc1a-7343-8b89-476020720950,id=019b88a1-dc1a-7343-8b89-476020720950; trace=019b88a1-dc26-7581-9cbb-17bc6689fc4f,id=019b88a1-dc26-7581-9cbb-17bc6689fc4f; trace=019b88a1-dc32-7cd3-8d03-5470e4203bba,id=019b88a1-dc32-7cd3-8d03-5470e4203bba; trace=019b88a1-dc3e-75d1-a1f8-0a0ced9ec8f1,id=019b88a1-dc3e-75d1-a1f8-0a0ced9ec8f1; trace=019b88a1-de77-7852-a3af-5249872ae78d,id=019b88a1-de77-7852-a3af-5249872ae78d; trace=019b88a1-de79-7d50-a806-b68ee56c7d77,id=019b88a1-de79-7d50-a806-b68ee56c7d77; trace=019b88a1-de7a-7530-99cb-b7e39b11e9a2,id=019b88a1-de7a-7530-99cb-b7e39b11e9a2
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 49647
API Key: foooo
post: trace=019b88a1-de7c-7411-8c76-c34944332220,id=019b88a1-de7c-7411-8c76-c34944332220; trace=019b88a1-de7d-7c60-8062-394ed419bcfd,id=019b88a1-de7d-7c60-8062-394ed419bcfd; trace=019b88a1-de7f-71d3-8e86-f09336cd798b,id=019b88a1-de7f-71d3-8e86-f09336cd798b; trace=019b88a1-de80-7060-ab52-4b8fd5f1ea6d,id=019b88a1-de80-7060-ab52-4b8fd5f1ea6d; trace=019b88a1-de81-7e73-a9ad-e17c3587d795,id=019b88a1-de81-7e73-a9ad-e17c3587d795; trace=019b88a1-de82-7053-895a-a7c67dfa95dd,id=019b88a1-de82-7053-895a-a7c67dfa95dd; trace=019b88a1-de84-7d43-ae9b-a619048fb36a,id=019b88a1-de84-7d43-ae9b-a619048fb36a; trace=019b88a1-de85-7772-af7e-3769dc94a2e3,id=019b88a1-de85-7772-af7e-3769dc94a2e3; trace=019b88a1-de86-7a42-826f-f9fc019f1c0d,id=019b88a1-de86-7a42-826f-f9fc019f1c0d; trace=019b88a1-de87-7242-a96b-6155d8d1ea3a,id=019b88a1-de87-7242-a96b-6155d8d1ea3a; trace=019b88a1-de88-7400-8943-8bc1122cc6b0,id=019b88a1-de88-7400-8943-8bc1122cc6b0; trace=019b88a1-de89-7893-acfd-6ce340c94730,id=019b88a1-de89-7893-acfd-6ce340c94730; trace=019b88a1-de8a-7ab0-bc12-11f02d8830e6,id=019b88a1-de8a-7ab0-bc12-11f02d8830e6; trace=019b88a1-de93-7ab1-a2c7-0df2f7257f8b,id=019b88a1-de93-7ab1-a2c7-0df2f7257f8b; trace=019b88a1-de94-7623-ae83-a50ee3fd0c86,id=019b88a1-de94-7623-ae83-a50ee3fd0c86; trace=019b88a1-de95-7b30-81d3-5ee1e011df66,id=019b88a1-de95-7b30-81d3-5ee1e011df66; trace=019b88a1-de96-7231-beac-0cd84f5debf2,id=019b88a1-de96-7231-beac-0cd84f5debf2; trace=019b88a1-de98-7ef3-a4b8-a57563d0fed6,id=019b88a1-de98-7ef3-a4b8-a57563d0fed6; trace=019b88a1-de9c-74f0-adb0-b33f70f9e43b,id=019b88a1-de9c-74f0-adb0-b33f70f9e43b; trace=019b88a1-dea9-7902-b7ff-cbc2803e9a08,id=019b88a1-dea9-7902-b7ff-cbc2803e9a08; trace=019b88a1-deaa-7680-89fc-6ebc98135ca2,id=019b88a1-deaa-7680-89fc-6ebc98135ca2; trace=019b88a1-deab-70e0-aa7b-f7168feb8eb1,id=019b88a1-deab-70e0-aa7b-f7168feb8eb1; trace=019b88a1-deac-7c01-a187-5fb99fb07dda,id=019b88a1-deac-7c01-a187-5fb99fb07dda; trace=019b88a1-dead-7853-8e2e-238d3cdbbdc3,id=019b88a1-dead-7853-8e2e-238d3cdbbdc3; trace=019b88a1-dead-7853-8e2e-239afcf75e3e,id=019b88a1-dead-7853-8e2e-239afcf75e3e; trace=019b88a1-deae-7a61-b42a-aabd09d680dd,id=019b88a1-deae-7a61-b42a-aabd09d680dd; trace=019b88a1-deaf-79d2-8348-82b1ee1b373d,id=019b88a1-deaf-79d2-8348-82b1ee1b373d; trace=019b88a1-deb0-7b83-8baa-e3a6168d4785,id=019b88a1-deb0-7b83-8baa-e3a6168d4785; trace=019b88a1-deb0-7b83-8baa-e3b41b632a8f,id=019b88a1-deb0-7b83-8baa-e3b41b632a8f; trace=019b88a1-deb1-7f43-9ba9-e1775232e318,id=019b88a1-deb1-7f43-9ba9-e1775232e318; trace=019b88a1-deb1-7f43-9ba9-e186a6d5147a,id=019b88a1-deb1-7f43-9ba9-e186a6d5147a; trace=019b88a1-deb2-7a72-a9f8-c6b82ba40212,id=019b88a1-deb2-7a72-a9f8-c6b82ba40212; trace=019b88a1-deb3-7af3-af25-1518ad7cbea8,id=019b88a1-deb3-7af3-af25-1518ad7cbea8; trace=019b88a1-deb4-7420-a08b-0b05b1c8abd8,id=019b88a1-deb4-7420-a08b-0b05b1c8abd8; trace=019b88a1-deb4-7420-a08b-0b119147c43f,id=019b88a1-deb4-7420-a08b-0b119147c43f; trace=019b88a1-deb5-7bc2-9bc4-2e1dfe2daceb,id=019b88a1-deb5-7bc2-9bc4-2e1dfe2daceb; trace=019b88a1-deb5-7bc2-9bc4-2e25dd97451e,id=019b88a1-deb5-7bc2-9bc4-2e25dd97451e; trace=019b88a1-deb6-7ec0-82fa-03520a9ab42b,id=019b88a1-deb6-7ec0-82fa-03520a9ab42b; trace=019b88a1-deb7-70f2-a17b-701d47f32a91,id=019b88a1-deb7-70f2-a17b-701d47f32a91; trace=019b88a1-df2d-7600-835a-36518c849123,id=019b88a1-df2d-7600-835a-36518c849123; trace=019b88a1-df2f-73c1-91c9-5bf1d401fac2,id=019b88a1-df2f-73c1-91c9-5bf1d401fac2; trace=019b88a1-df31-7b92-b8bb-9563b8197525,id=019b88a1-df31-7b92-b8bb-9563b8197525; trace=019b88a1-df32-7301-9b16-137f7595dedc,id=019b88a1-df32-7301-9b16-137f7595dedc; trace=019b88a1-df77-7453-bc68-703c1e96ebbf,id=019b88a1-df77-7453-bc68-703c1e96ebbf; trace=019b88a1-df79-7071-8b61-66dd122aa315,id=019b88a1-df79-7071-8b61-66dd122aa315; trace=019b88a1-df7b-7901-849f-b28f10f432e0,id=019b88a1-df7b-7901-849f-b28f10f432e0; trace=019b88a1-df7c-7d71-aa35-00643c339add,id=019b88a1-df7c-7d71-aa35-00643c339add; trace=019b88a1-df7e-7d11-bc5a-e3d9a934c456,id=019b88a1-df7e-7d11-bc5a-e3d9a934c456</pre>

python313Packages.reflex
<pre>    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2xdkq1cb8ig4igii1bpnaaacx50mcvnw-python3.13-hatchling-1.28.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py&quot;, line 161, in build
    build_hook.finalize(version, build_data, artifact)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/scripts/hatch_build.py&quot;, line 63, in finalize
    subprocess.run(
    ~~~~~~~~~~~~~~^
        [sys.executable, &quot;-m&quot;, &quot;reflex.utils.pyi_generator&quot;],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        check=True,
        ^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;reflex.utils.pyi_generator&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.langchain-community
<pre>WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum &gt; $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
[parameters: (0, 0, &#x27;r&#x27;, &#x27;p&#x27;, &#x27;f&#x27;, &#x27;pg_catalog&#x27;, &#x27;schema_a&#x27;, &#x27;user&#x27;)]
(Background on this error at: https://sqlalche.me/e/20/f405)
FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
 Emitted warnings: [].
=== 3 failed, 1071 passed, 688 skipped, 5 deselected, 541 warnings in 7.85s ====
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 186277
API Key: foooo
post: trace=019b88a1-e326-7523-b6ae-e8efee55c26d,id=019b88a1-e326-7523-b6ae-e8efee55c26d; trace=019b88a1-e326-7523-b6ae-e8efee55c26d,id=019b88a1-e32a-7143-80c8-2a07d0553717; trace=019b88a1-e326-7523-b6ae-e8efee55c26d,id=019b88a1-e32a-7143-80c8-2a14a1c628c0; trace=019b88a1-e326-7523-b6ae-e8efee55c26d,id=019b88a1-e32b-7ef3-aa5f-7a91b440105b; trace=019b88a1-e326-7523-b6ae-e8efee55c26d,id=019b88a1-e32c-7833-8c96-750a4cdf5afa; trace=019b88a1-e32c-7833-8c96-75193300b103,id=019b88a1-e32c-7833-8c96-75193300b103; trace=019b88a1-e32c-7833-8c96-75193300b103,id=019b88a1-e32c-7833-8c96-752f61dd27d9; trace=019b88a1-e32c-7833-8c96-75193300b103,id=019b88a1-e32d-70c3-9bf8-bf7fa0130e96; trace=019b88a1-e32c-7833-8c96-75193300b103,id=019b88a1-e32d-70c3-9bf8-bf814c082a66; trace=019b88a1-e32c-7833-8c96-75193300b103,id=019b88a1-e32d-70c3-9bf8-bf9afe4e0768; trace=019b88a1-e32d-70c3-9bf8-bfaaef9ebb95,id=019b88a1-e32d-70c3-9bf8-bfaaef9ebb95; trace=019b88a1-e32d-70c3-9bf8-bfaaef9ebb95,id=019b88a1-e32e-7101-ad1d-a0f354e31f4a; trace=019b88a1-e32d-70c3-9bf8-bfaaef9ebb95,id=019b88a1-e32e-7101-ad1d-a1062339c2dc; trace=019b88a1-e334-7a51-9254-b9cf2606e101,id=019b88a1-e334-7a51-9254-b9cf2606e101; trace=019b88a1-e334-7a51-9254-b9cf2606e101,id=019b88a1-e334-7a51-9254-b9d34e457fab; trace=019b88a1-e334-7a51-9254-b9cf2606e101,id=019b88a1-e334-7a51-9254-b9e5b8cc6e58; trace=019b88a1-e335-78d2-a061-d5fff8b66493,id=019b88a1-e335-78d2-a061-d5fff8b66493; trace=019b88a1-e335-78d2-a061-d5fff8b66493,id=019b88a1-e335-78d2-a061-d605b73f95bb; trace=019b88a1-e335-78d2-a061-d611c2537174,id=019b88a1-e335-78d2-a061-d611c2537174; trace=019b88a1-e335-78d2-a061-d611c2537174,id=019b88a1-e335-78d2-a061-d620a7b8357e; trace=019b88a1-e335-78d2-a061-d611c2537174,id=019b88a1-e335-78d2-a061-d63893f3e045; trace=019b88a1-e336-7ee2-a571-61426c76fc48,id=019b88a1-e336-7ee2-a571-61426c76fc48; trace=019b88a1-e336-7ee2-a571-61426c76fc48,id=019b88a1-e336-7ee2-a571-615c9c6abd6d; trace=019b88a1-e343-7423-8421-dcad4caa6f31,id=019b88a1-e343-7423-8421-dcad4caa6f31; trace=019b88a1-e345-76d1-bbce-df6ff88e4586,id=019b88a1-e345-76d1-bbce-df6ff88e4586; trace=019b88a1-e345-76d1-bbce-df6ff88e4586,id=019b88a1-e345-76d1-bbce-df7453729740; trace=019b88a1-e346-7b02-9401-31adf21c52e1,id=019b88a1-e346-7b02-9401-31adf21c52e1; trace=019b88a1-e346-7b02-9401-31adf21c52e1,id=019b88a1-e346-7b02-9401-31b2bc264c91; trace=019b88a1-e347-7781-ba05-31055dfe1cc5,id=019b88a1-e347-7781-ba05-31055dfe1cc5; trace=019b88a1-e347-7781-ba05-31055dfe1cc5,id=019b88a1-e347-7781-ba05-3110464e2513; trace=019b88a1-e348-7c03-9e56-78ae06ceb887,id=019b88a1-e348-7c03-9e56-78ae06ceb887; trace=019b88a1-e348-7c03-9e56-78ae06ceb887,id=019b88a1-e349-7c12-a2fc-c8304bb92d6a; trace=019b88a1-e34a-7702-8736-c64d964ab070,id=019b88a1-e34a-7702-8736-c64d964ab070; trace=019b88a1-e34a-7702-8736-c64d964ab070,id=019b88a1-e34a-7702-8736-c653355ac440; trace=019b88a1-e34a-7702-8736-c64d964ab070,id=019b88a1-e34a-7702-8736-c6677592b11b; trace=019b88a1-e34a-7702-8736-c64d964ab070,id=019b88a1-e34a-7702-8736-c67e750b5d6b; trace=019b88a1-e34a-7702-8736-c64d964ab070,id=019b88a1-e34b-7d32-98b5-ae330fe1d852; trace=019b88a1-e34c-7aa1-825b-22fe86f0f0b3,id=019b88a1-e34c-7aa1-825b-22fe86f0f0b3; trace=019b88a1-e34c-7aa1-825b-22fe86f0f0b3,id=019b88a1-e34c-7aa1-825b-2305f8246560; trace=019b88a1-e34c-7aa1-825b-22fe86f0f0b3,id=019b88a1-e34c-7aa1-825b-231d6194b0c6; trace=019b88a1-e34c-7aa1-825b-22fe86f0f0b3,id=019b88a1-e34c-7aa1-825b-232d200d29a9; trace=019b88a1-e34c-7aa1-825b-22fe86f0f0b3,id=019b88a1-e34d-71d1-b31f-614b5983892e; trace=019b88a1-e34f-7062-a52d-0fed2953e6e9,id=019b88a1-e34f-7062-a52d-0fed2953e6e9; trace=019b88a1-e34f-7062-a52d-0fed2953e6e9,id=019b88a1-e350-7611-85a8-762874523c50; trace=019b88a1-e34f-7062-a52d-0fed2953e6e9,id=019b88a1-e350-7611-85a8-76356a4afe3b; trace=019b88a1-e34f-7062-a52d-0fed2953e6e9,id=019b88a1-e350-7611-85a8-7649e3f8e3e4; trace=019b88a1-e34f-7062-a52d-0fed2953e6e9,id=019b88a1-e351-76d2-93f8-5645a1caaa8c; trace=019b88a1-e3e6-7fe2-b045-4cd024718f64,id=019b88a1-e3e6-7fe2-b045-4cd024718f64; trace=019b88a1-e3e8-7510-8fd4-32ed442129f5,id=019b88a1-e3e8-7510-8fd4-32ed442129f5; trace=019b88a1-e91b-7920-95cb-412145efddb0,id=019b88a1-e91b-7920-95cb-412145efddb0
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 87206
API Key: foooo
post: trace=019b88a1-e975-7901-ae8f-9f1a5398f94a,id=019b88a1-e975-7901-ae8f-9f1a5398f94a; trace=019b88a1-e985-7a50-89fb-6c4689fe032b,id=019b88a1-e985-7a50-89fb-6c4689fe032b; trace=019b88a1-e995-7900-bb80-d71783bd603a,id=019b88a1-e995-7900-bb80-d71783bd603a; trace=019b88a1-e9a5-7342-acf3-c9b0694c8e7b,id=019b88a1-e9a5-7342-acf3-c9b0694c8e7b; trace=019b88a1-ecf1-7622-93e8-12e235c65f16,id=019b88a1-ecf1-7622-93e8-12e235c65f16; trace=019b88a1-ecf3-7b93-8163-8490a29240cd,id=019b88a1-ecf3-7b93-8163-8490a29240cd; trace=019b88a1-ecf4-7e20-a262-380c2a48cbda,id=019b88a1-ecf4-7e20-a262-380c2a48cbda; trace=019b88a1-ed00-7162-85b5-4a88c797f39c,id=019b88a1-ed00-7162-85b5-4a88c797f39c; trace=019b88a1-ed02-7810-8ee7-5e2409199f53,id=019b88a1-ed02-7810-8ee7-5e2409199f53; trace=019b88a1-ed21-7b91-bdb0-8e15a224da4f,id=019b88a1-ed21-7b91-bdb0-8e15a224da4f; trace=019b88a1-ed23-7cd3-a072-28348909a103,id=019b88a1-ed23-7cd3-a072-28348909a103; trace=019b88a1-ed24-74a3-906d-13fce5ced787,id=019b88a1-ed24-74a3-906d-13fce5ced787; trace=019b88a1-ed28-7b43-b087-e0c704dc5ca3,id=019b88a1-ed28-7b43-b087-e0c704dc5ca3; trace=019b88a1-ed30-7550-a2bd-62c3a0ff5a7a,id=019b88a1-ed30-7550-a2bd-62c3a0ff5a7a; trace=019b88a1-ed31-7d31-ac22-ac05e115d66d,id=019b88a1-ed31-7d31-ac22-ac05e115d66d; trace=019b88a1-ed33-7603-9220-e60d3bdc4723,id=019b88a1-ed33-7603-9220-e60d3bdc4723; trace=019b88a1-ed34-7902-85a7-430bb8732475,id=019b88a1-ed34-7902-85a7-430bb8732475; trace=019b88a1-ed35-7482-9dff-e38a93d97e0e,id=019b88a1-ed35-7482-9dff-e38a93d97e0e; trace=019b88a1-ed36-7ba3-b291-06b1cc471259,id=019b88a1-ed36-7ba3-b291-06b1cc471259; trace=019b88a1-edc0-7442-8169-bcd95bc42a18,id=019b88a1-edc0-7442-8169-bcd95bc42a18; trace=019b88a1-edc1-7ce3-9aeb-cc11942229af,id=019b88a1-edc1-7ce3-9aeb-cc11942229af; trace=019b88a1-edc1-7ce3-9aeb-cc2f2967a642,id=019b88a1-edc1-7ce3-9aeb-cc2f2967a642; trace=019b88a1-edc3-7c60-ac28-1b0bbc93f001,id=019b88a1-edc3-7c60-ac28-1b0bbc93f001; trace=019b88a1-edc4-7bf0-924d-98f2f9a90ed1,id=019b88a1-edc4-7bf0-924d-98f2f9a90ed1; trace=019b88a1-edc5-7922-961a-2a6e87079102,id=019b88a1-edc5-7922-961a-2a6e87079102; trace=019b88a1-edd2-7621-9476-8abe235b6899,id=019b88a1-edd2-7621-9476-8abe235b6899; trace=019b88a1-edda-7b52-be5a-38f4636be8f5,id=019b88a1-edda-7b52-be5a-38f4636be8f5; trace=019b88a1-eddc-72a0-a858-054f2fa885ed,id=019b88a1-eddc-72a0-a858-054f2fa885ed; trace=019b88a1-ede1-7660-bdbd-6799502342f7,id=019b88a1-ede1-7660-bdbd-6799502342f7; trace=019b88a1-edf9-7773-b974-c38ba774639f,id=019b88a1-edf9-7773-b974-c38ba774639f; trace=019b88a1-edfc-7831-81e3-f408a11712cf,id=019b88a1-edfc-7831-81e3-f408a11712cf; trace=019b88a1-edfe-7ed0-b114-dad05214379c,id=019b88a1-edfe-7ed0-b114-dad05214379c; trace=019b88a1-ee04-7dc3-ae9e-b1eb5583dfc0,id=019b88a1-ee04-7dc3-ae9e-b1eb5583dfc0; trace=019b88a1-ee07-7f51-8b60-268268ef7958,id=019b88a1-ee07-7f51-8b60-268268ef7958; trace=019b88a1-ee07-7f51-8b60-269b7fba4a0b,id=019b88a1-ee07-7f51-8b60-269b7fba4a0b; trace=019b88a1-ee0a-7e31-a3f2-591c8287f31c,id=019b88a1-ee0a-7e31-a3f2-591c8287f31c; trace=019b88a1-ee0b-7e93-9e25-c4947050a3c2,id=019b88a1-ee0b-7e93-9e25-c4947050a3c2; trace=019b88a1-ee0d-7ea0-a152-9afd811353af,id=019b88a1-ee0d-7ea0-a152-9afd811353af; trace=019b88a1-ee0e-7bf1-a873-ddfe68dfacc7,id=019b88a1-ee0e-7bf1-a873-ddfe68dfacc7; trace=019b88a1-ee15-7cf0-a056-6db96e4106f3,id=019b88a1-ee15-7cf0-a056-6db96e4106f3; trace=019b88a1-ee17-7142-a5ad-c862b4e09244,id=019b88a1-ee17-7142-a5ad-c862b4e09244; trace=019b88a1-ee1a-71f3-b602-4841b04ca82d,id=019b88a1-ee1a-71f3-b602-4841b04ca82d; trace=019b88a1-ee1d-77a1-b42d-5c2d5f4a1cfe,id=019b88a1-ee1d-77a1-b42d-5c2d5f4a1cfe; trace=019b88a1-ee1f-7443-857c-270474d243c9,id=019b88a1-ee1f-7443-857c-270474d243c9; trace=019b88a1-ee25-7a63-8565-45fe0cd2866d,id=019b88a1-ee25-7a63-8565-45fe0cd2866d; trace=019b88a1-ee2b-7450-9a49-1aa63dc67bc7,id=019b88a1-ee2b-7450-9a49-1aa63dc67bc7; trace=019b88a1-ee30-7f20-8cf2-5c42fa0259c1,id=019b88a1-ee30-7f20-8cf2-5c42fa0259c1; trace=019b88a1-f023-77b3-ba5a-119a0327679b,id=019b88a1-f023-77b3-ba5a-119a0327679b; trace=019b88a1-f025-7301-b775-14e3ad0e7895,id=019b88a1-f025-7301-b775-14e3ad0e7895; trace=019b88a1-f030-7b53-aa22-587e6e155268,id=019b88a1-f030-7b53-aa22-587e6e155268
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 49599
API Key: foooo
post: trace=019b88a1-f032-7660-9776-9574380184aa,id=019b88a1-f032-7660-9776-9574380184aa; trace=019b88a1-f039-72b3-a643-0bf4b877d9c0,id=019b88a1-f039-72b3-a643-0bf4b877d9c0; trace=019b88a1-f03b-7c23-be2c-a3bef7f2b721,id=019b88a1-f03b-7c23-be2c-a3bef7f2b721; trace=019b88a1-f03c-7ae1-b3f0-cfcb0cee85a2,id=019b88a1-f03c-7ae1-b3f0-cfcb0cee85a2; trace=019b88a1-f03d-7610-8e58-4f51a9f67935,id=019b88a1-f03d-7610-8e58-4f51a9f67935; trace=019b88a1-f03e-75c3-873c-c3215c015bb5,id=019b88a1-f03e-75c3-873c-c3215c015bb5; trace=019b88a1-f040-72d2-b6af-94aa7c5ac757,id=019b88a1-f040-72d2-b6af-94aa7c5ac757; trace=019b88a1-f041-7b23-9f4b-a37fc35b73bf,id=019b88a1-f041-7b23-9f4b-a37fc35b73bf; trace=019b88a1-f042-7bd2-a10e-fe878e185853,id=019b88a1-f042-7bd2-a10e-fe878e185853; trace=019b88a1-f043-7790-8462-f7cac5e4579a,id=019b88a1-f043-7790-8462-f7cac5e4579a; trace=019b88a1-f045-72d0-951c-87c2783c6b01,id=019b88a1-f045-72d0-951c-87c2783c6b01; trace=019b88a1-f045-72d0-951c-87dcd3aca25f,id=019b88a1-f045-72d0-951c-87dcd3aca25f; trace=019b88a1-f046-73b3-b850-9ec3d29ccf6b,id=019b88a1-f046-73b3-b850-9ec3d29ccf6b; trace=019b88a1-f04f-7660-8940-e00799df4c6a,id=019b88a1-f04f-7660-8940-e00799df4c6a; trace=019b88a1-f050-7740-875a-29f9cfb8afba,id=019b88a1-f050-7740-875a-29f9cfb8afba; trace=019b88a1-f051-70f2-b199-c965756f57ba,id=019b88a1-f051-70f2-b199-c965756f57ba; trace=019b88a1-f053-7823-9627-c0d4d19d2a51,id=019b88a1-f053-7823-9627-c0d4d19d2a51; trace=019b88a1-f054-75c2-8d3c-5855becf5713,id=019b88a1-f054-75c2-8d3c-5855becf5713; trace=019b88a1-f058-7901-abc0-eded2e82b864,id=019b88a1-f058-7901-abc0-eded2e82b864; trace=019b88a1-f066-7482-bab8-abb023965486,id=019b88a1-f066-7482-bab8-abb023965486; trace=019b88a1-f067-74c1-99be-146a1c6ea09e,id=019b88a1-f067-74c1-99be-146a1c6ea09e; trace=019b88a1-f068-76d2-b059-c363053f470e,id=019b88a1-f068-76d2-b059-c363053f470e; trace=019b88a1-f068-76d2-b059-c37751f98509,id=019b88a1-f068-76d2-b059-c37751f98509; trace=019b88a1-f06a-7b72-9b9f-73283d642039,id=019b88a1-f06a-7b72-9b9f-73283d642039; trace=019b88a1-f06a-7b72-9b9f-733b726813dd,id=019b88a1-f06a-7b72-9b9f-733b726813dd; trace=019b88a1-f06b-7d43-b3a5-92b6a8e6f266,id=019b88a1-f06b-7d43-b3a5-92b6a8e6f266; trace=019b88a1-f06c-72d2-a4e1-664eba122022,id=019b88a1-f06c-72d2-a4e1-664eba122022; trace=019b88a1-f06d-7ae0-88fc-da5ba7334fb5,id=019b88a1-f06d-7ae0-88fc-da5ba7334fb5; trace=019b88a1-f06d-7ae0-88fc-da6ebca65667,id=019b88a1-f06d-7ae0-88fc-da6ebca65667; trace=019b88a1-f06e-72b2-92f0-72670c6c164b,id=019b88a1-f06e-72b2-92f0-72670c6c164b; trace=019b88a1-f06e-72b2-92f0-7279c0eeda9c,id=019b88a1-f06e-72b2-92f0-7279c0eeda9c; trace=019b88a1-f070-7731-b8a1-9af4cb95c044,id=019b88a1-f070-7731-b8a1-9af4cb95c044; trace=019b88a1-f070-7731-b8a1-9b043e6692dd,id=019b88a1-f070-7731-b8a1-9b043e6692dd; trace=019b88a1-f071-74a0-a5ed-020ec7ef48c4,id=019b88a1-f071-74a0-a5ed-020ec7ef48c4; trace=019b88a1-f071-74a0-a5ed-02138b66c3f1,id=019b88a1-f071-74a0-a5ed-02138b66c3f1; trace=019b88a1-f072-7020-9731-fb296736b7e5,id=019b88a1-f072-7020-9731-fb296736b7e5; trace=019b88a1-f073-71c2-9e8e-396a0802134b,id=019b88a1-f073-71c2-9e8e-396a0802134b; trace=019b88a1-f074-71d2-8d39-ba1c2caaf83f,id=019b88a1-f074-71d2-8d39-ba1c2caaf83f; trace=019b88a1-f074-71d2-8d39-ba2818526eda,id=019b88a1-f074-71d2-8d39-ba2818526eda; trace=019b88a1-f0ee-79b0-a144-dfff56f8736a,id=019b88a1-f0ee-79b0-a144-dfff56f8736a; trace=019b88a1-f0f0-7040-8f9c-bc637760572c,id=019b88a1-f0f0-7040-8f9c-bc637760572c; trace=019b88a1-f0f3-7081-88e8-8604f0e59a2f,id=019b88a1-f0f3-7081-88e8-8604f0e59a2f; trace=019b88a1-f0f5-7200-81d9-e120e1db21be,id=019b88a1-f0f5-7200-81d9-e120e1db21be; trace=019b88a1-f140-7451-9002-5876f2c141fa,id=019b88a1-f140-7451-9002-5876f2c141fa; trace=019b88a1-f142-7541-9407-541ecb1900fe,id=019b88a1-f142-7541-9407-541ecb1900fe; trace=019b88a1-f144-71d2-b631-45af490b45b1,id=019b88a1-f144-71d2-b631-45af490b45b1; trace=019b88a1-f145-7dd2-add3-c3ab6bbfe7c4,id=019b88a1-f145-7dd2-add3-c3ab6bbfe7c4; trace=019b88a1-f147-7bf1-9504-9e35c3a634ea,id=019b88a1-f147-7bf1-9504-9e35c3a634ea</pre>

python314Packages.starlette-admin
<pre>    utc = dt_datetime.utcnow().replace(tzinfo=dateutil_tz.tzutc())

tests/sqla/test_sqlmodel.py::test_create
tests/sqla/test_sqlmodel.py::test_create_validation_error
tests/sqla/test_sqlmodel.py::test_edit
tests/sqla/test_sqlmodel.py::test_edit_validation_error
tests/sqla/test_sqlmodel.py::test_create_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_edit_with_has_one_relationships
tests/sqla/test_sqlmodel.py::test_create_with_has_many_relationships
  /build/source/starlette_admin/contrib/sqlmodel/view.py:31: PydanticDeprecatedSince20: The `validate` method is deprecated; use `model_validate` instead. Deprecated in Pydantic V2.0 to be removed in V3.0. See Pydantic V2 Migration Guide at https://errors.pydantic.dev/2.12/migration/
    self.model.validate(

tests/sqla/test_sync_engine.py: 71 warnings
  /nix/store/g04mvs9bnvq4dnc0v62ifkvgdajnrach-python3.14-sqlalchemy-file-0.6.0/lib/python3.14/site-packages/sqlalchemy_file/file.py:124: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    self[&quot;uploaded_at&quot;] = datetime.utcnow().isoformat()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_converters.py::test_not_supported_annotation - AssertionError: Regex pattern did not match.
============ 1 failed, 186 passed, 3 skipped, 122 warnings in 6.81s ============</pre>
