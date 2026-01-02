From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.duckdb-engine: disabled tests
Date: Fri, 02 Jan 2026 20:49:42 +0000
Message-ID: <476363.c3706204928@nixpkgs.nixlore.dev>
In-Reply-To: <476363@nixpkgs.nixlore.dev>
References: <476363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476363#issuecomment-3706204928
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476363`
Commit: `b7d41f348f69534c55ef1c062123646af1198cf1`

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- open-webui
- open-webui.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.frictionless
- python313Packages.frictionless.dist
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
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.jupysql
- python314Packages.jupysql.dist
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

  :white_check_mark: 6 packages built:

- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python314Packages.duckdb-engine
- python314Packages.duckdb-engine.dist

---

Error logs: `x86_64-linux`

python313Packages.frictionless
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_types - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_views_support - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_resource_url_argument - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_package_url_argument - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_adapter.py::test_sql_adapter_integer_enum_issue_776 - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_order_by - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_order_by_desc - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_where - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_header_false - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_write - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_write_where - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/formats/sql/__spec__/duckdb/test_parser.py::test_sql_parser_describe_to_yaml_failing_issue_821 - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite[duckdb_url] - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_with_metadata[duckdb_url] - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
FAILED frictionless/indexer/__spec__/test_resource.py::test_resource_index_sqlite_on_progress[duckdb_url] - sqlalchemy.exc.ProgrammingError: (_duckdb.CatalogException) Catalog Error: ...
=== 16 failed, 1660 passed, 280 skipped, 28 deselected, 5 warnings in 16.52s ===</pre>

python313Packages.langchain-community
<pre>WHERE pg_catalog.pg_collation.oid = pg_catalog.pg_attribute.attcollation) ELSE NULL END AS collation
FROM pg_catalog.pg_class LEFT OUTER JOIN pg_catalog.pg_attribute ON pg_catalog.pg_class.oid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_attribute.attnum &gt; $2 AND NOT pg_catalog.pg_attribute.attisdropped LEFT OUTER JOIN pg_catalog.pg_description ON pg_catalog.pg_description.objoid = pg_catalog.pg_attribute.attrelid AND pg_catalog.pg_description.objsubid = pg_catalog.pg_attribute.attnum JOIN pg_catalog.pg_namespace ON pg_catalog.pg_namespace.oid = pg_catalog.pg_class.relnamespace
WHERE pg_catalog.pg_class.relkind = ANY (ARRAY[$3, $4, $5]) AND pg_catalog.pg_table_is_visible(pg_catalog.pg_class.oid) AND pg_catalog.pg_namespace.nspname != $6 AND pg_namespace.nspname = $7 AND pg_catalog.pg_class.relname IN ($8) ORDER BY pg_catalog.pg_class.relname, pg_catalog.pg_attribute.attnum]
[parameters: (0, 0, &#x27;r&#x27;, &#x27;p&#x27;, &#x27;f&#x27;, &#x27;pg_catalog&#x27;, &#x27;schema_a&#x27;, &#x27;user&#x27;)]
(Background on this error at: https://sqlalche.me/e/20/f405)
FAILED tests/unit_tests/test_sql_database_schema.py::test_sql_database_run - Failed: DID NOT WARN. No warnings of type (&lt;class &#x27;Warning&#x27;&gt;,) were emitted.
 Emitted warnings: [].
== 2 failed, 1072 passed, 688 skipped, 5 deselected, 1021 warnings in 12.09s ===
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 186327
API Key: foooo
post: trace=019b8073-e5b7-76a0-99e3-c1b7b70efc98,id=019b8073-e5b7-76a0-99e3-c1b7b70efc98; trace=019b8073-e5b7-76a0-99e3-c1b7b70efc98,id=019b8073-e5bc-7a51-b686-a4bafe01ed5f; trace=019b8073-e5b7-76a0-99e3-c1b7b70efc98,id=019b8073-e5bd-7992-a19e-5f8cf7701d2b; trace=019b8073-e5b7-76a0-99e3-c1b7b70efc98,id=019b8073-e5bd-7992-a19e-5f916bc9b69c; trace=019b8073-e5b7-76a0-99e3-c1b7b70efc98,id=019b8073-e5bd-7992-a19e-5fa1b0c43bc6; trace=019b8073-e5be-70e2-9c1d-025bff2cd080,id=019b8073-e5be-70e2-9c1d-025bff2cd080; trace=019b8073-e5be-70e2-9c1d-025bff2cd080,id=019b8073-e5be-70e2-9c1d-026c208de1e3; trace=019b8073-e5be-70e2-9c1d-025bff2cd080,id=019b8073-e5be-70e2-9c1d-027138c2b42a; trace=019b8073-e5be-70e2-9c1d-025bff2cd080,id=019b8073-e5bf-7432-9454-a7cb71e721be; trace=019b8073-e5be-70e2-9c1d-025bff2cd080,id=019b8073-e5bf-7432-9454-a7dcbaea63ac; trace=019b8073-e5bf-7432-9454-a7e0da69c753,id=019b8073-e5bf-7432-9454-a7e0da69c753; trace=019b8073-e5bf-7432-9454-a7e0da69c753,id=019b8073-e5c0-7963-bea2-547726c0354b; trace=019b8073-e5bf-7432-9454-a7e0da69c753,id=019b8073-e5c0-7963-bea2-548a29af85e4; trace=019b8073-e5c8-73d0-a760-b971df165895,id=019b8073-e5c8-73d0-a760-b971df165895; trace=019b8073-e5c8-73d0-a760-b971df165895,id=019b8073-e5c9-7ac3-aed6-2fe01ca03fcc; trace=019b8073-e5c8-73d0-a760-b971df165895,id=019b8073-e5c9-7ac3-aed6-2ff93056b0f6; trace=019b8073-e5ca-79d0-9db5-58804775c833,id=019b8073-e5ca-79d0-9db5-58804775c833; trace=019b8073-e5ca-79d0-9db5-58804775c833,id=019b8073-e5ca-79d0-9db5-589d752f3d1d; trace=019b8073-e5cb-73c0-8da0-fe0955a319ba,id=019b8073-e5cb-73c0-8da0-fe0955a319ba; trace=019b8073-e5cb-73c0-8da0-fe0955a319ba,id=019b8073-e5cb-73c0-8da0-fe1cb1208987; trace=019b8073-e5cb-73c0-8da0-fe0955a319ba,id=019b8073-e5cb-73c0-8da0-fe2d0fb85d5e; trace=019b8073-e5cb-73c0-8da0-fe3d94bedb02,id=019b8073-e5cb-73c0-8da0-fe3d94bedb02; trace=019b8073-e5cb-73c0-8da0-fe3d94bedb02,id=019b8073-e5cc-7b30-879d-e5d6b98675f8; trace=019b8073-e5e5-7312-9c23-b1da655922e2,id=019b8073-e5e5-7312-9c23-b1da655922e2; trace=019b8073-e5e7-7f00-9f4c-21254c9bbdae,id=019b8073-e5e7-7f00-9f4c-21254c9bbdae; trace=019b8073-e5e7-7f00-9f4c-21254c9bbdae,id=019b8073-e5e8-7af0-8124-07059179130d; trace=019b8073-e5e8-7af0-8124-071fb4d227e0,id=019b8073-e5e8-7af0-8124-071fb4d227e0; trace=019b8073-e5e8-7af0-8124-071fb4d227e0,id=019b8073-e5e8-7af0-8124-07213916d22c; trace=019b8073-e5eb-78e0-9caf-dc1d3d0326b2,id=019b8073-e5eb-78e0-9caf-dc1d3d0326b2; trace=019b8073-e5eb-78e0-9caf-dc1d3d0326b2,id=019b8073-e5eb-78e0-9caf-dc23b7dcfbd9; trace=019b8073-e5ed-7823-80e0-0a6a0d0995e6,id=019b8073-e5ed-7823-80e0-0a6a0d0995e6; trace=019b8073-e5ed-7823-80e0-0a6a0d0995e6,id=019b8073-e5ed-7823-80e0-0a79f8a67807; trace=019b8073-e5ef-77d3-b0bb-685a0a5b0981,id=019b8073-e5ef-77d3-b0bb-685a0a5b0981; trace=019b8073-e5ef-77d3-b0bb-685a0a5b0981,id=019b8073-e5f0-79a3-acfc-e5397492d226; trace=019b8073-e5ef-77d3-b0bb-685a0a5b0981,id=019b8073-e5f0-79a3-acfc-e549d0efde0c; trace=019b8073-e5ef-77d3-b0bb-685a0a5b0981,id=019b8073-e5f0-79a3-acfc-e553174c04a7; trace=019b8073-e5ef-77d3-b0bb-685a0a5b0981,id=019b8073-e5f1-7760-9d11-12b8ad3ee9e0; trace=019b8073-e5f2-7e32-ba07-0e8d0111d702,id=019b8073-e5f2-7e32-ba07-0e8d0111d702; trace=019b8073-e5f2-7e32-ba07-0e8d0111d702,id=019b8073-e5f3-7913-8609-02cce42ee529; trace=019b8073-e5f2-7e32-ba07-0e8d0111d702,id=019b8073-e5f3-7913-8609-02d528410159; trace=019b8073-e5f2-7e32-ba07-0e8d0111d702,id=019b8073-e5f3-7913-8609-02e5058f7817; trace=019b8073-e5f2-7e32-ba07-0e8d0111d702,id=019b8073-e5f4-7023-84bd-a8e49615907f; trace=019b8073-e5f7-7500-ae75-056997afb9f2,id=019b8073-e5f7-7500-ae75-056997afb9f2; trace=019b8073-e5f7-7500-ae75-056997afb9f2,id=019b8073-e5f9-76d2-ad27-7f9069289eaa; trace=019b8073-e5f7-7500-ae75-056997afb9f2,id=019b8073-e5f9-76d2-ad27-7fad2b637d26; trace=019b8073-e5f7-7500-ae75-056997afb9f2,id=019b8073-e5f9-76d2-ad27-7fb3c5071aa6; trace=019b8073-e5f7-7500-ae75-056997afb9f2,id=019b8073-e5fa-7e13-a1dc-5b8060364059; trace=019b8073-e6b4-7a63-af40-6b903f66e282,id=019b8073-e6b4-7a63-af40-6b903f66e282; trace=019b8073-e6b7-7422-9f7c-90385adcbadc,id=019b8073-e6b7-7422-9f7c-90385adcbadc; trace=019b8073-ec01-7123-bddd-dbff572833c6,id=019b8073-ec01-7123-bddd-dbff572833c6
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 87260
API Key: foooo
post: trace=019b8073-ec9f-7472-aaf9-f0591f142aab,id=019b8073-ec9f-7472-aaf9-f0591f142aab; trace=019b8073-ecbd-7dd3-8eee-0a65c521cea3,id=019b8073-ecbd-7dd3-8eee-0a65c521cea3; trace=019b8073-ecd7-71f0-a274-5cfbd9cdb265,id=019b8073-ecd7-71f0-a274-5cfbd9cdb265; trace=019b8073-ecf2-7fa0-bbae-f08c06e4e966,id=019b8073-ecf2-7fa0-bbae-f08c06e4e966; trace=019b8073-f378-77a2-aa9c-2a269996ec0c,id=019b8073-f378-77a2-aa9c-2a269996ec0c; trace=019b8073-f37b-7f72-a16f-9637bd119d13,id=019b8073-f37b-7f72-a16f-9637bd119d13; trace=019b8073-f37e-70d3-ad66-9721ddd537af,id=019b8073-f37e-70d3-ad66-9721ddd537af; trace=019b8073-f39b-7ef0-a4ec-4e18670b39c1,id=019b8073-f39b-7ef0-a4ec-4e18670b39c1; trace=019b8073-f39f-7250-8700-a4af3bd3981c,id=019b8073-f39f-7250-8700-a4af3bd3981c; trace=019b8073-f3d2-7f70-94db-8140678e51a2,id=019b8073-f3d2-7f70-94db-8140678e51a2; trace=019b8073-f3d4-7f41-ac35-964df230e12a,id=019b8073-f3d4-7f41-ac35-964df230e12a; trace=019b8073-f3d6-7cf0-b5a9-6a46b218abe0,id=019b8073-f3d6-7cf0-b5a9-6a46b218abe0; trace=019b8073-f3de-7f93-b6e0-a175458e18cf,id=019b8073-f3de-7f93-b6e0-a175458e18cf; trace=019b8073-f3ec-7e12-90bf-277acedd5e8b,id=019b8073-f3ec-7e12-90bf-277acedd5e8b; trace=019b8073-f3f0-7602-a370-68227f512655,id=019b8073-f3f0-7602-a370-68227f512655; trace=019b8073-f3f3-7df1-aafa-e183417efff8,id=019b8073-f3f3-7df1-aafa-e183417efff8; trace=019b8073-f3f5-7d93-95a4-c793baede433,id=019b8073-f3f5-7d93-95a4-c793baede433; trace=019b8073-f3f7-7d52-beba-55a5e0c34d91,id=019b8073-f3f7-7d52-beba-55a5e0c34d91; trace=019b8073-f3f9-7413-9136-4ea06fa9062d,id=019b8073-f3f9-7413-9136-4ea06fa9062d; trace=019b8073-f4ec-7590-9637-8508c078c702,id=019b8073-f4ec-7590-9637-8508c078c702; trace=019b8073-f4ec-7590-9637-851df8602f44,id=019b8073-f4ec-7590-9637-851df8602f44; trace=019b8073-f4ec-7590-9637-852ca1bca16f,id=019b8073-f4ec-7590-9637-852ca1bca16f; trace=019b8073-f4ef-7e12-b658-b242802cd5a0,id=019b8073-f4ef-7e12-b658-b242802cd5a0; trace=019b8073-f4f0-7122-93b7-c481248b8c47,id=019b8073-f4f0-7122-93b7-c481248b8c47; trace=019b8073-f4f1-7fb0-a532-326a209433f1,id=019b8073-f4f1-7fb0-a532-326a209433f1; trace=019b8073-f506-7d50-a445-ea3da19da943,id=019b8073-f506-7d50-a445-ea3da19da943; trace=019b8073-f510-73d0-a1e4-0cef417ed3b2,id=019b8073-f510-73d0-a1e4-0cef417ed3b2; trace=019b8073-f514-7b22-8511-70e6e85191c5,id=019b8073-f514-7b22-8511-70e6e85191c5; trace=019b8073-f51a-75b3-8a1f-8aa2010e4d3a,id=019b8073-f51a-75b3-8a1f-8aa2010e4d3a; trace=019b8073-f544-79e2-bb90-af3e631cc2db,id=019b8073-f544-79e2-bb90-af3e631cc2db; trace=019b8073-f54b-7a33-9d0a-4810bb3fe431,id=019b8073-f54b-7a33-9d0a-4810bb3fe431; trace=019b8073-f552-7af2-9e4a-c617b801ae61,id=019b8073-f552-7af2-9e4a-c617b801ae61; trace=019b8073-f55b-7593-9d33-b38744e3f176,id=019b8073-f55b-7593-9d33-b38744e3f176; trace=019b8073-f560-7740-ae68-258093ae4b96,id=019b8073-f560-7740-ae68-258093ae4b96; trace=019b8073-f561-7c50-aa45-6ddc6b82cd60,id=019b8073-f561-7c50-aa45-6ddc6b82cd60; trace=019b8073-f566-7e01-809c-8898eff5d4bd,id=019b8073-f566-7e01-809c-8898eff5d4bd; trace=019b8073-f568-77d1-9db0-d0d8c2674669,id=019b8073-f568-77d1-9db0-d0d8c2674669; trace=019b8073-f56c-7992-8638-bf7184458123,id=019b8073-f56c-7992-8638-bf7184458123; trace=019b8073-f56d-7cc1-893f-e8840479a123,id=019b8073-f56d-7cc1-893f-e8840479a123; trace=019b8073-f575-7a31-ac63-d6ff1f3ba7ea,id=019b8073-f575-7a31-ac63-d6ff1f3ba7ea; trace=019b8073-f578-7232-9650-0813bb55b702,id=019b8073-f578-7232-9650-0813bb55b702; trace=019b8073-f580-79e1-88f0-1b35880b0cd1,id=019b8073-f580-79e1-88f0-1b35880b0cd1; trace=019b8073-f587-7c33-bb35-343e3037cc21,id=019b8073-f587-7c33-bb35-343e3037cc21; trace=019b8073-f58a-7711-877c-bb35e87887f1,id=019b8073-f58a-7711-877c-bb35e87887f1; trace=019b8073-f593-7e71-9c4e-a2ce1febf27d,id=019b8073-f593-7e71-9c4e-a2ce1febf27d; trace=019b8073-f59d-7322-936e-c24d97fe2645,id=019b8073-f59d-7322-936e-c24d97fe2645; trace=019b8073-f5a6-73c2-9c0f-26444afd5a7e,id=019b8073-f5a6-73c2-9c0f-26444afd5a7e; trace=019b8073-f8d2-74c2-ba9d-c4fe9dd2b822,id=019b8073-f8d2-74c2-ba9d-c4fe9dd2b822; trace=019b8073-f8d4-71b3-bf2b-e7ac8c962b08,id=019b8073-f8d4-71b3-bf2b-e7ac8c962b08; trace=019b8073-f8d6-7731-bb87-68f8de8bba73,id=019b8073-f8d6-7731-bb87-68f8de8bba73
Failed to batch ingest runs: langsmith.utils.LangSmithConnectionError: Connection error caused failure to POST https://api.smith.langchain.com/runs/batch in LangSmith API. Please confirm your internet connection. ConnectionError(MaxRetryError(&#x27;HTTPSConnectionPool(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Max retries exceeded with url: /runs/batch (Caused by NameResolutionError(&quot;HTTPSConnection(host=\&#x27;api.smith.langchain.com\&#x27;, port=443): Failed to resolve \&#x27;api.smith.langchain.com\&#x27; ([Errno -3] Temporary failure in name resolution)&quot;))&#x27;))
Content-Length: 49647
API Key: foooo
post: trace=019b8073-f8d8-7872-810a-42f431bf7fca,id=019b8073-f8d8-7872-810a-42f431bf7fca; trace=019b8073-f8db-7070-b7af-03b7b860ec1e,id=019b8073-f8db-7070-b7af-03b7b860ec1e; trace=019b8073-f8dd-77a0-b91c-55ec903b1d96,id=019b8073-f8dd-77a0-b91c-55ec903b1d96; trace=019b8073-f8df-7633-a497-43bedb5e49a1,id=019b8073-f8df-7633-a497-43bedb5e49a1; trace=019b8073-f8e1-73a1-aeb5-d04eebbdeb2a,id=019b8073-f8e1-73a1-aeb5-d04eebbdeb2a; trace=019b8073-f8e3-7b43-b5d5-5f43d7a8ddbf,id=019b8073-f8e3-7b43-b5d5-5f43d7a8ddbf; trace=019b8073-f8e5-7063-b8c3-5b0d66f91828,id=019b8073-f8e5-7063-b8c3-5b0d66f91828; trace=019b8073-f8e7-7650-bad7-220e3cb75049,id=019b8073-f8e7-7650-bad7-220e3cb75049; trace=019b8073-f8e9-75d1-9df4-34cff4ed6d82,id=019b8073-f8e9-75d1-9df4-34cff4ed6d82; trace=019b8073-f8eb-7250-bb1d-d9eca7373d64,id=019b8073-f8eb-7250-bb1d-d9eca7373d64; trace=019b8073-f8ed-7351-9343-09a5fb99c781,id=019b8073-f8ed-7351-9343-09a5fb99c781; trace=019b8073-f8ed-7351-9343-09bd28bdc9a2,id=019b8073-f8ed-7351-9343-09bd28bdc9a2; trace=019b8073-f8ef-7d60-9bbd-a3afac461dfd,id=019b8073-f8ef-7d60-9bbd-a3afac461dfd; trace=019b8073-f8fd-7d41-a715-7935b5b5e744,id=019b8073-f8fd-7d41-a715-7935b5b5e744; trace=019b8073-f8ff-71e0-831e-a0965e964bc4,id=019b8073-f8ff-71e0-831e-a0965e964bc4; trace=019b8073-f901-77d3-b31c-892f128b3c5b,id=019b8073-f901-77d3-b31c-892f128b3c5b; trace=019b8073-f905-7c60-b5b1-fb5da6ab2d4b,id=019b8073-f905-7c60-b5b1-fb5da6ab2d4b; trace=019b8073-f90a-7850-ae74-d81d32c3ae9f,id=019b8073-f90a-7850-ae74-d81d32c3ae9f; trace=019b8073-f911-7633-9a7d-39f24b1e65ae,id=019b8073-f911-7633-9a7d-39f24b1e65ae; trace=019b8073-f923-7333-8ef3-b3be29595e5a,id=019b8073-f923-7333-8ef3-b3be29595e5a; trace=019b8073-f924-7171-842f-1a6ff9148e11,id=019b8073-f924-7171-842f-1a6ff9148e11; trace=019b8073-f926-70b1-ba89-a6d72b119d75,id=019b8073-f926-70b1-ba89-a6d72b119d75; trace=019b8073-f926-70b1-ba89-a6e7f2db2d84,id=019b8073-f926-70b1-ba89-a6e7f2db2d84; trace=019b8073-f928-7b32-84f8-622aa5041029,id=019b8073-f928-7b32-84f8-622aa5041029; trace=019b8073-f928-7b32-84f8-623f49f10f39,id=019b8073-f928-7b32-84f8-623f49f10f39; trace=019b8073-f92a-7703-9fca-9145c1705c96,id=019b8073-f92a-7703-9fca-9145c1705c96; trace=019b8073-f92b-7b03-a715-ab4766d67dca,id=019b8073-f92b-7b03-a715-ab4766d67dca; trace=019b8073-f92c-7832-8566-36cc4d7afab7,id=019b8073-f92c-7832-8566-36cc4d7afab7; trace=019b8073-f92d-7970-9138-2a72f4739e31,id=019b8073-f92d-7970-9138-2a72f4739e31; trace=019b8073-f92e-7b01-be07-e27c2445344b,id=019b8073-f92e-7b01-be07-e27c2445344b; trace=019b8073-f92f-7092-b6fa-14444b221cd7,id=019b8073-f92f-7092-b6fa-14444b221cd7; trace=019b8073-f931-7161-9f35-0d7127f61a7a,id=019b8073-f931-7161-9f35-0d7127f61a7a; trace=019b8073-f931-7161-9f35-0d8e1332d9df,id=019b8073-f931-7161-9f35-0d8e1332d9df; trace=019b8073-f933-7591-ac13-a84d14406639,id=019b8073-f933-7591-ac13-a84d14406639; trace=019b8073-f933-7591-ac13-a85b6b0e5f49,id=019b8073-f933-7591-ac13-a85b6b0e5f49; trace=019b8073-f936-75e0-b2e0-3c170851b017,id=019b8073-f936-75e0-b2e0-3c170851b017; trace=019b8073-f937-7eb2-a6d0-f08885a9cd09,id=019b8073-f937-7eb2-a6d0-f08885a9cd09; trace=019b8073-f93b-7a11-9c02-10b090640ddf,id=019b8073-f93b-7a11-9c02-10b090640ddf; trace=019b8073-f93c-74e3-ba3c-d3250c95b1c8,id=019b8073-f93c-74e3-ba3c-d3250c95b1c8; trace=019b8073-f9f1-7181-b0ce-c18d0e7cb0fb,id=019b8073-f9f1-7181-b0ce-c18d0e7cb0fb; trace=019b8073-f9f4-7d72-bf3a-7d876c7a1dcd,id=019b8073-f9f4-7d72-bf3a-7d876c7a1dcd; trace=019b8073-f9f7-7cd0-8789-bba758f8253c,id=019b8073-f9f7-7cd0-8789-bba758f8253c; trace=019b8073-f9f9-7b33-944e-123f21bd2655,id=019b8073-f9f9-7b33-944e-123f21bd2655; trace=019b8073-fa7c-7a82-8ebc-77caf716c796,id=019b8073-fa7c-7a82-8ebc-77caf716c796; trace=019b8073-fa7f-7e43-aae9-f9d54016a792,id=019b8073-fa7f-7e43-aae9-f9d54016a792; trace=019b8073-fa81-77a3-b164-53dd05a76e40,id=019b8073-fa81-77a3-b164-53dd05a76e40; trace=019b8073-fa84-7543-95c7-94a182a84470,id=019b8073-fa84-7543-95c7-94a182a84470; trace=019b8073-fa87-7d93-a016-6403bdc794aa,id=019b8073-fa87-7d93-a016-6403bdc794aa</pre>
