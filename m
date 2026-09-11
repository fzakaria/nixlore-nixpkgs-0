From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdf: 6.18.0 -> 6.18.1
Date: Fri, 11 Sep 2026 22:41:18 +0000
Message-ID: <562334.c5641453203@nixpkgs.nixlore.dev>
In-Reply-To: <562334@nixpkgs.nixlore.dev>
References: <562334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562334#issuecomment-5641453203
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562334`
Commit: `80afa7a226ca811d3c52c01ed0c71c67ac4d8a36`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- froide
- inventree
- pretix

  :white_check_mark: 100 packages built:

- cai
- calibre-web
- cewler
- comic-mandown
- diffoscope
- diffoscopeMinimal
- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- komikku
- litellm
- maigret
- md2pdf
- mdbook-pdf-outline
- newelle
- ocrmypdf
- odoo18
- open-webui
- paperless-ngx
- pdfalyzer
- pdfding
- pdfposter
- python313Packages.camelot
- python313Packages.comicon
- python313Packages.django-filingcabinet
- python313Packages.drafthorse
- python313Packages.fpdf2
- python313Packages.html2pdf4doc
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-s3
- python313Packages.mandown
- python313Packages.md2pdf
- python313Packages.ocrmypdf
- python313Packages.opensfm
- python313Packages.otter-grader
- python313Packages.pypdf
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.xhtml2pdf
- python313Packages.xml2rfc
- python314Packages.camelot
- python314Packages.comicon
- python314Packages.django-filingcabinet
- python314Packages.drafthorse
- python314Packages.fpdf2
- python314Packages.html2pdf4doc
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-s3
- python314Packages.mandown
- python314Packages.md2pdf
- python314Packages.ocrmypdf
- python314Packages.opensfm
- python314Packages.otter-grader
- python314Packages.pypdf
- python314Packages.unstructured
- python314Packages.unstructured-client
- python314Packages.xhtml2pdf
- python314Packages.xml2rfc
- render50
- sasview
- scantpaper
- strictdoc
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.structured-attrs.check-output
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.testers.testEqualContents.nonExistentPath
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- typ2docx
- unstructured-api
- xml2rfc
- xnlinkfinder
- xsser

---

Error logs: `x86_64-linux`

froide
<pre>ERROR froide/searchalert/tests.py::test_subscribe_user - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_account.py::test_login_page - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_proposals.py::test_accept_change_proposal - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_api_request.py::ApiTest::test_list - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_request.py::test_blocked_address - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_admin.py::RedeliverAdminActionTest::test_redeliver - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_api_request.py::OAuthApiTest::test_foiattachment_upload - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_api_request.py::OAuthApiTest::test_filter_private_requests_without_scope - django.db.utils.OperationalError: out of shared memory
=========== 80 passed, 494 warnings, 251 errors in 236.44s (0:03:56) ===========
stopping postgresql
waiting for server to shut down....2026-09-11 22:35:08.461 UTC [4866] LOG:  received fast shutdown request
2026-09-11 22:35:08.466 UTC [4866] LOG:  aborting any active transactions
2026-09-11 22:35:08.469 UTC [4866] LOG:  background worker &quot;logical replication launcher&quot; (PID 4875) exited with exit code 1
.2026-09-11 22:35:10.274 UTC [4870] LOG:  checkpoint complete: wrote 3982 buffers (24.3%), wrote 2 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=126.265 s, sync=1.531 s, total=128.064 s; sync files=20151, longest=0.001 s, average=0.001 s; distance=552505 kB, estimate=552505 kB; lsn=0/5DD911D0, redo lsn=0/43F55B08
2026-09-11 22:35:10.278 UTC [4870] LOG:  shutting down
2026-09-11 22:35:10.279 UTC [4870] LOG:  checkpoint starting: shutdown immediate
.2026-09-11 22:35:10.554 UTC [4870] LOG:  checkpoint complete: wrote 4178 buffers (25.5%), wrote 4 SLRU buffers; 0 WAL file(s) added, 0 removed, 26 recycled; write=0.085 s, sync=0.101 s, total=0.276 s; sync files=1073, longest=0.034 s, average=0.001 s; distance=424173 kB, estimate=539671 kB; lsn=0/5DD91248, redo lsn=0/5DD91248
2026-09-11 22:35:10.670 UTC [4866] LOG:  database system is shut down
 done
server stopped</pre>

inventree
<pre>======================================================================
FAIL: test_get_build_item_list (build.test_api.TestBuildAPI.test_get_build_item_list)
Test retrieving BuildItem list and applying filters like &#x27;part&#x27; and &#x27;output&#x27;.
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/build/source/src/backend/InvenTree/build/test_api.py&quot;, line 127, in test_get_build_item_list
    response = self.get(url, {param: &#x27;false&#x27;}, expected_code=200)
  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 521, in get
    return self.query(url, self.client.get, expected_code=expected_code, **kwargs)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^
AssertionError: 9.627495050430298 not less than or equal to 7.5

----------------------------------------------------------------------
Ran 172 tests in 107.973s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...</pre>

pretix
<pre>
src/tests/presale/test_widget.py::WidgetCartTest::test_iframe_entry_view_wrapper
  /build/source/src/pretix/presale/views/__init__.py:589: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(&#x27;%a, %d-%b-%Y %H:%M:%S GMT&#x27;),

src/tests/base/test_invoices.py: 76 warnings
  /build/source/src/tests/base/test_invoices.py:662: RemovedInDjango60Warning: django.utils.itercompat.is_iterable() is deprecated. Use isinstance(..., collections.abc.Iterable) instead.
    return [listify(i) if is_iterable(i) else i for i in it]

src/tests/presale/test_widget.py::WidgetCartTest::test_css_customized
src/tests/presale/test_widget.py::WidgetCartTest::test_css_customized
src/tests/presale/test_widget.py::WidgetCartTest::test_css_customized
src/tests/presale/test_widget.py::WidgetCartTest::test_css_customized
  /nix/store/mi6cgnkz85zfscda76q5fz2j7hfv4gly-python3.14-django-compressor-4.6/lib/python3.14/site-packages/compressor/base.py:207: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(filename, &quot;r&quot;, charset) as fd:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/api/test_orders.py::test_order_detail - AssertionError: assert {&#x27;code&#x27;: &#x27;FOO...&#x27;: False, ...} == {&#x27;code&#x27;: &#x27;FOO...&#x27;:...
= 1 failed, 5997 passed, 27 skipped, 2 xfailed, 1438 warnings, 3 rerun in 121.96s (0:02:01) =</pre>
