From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rfc3161-client: fix build
Date: Thu, 05 Nov 2026 03:19:37 +0000
Message-ID: <583382.c6648755730@nixpkgs.nixlore.dev>
In-Reply-To: <583382@nixpkgs.nixlore.dev>
References: <583382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583382#issuecomment-6648755730
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583382`
Commit: `a1b200b40488aab8df46802003457d9d9d5f4d8c`

---
### `x86_64-linux`

  ❌ 17 packages failed to build:

- cewler
- lacus
- cai
- parsedmarc
- python313Packages.kagglehub
- python313Packages.parsedmarc
- python313Packages.lacuscore
- python314Packages.kagglehub
- python314Packages.parsedmarc
- python313Packages.wktutils
- python314Packages.lacuscore
- python314Packages.scrapy
- python314Packages.wktutils
- tests.home-assistant-components.renault
- tandoor-recipes
- paperless-ngx
- weblate

  ✅ 89 packages built:

- csvs-to-sqlite
- aws-sam-cli
- home-assistant-cli
- humblebundle-downloader
- ggshield
- gruut
- changedetection-io
- heretic
- komikku
- krr
- prefect
- hydrus
- python313Packages.dateparser
- python313Packages.aio-georss-client
- python313Packages.georss-ign-sismologia-client
- python313Packages.asf-search
- python313Packages.aio-georss-gdacs
- python313Packages.htmldate
- python313Packages.extruct
- python313Packages.itemloaders
- mealie
- python313Packages.kernels
- python313Packages.lookyloo-models
- python313Packages.maya
- python313Packages.model-signing
- python313Packages.gruut
- python313Packages.parsel
- python313Packages.playwrightcapture
- python313Packages.prometheus-api-client
- python313Packages.prometrix
- python313Packages.pyfaup-rs
- python313Packages.pylacus
- python313Packages.pylookyloo
- python313Packages.python-binance
- python313Packages.recipe-scrapers
- python313Packages.pymisp
- python313Packages.rfc3161-client
- python313Packages.renault-api
- python313Packages.secure
- python313Packages.sigstore
- python313Packages.scrapy
- python313Packages.w3lib
- python313Packages.prefect
- python313Packages.heretic-llm
- python313Packages.uiprotect
- python313Packages.wikitextprocessor
- python313Packages.trafilatura
- python314Packages.asf-search
- python314Packages.dateparser
- python314Packages.extruct
- python314Packages.aio-georss-client
- python314Packages.aio-georss-gdacs
- python314Packages.heretic-llm
- python314Packages.htmldate
- python314Packages.itemloaders
- python314Packages.georss-ign-sismologia-client
- python313Packages.wiktextract
- python314Packages.kernels
- python314Packages.lookyloo-models
- python314Packages.maya
- python314Packages.gruut
- python314Packages.parsel
- python314Packages.model-signing
- python314Packages.playwrightcapture
- python314Packages.pyfaup-rs
- python314Packages.prometheus-api-client
- python314Packages.pylacus
- python314Packages.pylookyloo
- python314Packages.prefect
- python314Packages.recipe-scrapers
- python314Packages.rfc3161-client
- python314Packages.python-binance
- python314Packages.renault-api
- python314Packages.sigstore
- python314Packages.prometrix
- python314Packages.w3lib
- python314Packages.trafilatura
- python314Packages.uiprotect
- python314Packages.secure
- python314Packages.wikitextprocessor
- python314Packages.wiktextract
- python314Packages.pymisp
- tests.home-assistant-components.ign_sismologia
- tests.home-assistant-components.gdacs
- timetagger_cli
- undertime
- tests.home-assistant-components.unifiprotect
- tests.home-assistant-components.unifi_discovery
- unifi-protect-backup

---

Error logs: `x86_64-linux`

python313Packages.kagglehub
<pre>  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unittest.py&quot;, line 410 in runtest
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 184 in pytest_runtest_call
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 250 in &lt;lambda&gt;
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 361 in from_call
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 249 in call_and_report
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 139 in runtestprotocol
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 118 in pytest_runtest_protocol
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 408 in pytest_runtestloop
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__

Extension modules: markupsafe._speedups, google._upb._message, _brotli, backports.zstd._zstd, yaml._yaml, _cffi_backend (total: 6)
/nix/store/ji85y70rwi57jb2m0l3qpnvjp6l6m78m-pytest-check-hook/nix-support/setup-hook: line 23:   312 Segmentation fault         (core dumped) /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.kagglehub
<pre>  Binary file &quot;/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6&quot;, at dlopen+0x6b [0x7ffff75ab79b]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x33be07 [0x7ffff7bb8e07]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x746f [0x7ffff7b4a1af]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x2d7cf4 [0x7ffff7b54cf4]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x11328f [0x7ffff799028f]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyObject_CallMethodObjArgs+0x117 [0x7ffff7993787]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x337dd3 [0x7ffff7bb4dd3]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyImport_ImportModuleLevelObject+0x12d [0x7ffff7bb5abd]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x746f [0x7ffff7b4a1af]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x2d7cf4 [0x7ffff7b54cf4]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x11328f [0x7ffff799028f]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyObject_CallMethodObjArgs+0x117 [0x7ffff7993787]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyImport_ImportModuleLevelObject+0x9b2 [0x7ffff7bb6342]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_ImportName+0x113 [0x7ffff7b56873]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x47ce [0x7ffff7b4750e]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x2d85cd [0x7ffff7b555cd]
  &lt;truncated rest of calls&gt;

Extension modules: markupsafe._speedups, google._upb._message, _brotli, yaml._yaml, _cffi_backend (total: 5)
/nix/store/vhpf2r2sn6bpbvajqz1mqj464icvngga-pytest-check-hook/nix-support/setup-hook: line 23:   312 Segmentation fault         (core dumped) /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.scrapy
<pre>args = (&#x27;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;scrapy.cmdline&#x27;, &#x27;shell&#x27;, &#x27;http://127.0.0.1:46549/redirect-no-meta-refresh&#x27;, &#x27;-c&#x27;, ...)
popen_kwargs = {}

    def proc(*args: str, **popen_kwargs: Any) -&gt; tuple[int, str, str]:
        args = (sys.executable, &quot;-m&quot;, &quot;scrapy.cmdline&quot;, *args)
        try:
            p = subprocess.run(
                args,
                check=False,
                capture_output=True,
                encoding=&quot;utf-8&quot;,
                timeout=15,
                env=get_testenv(),
                **popen_kwargs,
            )
        except subprocess.TimeoutExpired:
&gt;           pytest.fail(&quot;Command took too much time to complete&quot;)
E           Failed: Command took too much time to complete

tests/utils/cmdline.py:36: Failed</pre>

tests.home-assistant-components.renault
<pre>
config_entry = &lt;ConfigEntry entry_id=123456 version=1 domain=renault title=Mock Title state=ConfigEntryState.LOADED unique_id=account_id_1&gt;
data       = {&lt;RenaultServiceArgument.VEHICLE: &#x27;vehicle&#x27;&gt;: &#x27;a0bde9f8375aada47f3da19044559a99&#x27;}
hass       = &lt;HomeAssistant RUNNING&gt;
mock_action = &lt;AsyncMock name=&#x27;set_ac_stop&#x27; id=&#x27;140737109483472&#x27;&gt;

tests/components/renault/test_services.py:482: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded renault from homeassistant.components.renault
INFO:homeassistant.setup:Setting up renault
WARNING:homeassistant.components.renault.renault_hub:Ignoring vehicle with missing details: VYSP0100875XXXXXX
------------------------------ Captured log call -------------------------------
2026-11-05 02:36:17.256 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded renault from homeassistant.components.renault
2026-11-05 02:36:17.259 INFO     MainThread homeassistant.setup:setup.py:393 Setting up renault
2026-11-05 02:36:17.261 WARNING  MainThread homeassistant.components.renault.renault_hub:renault_hub.py:59 Ignoring vehicle with missing details: VYSP0100875XXXXXX
--------------------------- snapshot report summary ----------------------------
396 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/renault/test_services.py::test_service_exception[zoe_40] - AssertionError: Regex pattern did not match.
======================== 1 failed, 118 passed in 25.94s ========================</pre>
