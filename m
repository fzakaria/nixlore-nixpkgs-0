From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hijridate: 2.5.0 -> 2.6.0
Date: Fri, 09 Jan 2026 21:24:45 +0000
Message-ID: <478455.c3730618747@nixpkgs.nixlore.dev>
In-Reply-To: <478455@nixpkgs.nixlore.dev>
References: <478455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478455#issuecomment-3730618747
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478455`
Commit: `57d3dad58fe99334effb92016b3ee40ca42d29c4`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- webmacs
- webmacs.dist

  :x: 8 packages failed to build:

- python313Packages.python-binance
- python313Packages.python-binance.dist
- python314Packages.python-binance
- python314Packages.python-binance.dist
- python314Packages.renault-api
- python314Packages.renault-api.dist
- python314Packages.trafilatura
- python314Packages.trafilatura.dist

  :white_check_mark: 89 packages built:

- aws-sam-cli
- aws-sam-cli.dist
- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- home-assistant-component-tests.ign_sismologia
- home-assistant-component-tests.renault
- home-assistant-component-tests.unifiprotect
- hydrus
- hydrus.doc
- invoice2data
- invoice2data.dist
- komikku
- lacus
- lacus.dist
- marge-bot
- marge-bot.dist
- paperless-ngx
- paperless-ngx.dist
- parsedmarc
- parsedmarc.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
- python313Packages.georss-ign-sismologia-client
- python313Packages.georss-ign-sismologia-client.dist
- python313Packages.hijridate
- python313Packages.hijridate.dist
- python313Packages.htmldate
- python313Packages.htmldate.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.maya
- python313Packages.maya.dist
- python313Packages.playwrightcapture
- python313Packages.playwrightcapture.dist
- python313Packages.prometheus-api-client
- python313Packages.prometheus-api-client.dist
- python313Packages.renault-api
- python313Packages.renault-api.dist
- python313Packages.secure
- python313Packages.secure.dist
- python313Packages.trafilatura
- python313Packages.trafilatura.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.asf-search
- python314Packages.asf-search.dist
- python314Packages.dateparser
- python314Packages.dateparser.dist
- python314Packages.georss-ign-sismologia-client
- python314Packages.georss-ign-sismologia-client.dist
- python314Packages.gruut
- python314Packages.gruut.dist
- python314Packages.hijridate
- python314Packages.hijridate.dist
- python314Packages.htmldate
- python314Packages.htmldate.dist
- python314Packages.maya
- python314Packages.maya.dist
- python314Packages.playwrightcapture
- python314Packages.playwrightcapture.dist
- python314Packages.prometheus-api-client
- python314Packages.prometheus-api-client.dist
- python314Packages.secure
- python314Packages.secure.dist
- python314Packages.uiprotect
- python314Packages.uiprotect.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist
- timetagger_cli
- timetagger_cli.dist
- tts
- tts.dist
- undertime
- undertime.dist
- unifi-protect-backup
- unifi-protect-backup.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python313Packages.python-binance
<pre>
        If the argument is a Future, it is returned directly.
        &quot;&quot;&quot;
        if futures.isfuture(coro_or_future):
            if loop is not None and loop is not futures._get_loop(coro_or_future):
&gt;               raise ValueError(&#x27;The future belongs to a different loop than &#x27;
                                &#x27;the one specified as the loop argument&#x27;)
E               ValueError: The future belongs to a different loop than the one specified as the loop argument

/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/asyncio/tasks.py:730: ValueError
___________________ ERROR at teardown of test_coin_batch_id ____________________

    @pytest.fixture(autouse=True, scope=&quot;function&quot;)
    def event_loop():
        &quot;&quot;&quot;Create new event loop for each test&quot;&quot;&quot;
        loop = asyncio.new_event_loop()
        yield loop
        # Clean up pending tasks
        pending = asyncio.all_tasks(loop)
        for task in pending:</pre>

python314Packages.python-binance
<pre>ERROR tests/test_ids.py::test_coin_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_spot_oco_id - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_swap_batch_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_ids.py::test_coin_batch_id_async - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_version - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_client_import - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_async_client_import - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_depth_cache_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_websocket_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_init.py::test_websocket_utility_imports - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_ticker - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_ticker_by_expiration - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_recent_trades - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_kline - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_depth - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_multiplex - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_open_interest - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_mark_price - ValueError: The future belongs to a different loop than the one specified a...
ERROR tests/test_streams_options.py::test_options_index_price - ValueError: The future belongs to a different loop than the one specified a...
======= 9 failed, 42 passed, 4 skipped, 17 warnings, 51 errors in 3.80s ========</pre>

python314Packages.trafilatura
<pre>tests/spider_tests.py::test_robots
  /nix/store/hsb8f2565gbgrbmbhzpxlkhxdfayn7v8-python3.14-urllib3-2.6.0/lib/python3.14/site-packages/urllib3/_request_methods.py:182: DeprecationWarning: URLs without a scheme (ie &#x27;https://&#x27;) are deprecated and will raise an error in a future version of urllib3. To avoid this DeprecationWarning ensure all URLs start with &#x27;https://&#x27; or &#x27;http://&#x27;. Read more in this issue: https://github.com/urllib3/urllib3/issues/2920
    return self.urlopen(method, url, **extra_kw)

tests/unit_tests.py::test_deprecations
  /build/source/trafilatura/core.py:429: PendingDeprecationWarning: &quot;no_fallback&quot; will be deprecated in a future version, use &quot;fast&quot; instead
    warnings.warn(

tests/unit_tests.py::test_deprecations
  /build/source/trafilatura/core.py:198: PendingDeprecationWarning: &quot;no_fallback&quot; will be deprecated in a future version, use &quot;fast&quot; instead
    warnings.warn(

tests/unit_tests.py::test_deprecations
  /build/source/trafilatura/core.py:203: PendingDeprecationWarning: &quot;as_dict&quot; will be deprecated, use the .as_dict() method on bare_extraction results
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/downloads_tests.py::test_config - AssertionError: assert [&#x27;deflate&#x27;, &#x27;gzip&#x27;, &#x27;zstd&#x27;] == [&#x27;deflate&#x27;, &#x27;gzip&#x27;]
===== 1 failed, 71 passed, 2 skipped, 20 deselected, 5 warnings in 21.77s ======</pre>
