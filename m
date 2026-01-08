From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth-httplib2: 0.2.0 -> 0.3.0
Date: Thu, 08 Jan 2026 17:59:37 +0000
Message-ID: <478133.c3725023530@nixpkgs.nixlore.dev>
In-Reply-To: <478133@nixpkgs.nixlore.dev>
References: <478133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478133#issuecomment-3725023530
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478133`
Commit: `a625f7052caac4eab41de76005b1f55af4bccecf`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- certbot-full
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.flyingsquid
- python314Packages.flyingsquid.dist
- python314Packages.pgmpy
- python314Packages.pgmpy.dist

  :white_check_mark: 114 packages built:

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
- authentik
- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- blink-qt
- blink-qt.dist
- calibre-web
- calibre-web.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- frigate
- gam
- gam.dist
- gcalcli
- gcalcli.dist
- gcp-scanner
- gcp-scanner.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- goobook
- goobook.dist
- gpt-cli
- gpt-cli.dist
- gyb
- home-assistant-component-tests.google_mail
- home-assistant-component-tests.google_tasks
- lbdb
- lieer
- lieer.dist
- open-interpreter (python313Packages.open-interpreter)
- open-interpreter.dist (python313Packages.open-interpreter.dist)
- open-webui
- open-webui.dist
- parsedmarc
- parsedmarc.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.certbot-dns-google
- python313Packages.certbot-dns-google.dist
- python313Packages.drivelib
- python313Packages.drivelib.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.gcsa
- python313Packages.gcsa.dist
- python313Packages.google-api-python-client
- python313Packages.google-api-python-client.dist
- python313Packages.google-auth-httplib2
- python313Packages.google-auth-httplib2.dist
- python313Packages.google-generativeai
- python313Packages.google-generativeai.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.instructor
- python313Packages.instructor.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python314Packages.beancount_2
- python314Packages.beancount_2.dist
- python314Packages.certbot-dns-google
- python314Packages.certbot-dns-google.dist
- python314Packages.drivelib
- python314Packages.drivelib.dist
- python314Packages.gcsa
- python314Packages.gcsa.dist
- python314Packages.google-api-python-client
- python314Packages.google-api-python-client.dist
- python314Packages.google-auth-httplib2
- python314Packages.google-auth-httplib2.dist
- python314Packages.google-generativeai
- python314Packages.google-generativeai.dist
- python314Packages.great-tables
- python314Packages.great-tables.dist
- python314Packages.instructor
- python314Packages.instructor.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.open-interpreter
- python314Packages.open-interpreter.dist
- python314Packages.shiny
- python314Packages.shiny.dist
- shell-gpt
- shell-gpt.dist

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
=== 16 failed, 1660 passed, 280 skipped, 28 deselected, 5 warnings in 21.36s ===</pre>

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
