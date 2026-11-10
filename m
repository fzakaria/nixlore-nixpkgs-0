From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dateparser: 1.4.3 -> 1.5.0
Date: Tue, 10 Nov 2026 00:10:36 +0000
Message-ID: <585640.c6754998452@nixpkgs.nixlore.dev>
In-Reply-To: <585640@nixpkgs.nixlore.dev>
References: <585640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585640#issuecomment-6754998452
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 585640`
Commit: `3883bb61cbbe8e3f7006c82567db874f5c047edd`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- weblate

  ❌ 1 package failed to build:

- tests.home-assistant-components.renault

  ✅ 70 packages built:

- csvs-to-sqlite
- home-assistant-cli
- aws-sam-cli
- krr
- gruut
- komikku
- hydrus
- parsedmarc
- cai
- prefect
- python313Packages.aio-georss-client
- python313Packages.dateparser
- python313Packages.asf-search
- python313Packages.aio-georss-gdacs
- python313Packages.georss-ign-sismologia-client
- python313Packages.htmldate
- python313Packages.lookyloo-models
- python313Packages.gruut
- python313Packages.maya
- python313Packages.playwrightcapture
- lacus
- python313Packages.prometheus-api-client
- python313Packages.prefect
- python313Packages.pylacus
- python313Packages.pylookyloo
- python313Packages.prometrix
- python313Packages.python-binance
- python313Packages.secure
- hindsight-api-slim
- python313Packages.trafilatura
- python313Packages.wikitextprocessor
- python313Packages.wiktextract
- python313Packages.renault-api
- python314Packages.aio-georss-client
- python314Packages.aio-georss-gdacs
- python314Packages.asf-search
- python314Packages.dateparser
- python314Packages.georss-ign-sismologia-client
- python313Packages.parsedmarc
- python314Packages.htmldate
- python314Packages.gruut
- python314Packages.lookyloo-models
- python314Packages.maya
- paperless-ngx
- python314Packages.lacuscore
- python314Packages.playwrightcapture
- python313Packages.uiprotect
- python314Packages.prometheus-api-client
- python314Packages.parsedmarc
- python313Packages.lacuscore
- python314Packages.python-binance
- python314Packages.pylacus
- python314Packages.pylookyloo
- python314Packages.secure
- python314Packages.renault-api
- python314Packages.trafilatura
- python314Packages.prefect
- python314Packages.prometrix
- python314Packages.uiprotect
- python314Packages.wikitextprocessor
- python314Packages.wiktextract
- python313Packages.wktutils
- python314Packages.wktutils
- timetagger_cli
- undertime
- unifi-protect-backup
- tests.home-assistant-components.gdacs
- tests.home-assistant-components.unifi_discovery
- tests.home-assistant-components.ign_sismologia
- tests.home-assistant-components.unifiprotect

---

tests.home-assistant-components.renault
<pre>
config_entry = &lt;ConfigEntry entry_id=123456 version=1 domain=renault title=Mock Title state=ConfigEntryState.LOADED unique_id=account_id_1&gt;
data       = {&lt;RenaultServiceArgument.VEHICLE: &#x27;vehicle&#x27;&gt;: &#x27;3c36062d3a3893d90ea36f24df387d4c&#x27;}
hass       = &lt;HomeAssistant RUNNING&gt;
mock_action = &lt;AsyncMock name=&#x27;set_ac_stop&#x27; id=&#x27;140737168581568&#x27;&gt;

tests/components/renault/test_services.py:482: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded renault from homeassistant.components.renault
INFO:homeassistant.setup:Setting up renault
WARNING:homeassistant.components.renault.renault_hub:Ignoring vehicle with missing details: VYSP0100875XXXXXX
------------------------------ Captured log call -------------------------------
2026-11-09 23:50:26.090 INFO     SyncWorker_0 homeassistant.loader:loader.py:801 Loaded renault from homeassistant.components.renault
2026-11-09 23:50:26.091 INFO     MainThread homeassistant.setup:setup.py:393 Setting up renault
2026-11-09 23:50:26.093 WARNING  MainThread homeassistant.components.renault.renault_hub:renault_hub.py:59 Ignoring vehicle with missing details: VYSP0100875XXXXXX
--------------------------- snapshot report summary ----------------------------
396 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/renault/test_services.py::test_service_exception[zoe_40] - AssertionError: Regex pattern did not match.
======================== 1 failed, 118 passed in 9.54s =========================</pre>
