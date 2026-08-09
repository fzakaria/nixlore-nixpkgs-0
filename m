From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dateparser: 1.4.1 -> 1.4.2
Date: Sun, 09 Aug 2026 14:35:08 +0000
Message-ID: <549328.c5232053681@nixpkgs.nixlore.dev>
In-Reply-To: <549328@nixpkgs.nixlore.dev>
References: <549328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549328#issuecomment-5232053681
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549328`
Commit: `1aa35fb3778dfa3de6bbd38c0edd4e83af418c02`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- aws-sam-cli
- cai
- invoice2data
- python313Packages.htmldate
- python313Packages.trafilatura
- python314Packages.htmldate
- python314Packages.trafilatura

  :white_check_mark: 62 packages built:

- csvs-to-sqlite
- gruut
- home-assistant-cli
- hydrus
- komikku
- lacus
- paperless-ngx
- parsedmarc
- prefect
- python313Packages.aio-georss-client
- python313Packages.aio-georss-gdacs
- python313Packages.asf-search
- python313Packages.dateparser
- python313Packages.georss-ign-sismologia-client
- python313Packages.gruut
- python313Packages.lacuscore
- python313Packages.lookyloo-models
- python313Packages.maya
- python313Packages.parsedmarc
- python313Packages.playwrightcapture
- python313Packages.prefect
- python313Packages.prometheus-api-client
- python313Packages.pylacus
- python313Packages.pylookyloo
- python313Packages.python-binance
- python313Packages.renault-api
- python313Packages.secure
- python313Packages.uiprotect
- python313Packages.wikitextprocessor
- python313Packages.wiktextract
- python313Packages.wktutils
- python314Packages.aio-georss-client
- python314Packages.aio-georss-gdacs
- python314Packages.asf-search
- python314Packages.dateparser
- python314Packages.georss-ign-sismologia-client
- python314Packages.gruut
- python314Packages.lacuscore
- python314Packages.lookyloo-models
- python314Packages.maya
- python314Packages.parsedmarc
- python314Packages.playwrightcapture
- python314Packages.prefect
- python314Packages.prometheus-api-client
- python314Packages.pylacus
- python314Packages.pylookyloo
- python314Packages.python-binance
- python314Packages.renault-api
- python314Packages.secure
- python314Packages.uiprotect
- python314Packages.wikitextprocessor
- python314Packages.wiktextract
- python314Packages.wktutils
- tests.home-assistant-components.gdacs
- tests.home-assistant-components.ign_sismologia
- tests.home-assistant-components.renault
- tests.home-assistant-components.unifi_discovery
- tests.home-assistant-components.unifiprotect
- timetagger_cli
- undertime
- unifi-protect-backup
- weblate

---

Error logs: `x86_64-linux`

aws-sam-cli
<pre>tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_block_relative_escape_symlink_by_default
  /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmpxblr7zjv&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_allow_absolute_symlink_with_mount_symlinks
  /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmp_md0du0k&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_unzip_1
  /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmphyype7vf&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

tests/unit/local/lambdafn/test_zip.py::TestUnzipWithPermissions::test_must_block_subdirectory_symlink_escaping_extraction_dir
  /nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/tempfile.py:484: ResourceWarning: Implicitly cleaning up &lt;_TemporaryFileWrapper file=&lt;_io.BufferedRandom name=&#x27;/build/tmpu_6r7ix0&#x27;&gt;&gt;
    _warnings.warn(self.warn_message, ResourceWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/cli/test_cli_config_file.py::TestConfigProvider::test_toml_invalid_file_name - AssertionError: SamConfigFileReadException not raised
= 1 failed, 6933 passed, 11 skipped, 8 warnings, 28 subtests passed in 61.11s (0:01:01) =</pre>

invoice2data
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/y1i4mx66hdcks7ci1c7d2dzjpdfj68rb-invoice2data-0.4.4/lib/python3.14/site-packages/invoice2data/__init__.py&quot;, line 1, in &lt;module&gt;
    from .main import extract_data  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/y1i4mx66hdcks7ci1c7d2dzjpdfj68rb-invoice2data-0.4.4/lib/python3.14/site-packages/invoice2data/main.py&quot;, line 20, in &lt;module&gt;
    from invoice2data.extract.loader import read_templates
  File &quot;/nix/store/y1i4mx66hdcks7ci1c7d2dzjpdfj68rb-invoice2data-0.4.4/lib/python3.14/site-packages/invoice2data/extract/loader.py&quot;, line 13, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

python313Packages.htmldate
<pre>        # https://github.com/scrapinghub/dateparser/issues/333
        assert external_date_parser(&quot;1 January 0001&quot;, &quot;%d %B %Y&quot;) in (
            &quot;01 January 1&quot;,
            &quot;01 January 0001&quot;,
        )
        assert external_date_parser(&quot;1 January 1900&quot;, &quot;%d %B %Y&quot;) == &quot;01 January 1900&quot;
        # https://github.com/scrapinghub/dateparser/issues/406
&gt;       assert (
            external_date_parser(&quot;2018-04-12 17:20:03.12345678999a&quot;, OUTPUTFORMAT)
            == &quot;2018-12-04&quot;
        )
E       AssertionError: assert &#x27;2018-04-12&#x27; == &#x27;2018-12-04&#x27;
E
E         - 2018-12-04
E         + 2018-04-12

tests/unit_tests.py:1169: AssertionError
=========================== short test summary info ============================
FAILED tests/unit_tests.py::test_external_date_parser - AssertionError: assert &#x27;2018-04-12&#x27; == &#x27;2018-12-04&#x27;
================= 1 failed, 22 passed, 5 deselected in 11.67s ==================</pre>

python314Packages.htmldate
<pre>        # https://github.com/scrapinghub/dateparser/issues/333
        assert external_date_parser(&quot;1 January 0001&quot;, &quot;%d %B %Y&quot;) in (
            &quot;01 January 1&quot;,
            &quot;01 January 0001&quot;,
        )
        assert external_date_parser(&quot;1 January 1900&quot;, &quot;%d %B %Y&quot;) == &quot;01 January 1900&quot;
        # https://github.com/scrapinghub/dateparser/issues/406
&gt;       assert (
            external_date_parser(&quot;2018-04-12 17:20:03.12345678999a&quot;, OUTPUTFORMAT)
            == &quot;2018-12-04&quot;
        )
E       AssertionError: assert &#x27;2018-04-12&#x27; == &#x27;2018-12-04&#x27;
E
E         - 2018-12-04
E         + 2018-04-12

tests/unit_tests.py:1169: AssertionError
=========================== short test summary info ============================
FAILED tests/unit_tests.py::test_external_date_parser - AssertionError: assert &#x27;2018-04-12&#x27; == &#x27;2018-12-04&#x27;
================= 1 failed, 22 passed, 5 deselected in 12.79s ==================</pre>
