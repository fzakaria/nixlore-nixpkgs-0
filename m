From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth-httplib2: 0.2.0 -> 0.3.0
Date: Thu, 08 Jan 2026 18:06:09 +0000
Message-ID: <478133.c3725045883@nixpkgs.nixlore.dev>
In-Reply-To: <478133@nixpkgs.nixlore.dev>
References: <478133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478133#issuecomment-3725045883
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478133`
Commit: `a625f7052caac4eab41de76005b1f55af4bccecf`

---
### `aarch64-darwin`

  :x: 15 packages failed to build:

- certbot-full
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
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

  :white_check_mark: 94 packages built:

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
- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- calibre-web
- calibre-web.dist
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
- lbdb
- lieer
- lieer.dist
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
- python314Packages.shiny
- python314Packages.shiny.dist
- shell-gpt
- shell-gpt.dist

---

Error logs: `aarch64-darwin`

python313Packages.bugwarrior
<pre>tests/test_db.py: 1 warning
  /nix/store/l802r6ah5837hs17bgk7kanfbkgq5ji7-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:685: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &lt; LooseVersion(&#x27;2.4&#x27;):

tests/test_command.py: 42 warnings
tests/test_db.py: 1 warning
  /nix/store/l802r6ah5837hs17bgk7kanfbkgq5ji7-python3.13-taskw-2.0.0/lib/python3.13/site-packages/taskw/warrior.py:700: DeprecationWarning: distutils Version classes are deprecated. Use packaging.version instead.
    if self.get_version() &gt;= LooseVersion(&#x27;2.4&#x27;):

tests/test_docs.py::ReadmeTest::test_service_list
  /nix/var/nix/builds/nix-build-python3.13-bugwarrior-2.0.0.drv-0/b/source/tests/test_docs.py:36: PendingDeprecationWarning: nodes.Node.traverse() is obsoleted by Node.findall().
    service_list_search = readme_document.traverse(condition=is_services)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_command.py::TestPull::test_partial_failure_database_integrity - AssertionError: &#x27;Adding 2 tasks&#x27; not found in [&#x27;Deprecation Warning: `cli p...
FAILED tests/test_command.py::TestPull::test_partial_failure_survival - AssertionError: &#x27;Aborted [my_broken_service] due to critical error.&#x27; not fo...
FAILED tests/test_docs.py::DocsTest::test_docs_build_without_warning - subprocess.CalledProcessError: Command &#x27;[&#x27;sphinx-build&#x27;, &#x27;-n&#x27;, &#x27;-W&#x27;, &#x27;-v&#x27;, ...
FAILED tests/test_docs.py::DocsTest::test_manpage_build_without_warning - subprocess.CalledProcessError: Command &#x27;[&#x27;sphinx-build&#x27;, &#x27;-b&#x27;, &#x27;man&#x27;, &#x27;-n&#x27;,...
= 4 failed, 213 passed, 18 deselected, 385 warnings, 6 subtests passed in 65.91s (0:01:05) =</pre>

python313Packages.frictionless
<pre>frictionless/package/__spec__/test_security.py::test_package_external_profile_invalid_local_from_descriptor_unsafe_trusted
  /nix/var/nix/builds/nix-build-python3.13-frictionless-5.18.1.drv-0/b/source/frictionless/metadata/metadata.py:375: DeprecationWarning: Automatically retrieving remote references can be a security vulnerability and is discouraged by the JSON Schema specifications. Relying on this behavior is deprecated and will shortly become an error. If you are sure you want to remotely retrieve your reference and that it is safe to do so, you can find instructions for doing so via referencing.Registry in the referencing documentation (https://referencing.readthedocs.org).
    for error in validator.iter_errors(descriptor):  # type: ignore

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
=== 13 failed, 1657 passed, 286 skipped, 28 deselected, 5 warnings in 12.43s ===</pre>

python314Packages.pgmpy
<pre>    ~~~~~~~~~~~~~~^^
  File &quot;/nix/store/w8nvf6gf9lj25rw1p6jxvm7zmkvppj6m-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/w8nvf6gf9lj25rw1p6jxvm7zmkvppj6m-python3.14-setuptools-80.9.0/lib/python3.14/site-packages/setuptools/build_meta.py&quot;, line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 119, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 27, in parse_version
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/ast.py&quot;, line 506, in visit
    return visitor(node)
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/ast.py&quot;, line 514, in generic_visit
    self.visit(item)
    ~~~~~~~~~~^^^^^^
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/ast.py&quot;, line 506, in visit
    return visitor(node)
  File &quot;&lt;string&gt;&quot;, line 24, in visit_Assign
AttributeError: &#x27;Constant&#x27; object has no attribute &#x27;s&#x27;

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
