From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.eternalegypt: 0.0.16 -> 0.0.17
Date: Tue, 09 Sep 2025 18:02:09 +0000
Message-ID: <441528.c3271752159@nixpkgs.nixlore.dev>
In-Reply-To: <441528@nixpkgs.nixlore.dev>
References: <441528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441528#issuecomment-3271752159
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441528`
Commit: `eed9d67bd1fe058bd0264c6969a164a4d22394df`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.netgear_lte

  :white_check_mark: 4 packages built:

- python312Packages.eternalegypt
- python312Packages.eternalegypt.dist
- python313Packages.eternalegypt
- python313Packages.eternalegypt.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.netgear_lte
<pre>&gt;       assert result[&quot;errors&quot;][&quot;base&quot;] == &quot;unknown&quot;
E       AssertionError: assert &#x27;cannot_connect&#x27; == &#x27;unknown&#x27;
E
E         - unknown
E         + cannot_connect

hass       = &lt;HomeAssistant RUNNING&gt;
result     = {&#x27;data_schema&#x27;: &lt;Schema({&#x27;host&#x27;: &lt;class &#x27;str&#x27;&gt;, &#x27;password&#x27;: &lt;class &#x27;str&#x27;&gt;}, extra=PREVENT_EXTRA, required=False) objec..., &#x27;description_placeholders&#x27;: None, &#x27;errors&#x27;: {&#x27;base&#x27;: &#x27;cannot_connect&#x27;}, &#x27;flow_id&#x27;: &#x27;01K4QSV84R733MM2SGV7Q8VNP2&#x27;, ...}
unknown    = None

tests/components/netgear_lte/test_config_flow.py:82: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:homeassistant.loader:Loaded netgear_lte from homeassistant.components.netgear_lte
------------------------------ Captured log call -------------------------------
2025-09-09 17:54:43.481 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded netgear_lte from homeassistant.components.netgear_lte
--------------------------- snapshot report summary ----------------------------
17 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/netgear_lte/test_config_flow.py::test_flow_user_unknown_error - AssertionError: assert &#x27;cannot_connect&#x27; == &#x27;unknown&#x27;
========================= 1 failed, 11 passed in 0.76s =========================</pre>
