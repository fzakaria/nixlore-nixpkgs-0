From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.rfc3161-client: fix build
Date: Thu, 05 Nov 2026 04:22:46 +0000
Message-ID: <583382.c6649613460@nixpkgs.nixlore.dev>
In-Reply-To: <583382@nixpkgs.nixlore.dev>
References: <583382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583382#issuecomment-6649613460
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

  ❌ 15 packages failed to build:

- lacus
- parsedmarc
- cai
- python313Packages.kagglehub
- python313Packages.parsedmarc
- python314Packages.kagglehub
- python313Packages.lacuscore
- python314Packages.lacuscore
- python314Packages.parsedmarc
- python313Packages.wktutils
- python314Packages.wktutils
- paperless-ngx
- tests.home-assistant-components.renault
- tandoor-recipes
- weblate

  ✅ 91 packages built:

- csvs-to-sqlite
- cewler
- aws-sam-cli
- humblebundle-downloader
- home-assistant-cli
- gruut
- komikku
- changedetection-io
- ggshield
- hydrus
- krr
- mealie
- heretic
- python313Packages.dateparser
- python313Packages.georss-ign-sismologia-client
- prefect
- python313Packages.aio-georss-client
- python313Packages.aio-georss-gdacs
- python313Packages.htmldate
- python313Packages.itemloaders
- python313Packages.extruct
- python313Packages.asf-search
- python313Packages.lookyloo-models
- python313Packages.maya
- python313Packages.kernels
- python313Packages.parsel
- python313Packages.playwrightcapture
- python313Packages.gruut
- python313Packages.prometrix
- python313Packages.pyfaup-rs
- python313Packages.pylacus
- python313Packages.pylookyloo
- python313Packages.prometheus-api-client
- python313Packages.model-signing
- python313Packages.pymisp
- python313Packages.renault-api
- python313Packages.rfc3161-client
- python313Packages.recipe-scrapers
- python313Packages.secure
- python313Packages.sigstore
- python313Packages.trafilatura
- python313Packages.scrapy
- python313Packages.w3lib
- python313Packages.uiprotect
- python313Packages.prefect
- python313Packages.wikitextprocessor
- python314Packages.aio-georss-client
- python314Packages.aio-georss-gdacs
- python314Packages.asf-search
- python314Packages.dateparser
- python314Packages.extruct
- python314Packages.georss-ign-sismologia-client
- python313Packages.wiktextract
- python313Packages.python-binance
- python314Packages.htmldate
- python314Packages.itemloaders
- python314Packages.kernels
- python314Packages.lookyloo-models
- python314Packages.maya
- python314Packages.model-signing
- python314Packages.gruut
- python314Packages.parsel
- python314Packages.playwrightcapture
- python314Packages.prometheus-api-client
- python314Packages.prometrix
- python314Packages.pyfaup-rs
- python314Packages.pylacus
- python314Packages.pylookyloo
- python314Packages.python-binance
- python314Packages.recipe-scrapers
- python314Packages.renault-api
- python314Packages.rfc3161-client
- python314Packages.pymisp
- python314Packages.secure
- python314Packages.sigstore
- python314Packages.scrapy
- python314Packages.w3lib
- python314Packages.uiprotect
- python314Packages.trafilatura
- python314Packages.wikitextprocessor
- python314Packages.wiktextract
- python314Packages.prefect
- python314Packages.heretic-llm
- python313Packages.heretic-llm
- timetagger_cli
- undertime
- unifi-protect-backup
- tests.home-assistant-components.gdacs
- tests.home-assistant-components.ign_sismologia
- tests.home-assistant-components.unifi_discovery
- tests.home-assistant-components.unifiprotect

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

tests.home-assistant-components.renault
<pre>
config_entry = &lt;ConfigEntry entry_id=123456 version=1 domain=renault title=Mock Title state=ConfigEntryState.LOADED unique_id=account_id_1&gt;
data       = {&lt;RenaultServiceArgument.VEHICLE: &#x27;vehicle&#x27;&gt;: &#x27;e94bd087a11faf3c9d5c2bb22c3ba26b&#x27;}
hass       = &lt;HomeAssistant RUNNING&gt;
mock_action = &lt;AsyncMock name=&#x27;set_ac_stop&#x27; id=&#x27;140737109512544&#x27;&gt;

tests/components/renault/test_services.py:482: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded renault from homeassistant.components.renault
INFO:homeassistant.setup:Setting up renault
WARNING:homeassistant.components.renault.renault_hub:Ignoring vehicle with missing details: VYSP0100875XXXXXX
------------------------------ Captured log call -------------------------------
2026-11-05 04:12:32.303 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded renault from homeassistant.components.renault
2026-11-05 04:12:32.304 INFO     MainThread homeassistant.setup:setup.py:393 Setting up renault
2026-11-05 04:12:32.306 WARNING  MainThread homeassistant.components.renault.renault_hub:renault_hub.py:59 Ignoring vehicle with missing details: VYSP0100875XXXXXX
--------------------------- snapshot report summary ----------------------------
396 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/renault/test_services.py::test_service_exception[zoe_40] - AssertionError: Regex pattern did not match.
======================== 1 failed, 118 passed in 14.74s ========================</pre>
