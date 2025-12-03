From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.holidays: 0.85 -> 0.86
Date: Wed, 03 Dec 2025 12:07:21 +0000
Message-ID: <467455.c3606548543@nixpkgs.nixlore.dev>
In-Reply-To: <467455@nixpkgs.nixlore.dev>
References: <467455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467455#issuecomment-3606548543
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467455`
Commit: `52b9b79b2882c2c5f786af67a2710d029ca3158d`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.holiday

  :white_check_mark: 23 packages built:

- arelle (python313Packages.arelle)
- arelle.dist (python313Packages.arelle.dist)
- arelle.doc (python313Packages.arelle.doc)
- calcure
- calcure.dist
- home-assistant-component-tests.workday
- python312Packages.arelle
- python312Packages.arelle-headless
- python312Packages.arelle-headless.dist
- python312Packages.arelle-headless.doc
- python312Packages.arelle.dist
- python312Packages.arelle.doc
- python312Packages.holidays
- python312Packages.holidays.dist
- python312Packages.prophet
- python312Packages.prophet.dist
- python313Packages.arelle-headless
- python313Packages.arelle-headless.dist
- python313Packages.arelle-headless.doc
- python313Packages.holidays
- python313Packages.holidays.dist
- python313Packages.prophet
- python313Packages.prophet.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.holiday
<pre>
config_entry = &lt;ConfigEntry entry_id=01KBJ15280CJX49HCQ8WCS1MF2 version=1 domain=holiday title=Sweden state=ConfigEntryState.LOADED unique_id=None&gt;
hass       = &lt;HomeAssistant RUNNING&gt;
result     = {&#x27;data_schema&#x27;: &lt;Schema({&#x27;categories&#x27;: &lt;homeassistant.helpers.selector.SelectSelector object at 0x7fffdbef7340&gt;}, extr...f0&gt;, &#x27;description_placeholders&#x27;: {&#x27;country&#x27;: &#x27;SE&#x27;}, &#x27;errors&#x27;: None, &#x27;flow_id&#x27;: &#x27;de0a59c661cac840e9eca7e0a9f7da54&#x27;, ...}

tests/components/holiday/test_config_flow.py:442: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded holiday from homeassistant.components.holiday
INFO:homeassistant.setup:Setting up holiday
------------------------------ Captured log call -------------------------------
2025-12-03 11:56:51.329 INFO     SyncWorker_0 homeassistant.loader:loader.py:777 Loaded holiday from homeassistant.components.holiday
2025-12-03 11:56:51.329 INFO     MainThread homeassistant.setup:setup.py:393 Setting up holiday
=========================== short test summary info ============================
FAILED tests/components/holiday/test_config_flow.py::test_form_no_subdivision - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.CRE...
FAILED tests/components/holiday/test_config_flow.py::test_form_translated_title - KeyError: &#x27;title&#x27;
FAILED tests/components/holiday/test_config_flow.py::test_single_combination_country_province - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
FAILED tests/components/holiday/test_config_flow.py::test_form_babel_unresolved_language - KeyError: &#x27;title&#x27;
FAILED tests/components/holiday/test_config_flow.py::test_form_babel_replace_dash_with_underscore - KeyError: &#x27;title&#x27;
FAILED tests/components/holiday/test_config_flow.py::test_options_abort_no_categories - AssertionError: assert &lt;FlowResultType.FORM: &#x27;form&#x27;&gt; is &lt;FlowResultType.ABO...
========================= 6 failed, 28 passed in 1.63s =========================</pre>
