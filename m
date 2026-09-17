From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.18.1 -> 6.19.0
Date: Thu, 17 Sep 2026 02:56:25 +0000
Message-ID: <564066.c5707774359@nixpkgs.nixlore.dev>
In-Reply-To: <564066@nixpkgs.nixlore.dev>
References: <564066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564066#issuecomment-5707774359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564066`
Commit: `1ec1f11a5e131f9693bd6b057551fe15a465ff3b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- froide
- paperless-ngx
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
<pre>ERROR froide/foirequest/tests/test_request.py::test_redirect_after_request - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_account.py::test_next_password_reset - django.db.utils.OperationalError: out of shared memory
ERROR froide/account/tests/test_account.py::test_confirmation_process - django.db.utils.OperationalError: out of shared memory
ERROR froide/searchalert/tests.py::test_change_alert_user - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_show_law - django.db.utils.OperationalError: out of shared memory
ERROR froide/organization/tests.py::test_organization_user_list_display - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_publicbody_page_access - django.db.utils.OperationalError: out of shared memory
ERROR froide/publicbody/tests/test_web.py::PublicBodyTest::test_csv_command - django.db.utils.OperationalError: out of shared memory
=========== 34 passed, 412 warnings, 297 errors in 244.63s (0:04:04) ===========
stopping postgresql
waiting for server to shut down....2026-09-17 01:20:30.174 UTC [4867] LOG:  received fast shutdown request
2026-09-17 01:20:30.180 UTC [4867] LOG:  aborting any active transactions
2026-09-17 01:20:30.182 UTC [4867] LOG:  background worker &quot;logical replication launcher&quot; (PID 4876) exited with exit code 1
..2026-09-17 01:20:32.300 UTC [4871] LOG:  checkpoint complete: wrote 1696 buffers (10.4%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=196.997 s, sync=2.048 s, total=199.148 s; sync files=31389, longest=0.008 s, average=0.001 s; distance=537030 kB, estimate=537030 kB; lsn=0/3500A1A0, redo lsn=0/223D7750
2026-09-17 01:20:32.303 UTC [4871] LOG:  shutting down
2026-09-17 01:20:32.304 UTC [4871] LOG:  checkpoint starting: shutdown immediate
2026-09-17 01:20:32.555 UTC [4871] LOG:  checkpoint complete: wrote 3445 buffers (21.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 19 recycled; write=0.082 s, sync=0.107 s, total=0.252 s; sync files=1334, longest=0.030 s, average=0.001 s; distance=307402 kB, estimate=514067 kB; lsn=0/3500A218, redo lsn=0/3500A218
2026-09-17 01:20:32.637 UTC [4867] LOG:  database system is shut down
 done
server stopped</pre>

paperless-ngx
<pre>26.79s setup    src/documents/tests/test_consumer.py::PreConsumeTestCase::test_no_pre_consume_script
26.78s setup    src/documents/tests/test_api_status.py::TestSystemStatus::test_system_status
26.71s setup    src/documents/tests/test_merge_documents_as_versions.py::TestMergeDocumentsAsVersions::test_merges_documents_in_selection_order
26.60s setup    src/documents/tests/test_tasks.py::TestApplyAISuggestionsTask::test_deleted_document_is_a_noop
26.56s setup    src/documents/tests/test_api_email.py::TestEmail::test_email_duplicate_filenames
26.49s setup    src/documents/tests/test_file_handling.py::TestPathDateLocalization::test_localize_date_path_building[spanish_month_name]
26.47s setup    src/documents/tests/test_bulk_edit.py::TestPDFActions::test_delete_pages
26.45s setup    src/documents/tests/test_consumer.py::PostConsumeTestCase::test_no_post_consume_script
26.34s setup    src/paperless_ai/tests/test_chat.py::test_stream_chat_with_one_document_retrieval
26.31s setup    src/paperless_mail/tests/test_mail.py::TestMailRuleAPI::test_create_mail_rule
26.31s setup    src/paperless_mail/tests/test_mail.py::TestManagementCommand::test_mail_fetcher
26.25s setup    src/paperless_ai/tests/test_ai_indexing.py::TestLlmIndexLocking::test_add_or_update_document_uses_write_store
26.21s setup    src/documents/tests/test_api_documents.py::TestDocumentApi::testDocuments
26.20s setup    src/paperless_mail/tests/test_mail.py::TestMailAccountTestView::test_mail_account_test_view_blocks_internal_host_when_disabled
26.18s setup    src/documents/tests/test_api_permissions.py::TestApiGroup::test_create_group
26.12s setup    src/documents/tests/test_double_sided.py::TestDoubleSided::test_collation
26.01s setup    src/documents/tests/test_permission_filtering_security.py::TestPermittedDocumentIdsArbitraryPermission::test_change_document_permission_is_distinct_from_view
=========================== short test summary info ============================
FAILED src/documents/tests/test_consumer.py::TestConsumer::testNormalOperation - AssertionError: 17 != 16
====== 1 failed, 3266 passed, 12 skipped, 8 warnings in 153.65s (0:02:33) ======</pre>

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
  /nix/store/pnggni5z4rnlz8z726768wh3mh3h0mnb-python3.14-django-compressor-4.6/lib/python3.14/site-packages/compressor/base.py:207: DeprecationWarning: codecs.open() is deprecated. Use open() instead.
    with codecs.open(filename, &quot;r&quot;, charset) as fd:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/api/test_orders.py::test_order_detail - AssertionError: assert {&#x27;code&#x27;: &#x27;FOO...&#x27;: False, ...} == {&#x27;code&#x27;: &#x27;FOO...&#x27;:...
= 1 failed, 5997 passed, 27 skipped, 2 xfailed, 1443 warnings, 3 rerun in 157.91s (0:02:37) =</pre>
