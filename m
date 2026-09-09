From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.16.2 -> 6.18.0
Date: Wed, 09 Sep 2026 23:00:47 +0000
Message-ID: <560960.c5609907214@nixpkgs.nixlore.dev>
In-Reply-To: <560960@nixpkgs.nixlore.dev>
References: <560960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560960#issuecomment-5609907214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560960`
Commit: `3dd988fb535b545a79defb3681624c327f42ab2d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide
- pretix

  :white_check_mark: 101 packages built:

- cai
- calibre-web
- cewler
- comic-mandown
- diffoscope
- diffoscopeMinimal
- froide-govplan
- home-assistant-custom-components.waste_collection_schedule
- inventree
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

froide
<pre>ERROR froide/accesstoken/tests.py::test_constructor - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_api_message.py::test_private_message_api_insufficient - django.db.utils.OperationalError: out of shared memory
ERROR froide/helper/tests/test_misc.py::TestUniqueFilename::test_should_return_filename_numbered_with_one_when_the_filename_already_exist - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_mfa.py::test_go_with_mfa_login_optional - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_csv_command - django.db.utils.OperationalError: out of shared memory
ERROR froide/foirequest/tests/test_mail.py::test_missing_date - django.db.utils.OperationalError: out of shared memory
ERROR froide/organization/tests.py::test_organization_show_in_list_orga_view[OrganizationDetailView] - django.db.utils.OperationalError: out of shared memory
ERROR froide/helper/tests/test_misc.py::TestUniqueFilename::test_filename_naming_scheme_incrementing - django.db.utils.OperationalError: out of shared memory
=========== 34 passed, 413 warnings, 297 errors in 228.88s (0:03:48) ===========
stopping postgresql
waiting for server to shut down....2026-09-08 16:02:21.606 UTC [4859] LOG:  received fast shutdown request
2026-09-08 16:02:21.608 UTC [4859] LOG:  aborting any active transactions
2026-09-08 16:02:21.613 UTC [4859] LOG:  background worker &quot;logical replication launcher&quot; (PID 4868) exited with exit code 1
.2026-09-08 16:02:23.602 UTC [4863] LOG:  checkpoint complete: wrote 5689 buffers (34.7%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=160.748 s, sync=1.895 s, total=162.772 s; sync files=30491, longest=0.013 s, average=0.001 s; distance=537359 kB, estimate=537359 kB; lsn=0/27631968, redo lsn=0/22429B30
2026-09-08 16:02:23.606 UTC [4863] LOG:  shutting down
2026-09-08 16:02:23.607 UTC [4863] LOG:  checkpoint starting: shutdown immediate
.2026-09-08 16:02:23.744 UTC [4863] LOG:  checkpoint complete: wrote 2802 buffers (17.1%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 5 recycled; write=0.051 s, sync=0.068 s, total=0.138 s; sync files=998, longest=0.020 s, average=0.001 s; distance=83999 kB, estimate=492023 kB; lsn=0/276319E0, redo lsn=0/276319E0
2026-09-08 16:02:23.824 UTC [4859] LOG:  database system is shut down
 done
server stopped</pre>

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
= 1 failed, 5997 passed, 27 skipped, 2 xfailed, 1439 warnings, 3 rerun in 141.47s (0:02:21) =</pre>
