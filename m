From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.tldextract: 5.3.0 -> 5.3.1
Date: Fri, 09 Jan 2026 21:23:24 +0000
Message-ID: <478528.c3730615430@nixpkgs.nixlore.dev>
In-Reply-To: <478528@nixpkgs.nixlore.dev>
References: <478528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478528#issuecomment-3730615430
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478528`
Commit: `6863554ec29fa9b82240f1ae1c7eb1735230d7d3`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- qutebrowser-qt5
- qutebrowser-qt5.dist

  :x: 23 packages failed to build:

- certbot-full
- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist
- lexicon (python313Packages.dns-lexicon)
- lexicon.dist (python313Packages.dns-lexicon.dist)
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python313Packages.certbot-dns-ovh
- python313Packages.certbot-dns-ovh.dist
- python313Packages.scrapy-fake-useragent
- python313Packages.scrapy-fake-useragent.dist
- python313Packages.scrapy-splash
- python313Packages.scrapy-splash.dist
- python314Packages.certbot-dns-ovh
- python314Packages.certbot-dns-ovh.dist
- python314Packages.dns-lexicon
- python314Packages.dns-lexicon.dist
- python314Packages.scrapy
- python314Packages.scrapy-fake-useragent
- python314Packages.scrapy-fake-useragent.dist
- python314Packages.scrapy-splash
- python314Packages.scrapy-splash.dist
- python314Packages.scrapy.dist

  :white_check_mark: 88 packages built:

- altdns
- altdns.dist
- baddns
- baddns.dist
- bbot
- bbot.dist
- cdxj-indexer (python313Packages.cdxj-indexer)
- cdxj-indexer.dist (python313Packages.cdxj-indexer.dist)
- cewler
- cewler.dist
- cloudhunter
- corsair (python313Packages.corsair-scan)
- corsair.dist (python313Packages.corsair-scan.dist)
- decode-spam-headers
- decode-spam-headers.doc
- faraday-cli
- faraday-cli.dist
- ghauri
- ghauri.dist
- luminaut
- luminaut.dist
- mov-cli
- mov-cli.dist
- newelle
- packj
- packj.dist
- prowler
- prowler.dist
- python313Packages.asyncwhois
- python313Packages.asyncwhois.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- python313Packages.certauth
- python313Packages.certauth.dist
- python313Packages.faraday-plugins
- python313Packages.faraday-plugins.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.newspaper3k
- python313Packages.newspaper3k.dist
- python313Packages.scrapy
- python313Packages.scrapy.dist
- python313Packages.shodan
- python313Packages.shodan.dist
- python313Packages.surt
- python313Packages.surt.dist
- python313Packages.tldextract
- python313Packages.tldextract.dist
- python313Packages.warcio
- python313Packages.warcio.dist
- python313Packages.wsgiprox
- python313Packages.wsgiprox.dist
- python314Packages.asyncwhois
- python314Packages.asyncwhois.dist
- python314Packages.cdxj-indexer
- python314Packages.cdxj-indexer.dist
- python314Packages.certauth
- python314Packages.certauth.dist
- python314Packages.corsair-scan
- python314Packages.corsair-scan.dist
- python314Packages.faraday-plugins
- python314Packages.faraday-plugins.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.newspaper3k
- python314Packages.newspaper3k.dist
- python314Packages.shodan
- python314Packages.shodan.dist
- python314Packages.surt
- python314Packages.surt.dist
- python314Packages.tldextract
- python314Packages.tldextract.dist
- python314Packages.warcio
- python314Packages.warcio.dist
- python314Packages.wsgiprox
- python314Packages.wsgiprox.dist
- qutebrowser
- qutebrowser.dist
- sewer
- sewer.dist
- theharvester
- theharvester.dist
- trevorspray
- trevorspray.dist
- waymore
- waymore.dist
- wtfis
- wtfis.dist

---

Error logs: `x86_64-linux`

python313Packages.scrapy-fake-useragent
<pre>
    def get_reactor_settings() -&gt; dict[str, Any]:
        &quot;&quot;&quot;Return a settings dict that works with the installed reactor.

        ``Crawler._apply_settings()`` checks that the installed reactor matches the
        settings, so tests that run the crawler in the current process may need to
        pass a correct ``&quot;TWISTED_REACTOR&quot;`` setting value when creating it.
        &quot;&quot;&quot;
        if not is_reactor_installed():
&gt;           raise RuntimeError(
                &quot;get_reactor_settings() called without an installed reactor,&quot;
                &quot; you may need to install a reactor explicitly when running your tests.&quot;
            )
E           RuntimeError: get_reactor_settings() called without an installed reactor, you may need to install a reactor explicitly when running your tests.

/nix/store/w2dy7sizfp2i1liyx7i63zpc6vxpgly3-python3.13-scrapy-2.13.4/lib/python3.13/site-packages/scrapy/utils/test.py:121: RuntimeError
=========================== short test summary info ============================
ERROR tests/test_random_ua_middleware/test_fallback_setting.py::test_random_ua_set[middleware_request0] - RuntimeError: get_reactor_settings() called without an installed reactor, y...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
======================== 1 deselected, 1 error in 0.08s ========================</pre>

python313Packages.scrapy-splash
<pre>tests/test_middleware.py::test_magic_response_caching
tests/test_middleware.py::test_magic_response_caching
  /build/source/scrapy_splash/cache.py:31: DeprecationWarning: scrapy_splash.splash_request_fingerprint is deprecated. Set the REQUEST_FINGERPRINTER_CLASS Scrapy setting to &quot;scrapy_splash.SplashRequestFingerprinter&quot; instead.
    key = splash_request_fingerprint(request)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fingerprints.py::test_duplicates[12-dupe_indices12] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[13-dupe_indices13] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?y=2&amp;x=1&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[14-dupe_indices14] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
FAILED tests/test_fingerprints.py::test_duplicates[15-dupe_indices15] - AssertionError: assert &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; != &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27;
 +  where &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2#!id2&gt;)
 +  and   &#x27;6a083564cccad702c3d16e75076a8ce55202d824&#x27; = splash_request_fingerprint(&lt;GET http://example.com/foo?x=1&amp;y=2&gt;)
=========== 4 failed, 52 passed, 12 skipped, 1008 warnings in 2.34s ============</pre>

python314Packages.scrapy
<pre>FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_gzip_plugin_filename - AssertionError
FAILED tests/test_feedexport.py::TestFeedExport::test_export_tuple - TypeError: to_unicode must receive a bytes or str object, got NoneType
FAILED tests/test_feedexport.py::TestBatchDeliveries::test_batch_path_differ - AssertionError
FAILED tests/test_feedexport.py::TestFeedExport::test_extend_kwargs - AssertionError
FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_gzip_plugin_mtime - AssertionError
FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_lzma_plugin - TypeError: a bytes-like object is required, not &#x27;NoneType&#x27;
FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_lzma_plugin_check - TypeError: a bytes-like object is required, not &#x27;NoneType&#x27;
FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_lzma_plugin_filters - AssertionError
FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_lzma_plugin_format - TypeError: a bytes-like object is required, not &#x27;NoneType&#x27;
FAILED tests/test_squeues.py::PickleFifoDiskQueueTest::test_non_pickable_object - AssertionError
FAILED tests/test_squeues.py::ChunkSize1PickleFifoDiskQueueTest::test_non_pickable_object - AssertionError
FAILED tests/test_squeues.py::ChunkSize2PickleFifoDiskQueueTest::test_non_pickable_object - AssertionError
FAILED tests/test_squeues.py::ChunkSize3PickleFifoDiskQueueTest::test_non_pickable_object - AssertionError
FAILED tests/test_squeues.py::ChunkSize4PickleFifoDiskQueueTest::test_non_pickable_object - AssertionError
FAILED tests/test_feedexport.py::TestFeedPostProcessedExports::test_lzma_plugin_preset - TypeError: a bytes-like object is required, not &#x27;NoneType&#x27;
FAILED tests/test_utils_asyncio.py::TestAsyncio::test_install_asyncio_reactor - AssertionError
FAILED tests/test_feedexport.py::TestBatchDeliveries::test_export_no_items_store_empty - IndexError: list index out of range
FAILED tests/test_feedexport.py::TestFeedExporterSignals::test_feed_exporter_signals_sent - urllib.error.URLError: &lt;urlopen error file:// scheme is supported only on l...
FAILED tests/test_feedexport.py::TestFeedExporterSignals::test_feed_exporter_signals_sent_deferred - urllib.error.URLError: &lt;urlopen error file:// scheme is supported only on l...
= 45 failed, 2846 passed, 179 skipped, 19 xfailed, 470 warnings in 60.97s (0:01:00) =</pre>
