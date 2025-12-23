From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf: 6.4.0 -> 6.4.2
Date: Tue, 23 Dec 2025 09:57:43 +0000
Message-ID: <469938.c3686006425@nixpkgs.nixlore.dev>
In-Reply-To: <469938@nixpkgs.nixlore.dev>
References: <469938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469938#issuecomment-3686006425
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469938`
Commit: `85182a89d6d5ce2b2bd1f8060603176fec552b46`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pretix
- pretix.dist

  :white_check_mark: 122 packages built:

- calibre-web
- calibre-web.dist
- cewler
- cewler.dist
- comic-mandown
- comic-mandown.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- home-assistant-custom-components.waste_collection_schedule
- komikku
- maigret
- maigret.dist
- mdbook-pdf-outline
- mdbook-pdf-outline.dist
- newelle
- open-webui
- open-webui.dist
- python312Packages.camelot
- python312Packages.camelot.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.drafthorse
- python312Packages.drafthorse.dist
- python312Packages.fpdf2
- python312Packages.fpdf2.dist
- python312Packages.llama-index
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python312Packages.pypdf
- python312Packages.pypdf.dist
- python312Packages.pypdf.doc
- python312Packages.unstructured
- python312Packages.unstructured-client
- python312Packages.unstructured-client.dist
- python312Packages.unstructured.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xml2rfc
- python312Packages.xml2rfc.dist
- python313Packages.camelot
- python313Packages.camelot.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.drafthorse
- python313Packages.drafthorse.dist
- python313Packages.fpdf2
- python313Packages.fpdf2.dist
- python313Packages.llama-index
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.mandown
- python313Packages.mandown.dist
- python313Packages.pypdf
- python313Packages.pypdf.dist
- python313Packages.pypdf.doc
- python313Packages.unstructured
- python313Packages.unstructured-client
- python313Packages.unstructured-client.dist
- python313Packages.unstructured.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- xml2rfc (python313Packages.xml2rfc)
- xml2rfc.dist (python313Packages.xml2rfc.dist)
- render50
- render50.dist
- rendercv
- rendercv.dist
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
- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `x86_64-linux`

pretix
<pre>src/tests/presale/test_event.py::EventIcalDownloadTest::test_include_timezone
src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/na5bagzjrp3scl46lhfq2nkil3f3g3wn-python3.13-vobject-0.9.9/lib/python3.13/site-packages/vobject/icalendar.py:344: PytzUsageWarning: The zone attribute is specific to pytz&#x27;s interface; please migrate to a new time zone provider. For more details on how to do so, see https://pytz-deprecation-shim.readthedocs.io/en/latest/migration.html
    return toUnicode(tzinfo.zone)

src/tests/presale/test_event.py::EventIcalDownloadTest::test_include_timezone
src/tests/presale/test_event.py::EventIcalDownloadTest::test_no_date_to
src/tests/presale/test_event.py::EventIcalDownloadTest::test_timezone_header_footer
  /nix/store/na5bagzjrp3scl46lhfq2nkil3f3g3wn-python3.13-vobject-0.9.9/lib/python3.13/site-packages/vobject/icalendar.py:1751: PytzUsageWarning: The localize method is no longer necessary, as this time zone supports the fold attribute (PEP 495). For more details on migrating to a PEP 495-compliant implementation, see https://pytz-deprecation-shim.readthedocs.io/en/latest/migration.html
    return tzinfo.localize(datetime.datetime(year, month, day, hour, minute, second))

src/tests/presale/test_widget.py::WidgetCartTest::test_iframe_entry_view_wrapper
  /build/source/src/pretix/presale/views/__init__.py:559: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    expires=(datetime.utcnow() + timedelta(seconds=max_age)).strftime(&#x27;%a, %d-%b-%Y %H:%M:%S GMT&#x27;),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED src/tests/api/test_orders.py::test_orderposition_detail - AssertionError: assert {&#x27;addon_to&#x27;: ... &#x27;Peter&#x27;, ...} == {&#x27;id&#x27;: 1, &#x27;or...gi...
= 1 failed, 5635 passed, 19 skipped, 1 xfailed, 65 warnings, 3 rerun in 92.69s (0:01:32) =</pre>
