From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdfminer-six: 20251227 -> 20251230
Date: Tue, 06 Jan 2026 22:56:32 +0000
Message-ID: <477310.c3716655975@nixpkgs.nixlore.dev>
In-Reply-To: <477310@nixpkgs.nixlore.dev>
References: <477310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477310#issuecomment-3716655975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477310`
Commit: `cada6f6add4d39c4f301694448f076abfe72484e`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist

  :x: 14 packages failed to build:

- open-webui
- open-webui.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.scancode-toolkit
- python313Packages.scancode-toolkit.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python314Packages.extractcode
- python314Packages.extractcode.dist
- python314Packages.typecode
- python314Packages.typecode.dist

  :white_check_mark: 73 packages built:

- alpaca
- ao3downloader
- ao3downloader.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- diffoscope
- diffoscope.dist
- diffoscope.man
- invoice2data
- invoice2data.dist
- iocsearcher (python313Packages.iocsearcher)
- iocsearcher.dist (python313Packages.iocsearcher.dist)
- linkchecker
- linkchecker.dist
- ocrmypdf (python313Packages.ocrmypdf)
- ocrmypdf.dist (python313Packages.ocrmypdf.dist)
- paperless-ngx
- paperless-ngx.dist
- pdfannots
- pdfannots.dist
- pdfminer (python313Packages.pdfminer-six)
- pdfminer.dist (python313Packages.pdfminer-six.dist)
- pdftitle
- pdftitle.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.extractcode
- python313Packages.extractcode.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pdfquery
- python313Packages.pdfquery.dist
- python313Packages.py-pdf-parser
- python313Packages.py-pdf-parser.dist
- python313Packages.typecode
- python313Packages.typecode.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.camelot
- python314Packages.camelot.dist
- python314Packages.fpdf2
- python314Packages.fpdf2.dist
- python314Packages.iocsearcher
- python314Packages.iocsearcher.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf.dist
- python314Packages.pdfminer-six
- python314Packages.pdfminer-six.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.pdfquery
- python314Packages.pdfquery.dist
- python314Packages.py-pdf-parser
- python314Packages.py-pdf-parser.dist
- rlama
- scap-security-guide
- setzer
- styx
- styx.lib
- styx.themes
- tocpdf
- tocpdf.dist
- unstructured-api
- visidata
- visidata.dist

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
=== 16 failed, 1660 passed, 280 skipped, 28 deselected, 5 warnings in 23.60s ===</pre>

python313Packages.scancode-toolkit
<pre>    re_hunk_start = re.compile(b&quot;^@@ -(\d+)(,(\d+))? \+(\d+)(,(\d+))? @@&quot;)

../../nix/store/frxmvb6m1ajfy2svm90s34313nwcs28h-python3.13-patch-1.16/lib/python3.13/site-packages/patch.py:519
  /nix/store/frxmvb6m1ajfy2svm90s34313nwcs28h-python3.13-patch-1.16/lib/python3.13/site-packages/patch.py:519: SyntaxWarning: invalid escape sequence &#x27;\+&#x27;
    re_filename = b&quot;^\+\+\+ ([^\t]+)&quot;

../../nix/store/frxmvb6m1ajfy2svm90s34313nwcs28h-python3.13-patch-1.16/lib/python3.13/site-packages/patch.py:545
  /nix/store/frxmvb6m1ajfy2svm90s34313nwcs28h-python3.13-patch-1.16/lib/python3.13/site-packages/patch.py:545: SyntaxWarning: invalid escape sequence &#x27;\d&#x27;
    match = re.match(b&quot;^@@ -(\d+)(,(\d+))? \+(\d+)(,(\d+))? @@(.*)&quot;, line)

src/licensedcode/license_db.py:38
  /build/scancode-toolkit-32.4.1/src/licensedcode/license_db.py:38: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    return datetime.utcnow().strftime(&#x27;%Y-%m-%d&#x27;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR src/scancode/cli.py - TypeError: Secondary flag is not valid for non-boolean flag.
ERROR src/scancode/cli.py - plugincode.PlugincodeError: Cannot load plugins for stage: scan
!!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 warnings, 2 errors in 10.59s ========================</pre>
