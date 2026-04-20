From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] python3Packages.dateparser: 1.2.2 -> 1.4.0
Date: Mon, 20 Apr 2026 22:23:26 +0000
Message-ID: <511480.c4284653602@nixpkgs.nixlore.dev>
In-Reply-To: <511480@nixpkgs.nixlore.dev>
References: <511480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511480#issuecomment-4284653602
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511480`
Commit: `78f511ec5ca826464882102cad1b5d0fd5a551f5`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- webmacs
- webmacs.dist

  :x: 16 packages failed to build:

- aws-sam-cli
- aws-sam-cli.dist
- hydrus
- hydrus.doc
- python312Packages.python-binance
- python312Packages.python-binance.dist
- python312Packages.uiprotect
- python312Packages.uiprotect.dist
- python313Packages.python-binance
- python313Packages.python-binance.dist
- python313Packages.uiprotect
- python313Packages.uiprotect.dist
- tts
- tts.dist
- unifi-protect-backup
- unifi-protect-backup.dist

  :white_check_mark: 68 packages built:

- csvs-to-sqlite
- csvs-to-sqlite.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- home-assistant-cli
- home-assistant-cli.dist
- invoice2data
- invoice2data.dist
- lacus
- lacus.dist
- marge-bot
- marge-bot.dist
- paperless-ngx
- paperless-ngx.dist
- parsedmarc
- parsedmarc.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.asf-search
- python312Packages.asf-search.dist
- python312Packages.dateparser
- python312Packages.dateparser.dist
- python312Packages.gruut
- python312Packages.gruut.dist
- python312Packages.htmldate
- python312Packages.htmldate.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.maya
- python312Packages.maya.dist
- python312Packages.playwrightcapture
- python312Packages.playwrightcapture.dist
- python312Packages.prometheus-api-client
- python312Packages.prometheus-api-client.dist
- python312Packages.renault-api
- python312Packages.renault-api.dist
- python312Packages.secure
- python312Packages.secure.dist
- python312Packages.trafilatura
- python312Packages.trafilatura.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.asf-search
- python313Packages.asf-search.dist
- python313Packages.dateparser
- python313Packages.dateparser.dist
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
- python313Packages.wktutils
- python313Packages.wktutils.dist
- timetagger_cli
- timetagger_cli.dist
- undertime
- undertime.dist

---

Error logs: `aarch64-darwin`

aws-sam-cli
<pre>adding &#x27;samcli/vendor/serverlessrepo/publish.py&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/METADATA&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/WHEEL&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/entry_points.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/top_level.txt&#x27;
adding &#x27;aws_sam_cli-1.143.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built aws_sam_cli-1.143.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-23480-2058127746/source/dist /nix/var/nix/builds/nix-23480-2058127746/source
Unpacking to: unpacked/aws_sam_cli-1.143.0...OK
Repacking wheel as ./aws_sam_cli-1.143.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-23480-2058127746/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aws_sam_cli-1.143.0-py3-none-any.whl
  - click==8.1.8 not satisfied by version 8.2.1
  - aws-lambda-builders==1.57.0 not satisfied by version 1.58.0</pre>

python312Packages.python-binance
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
======== 9 failed, 42 passed, 4 skipped, 4 warnings, 51 errors in 1.61s ========</pre>

python312Packages.uiprotect
<pre>tests/test_utils.py::test_make_enabled_getter
  tests/test_utils.py:253: PytestWarning: The test &lt;Function test_make_enabled_getter&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

tests/test_utils.py::test_make_enabled_getter_nested
  tests/test_utils.py:262: PytestWarning: The test &lt;Function test_make_enabled_getter_nested&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

tests/test_utils.py::test_make_required_getter
  tests/test_utils.py:270: PytestWarning: The test &lt;Function test_make_required_getter&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

tests/test_utils.py::test_make_required_getter_nested
  tests/test_utils.py:280: PytestWarning: The test &lt;Function test_make_required_getter_nested&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::test_get_camera_video - subprocess.CalledProcessError: Command &#x27;[&#x27;ffprobe&#x27;, &#x27;-v&#x27;, &#x27;error&#x27;, &#x27;-select...
================= 1 failed, 677 passed, 18 warnings in 14.37s ==================</pre>

python313Packages.python-binance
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
======== 9 failed, 42 passed, 4 skipped, 4 warnings, 51 errors in 1.41s ========</pre>

python313Packages.uiprotect
<pre>tests/test_utils.py::test_make_enabled_getter
  tests/test_utils.py:253: PytestWarning: The test &lt;Function test_make_enabled_getter&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

tests/test_utils.py::test_make_enabled_getter_nested
  tests/test_utils.py:262: PytestWarning: The test &lt;Function test_make_enabled_getter_nested&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

tests/test_utils.py::test_make_required_getter
  tests/test_utils.py:270: PytestWarning: The test &lt;Function test_make_required_getter&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

tests/test_utils.py::test_make_required_getter_nested
  tests/test_utils.py:280: PytestWarning: The test &lt;Function test_make_required_getter_nested&gt; is marked with &#x27;@pytest.mark.asyncio&#x27; but it is not an async function. Please remove the asyncio mark. If the test is not marked explicitly, check for global marks applied via &#x27;pytestmark&#x27;.
    @pytest.mark.asyncio

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_api.py::test_get_camera_video - subprocess.CalledProcessError: Command &#x27;[&#x27;ffprobe&#x27;, &#x27;-v&#x27;, &#x27;error&#x27;, &#x27;-select...
================= 1 failed, 677 passed, 18 warnings in 13.63s ==================</pre>
