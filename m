From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pip-tools: 7.5.1-unstable-2025-11-08 -> 7.5.2
Date: Wed, 07 Jan 2026 09:04:42 +0000
Message-ID: <477291.c3717923079@nixpkgs.nixlore.dev>
In-Reply-To: <477291@nixpkgs.nixlore.dev>
References: <477291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477291#issuecomment-3717923079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477291`
Commit: `b717bc90ccfb904947d09b16e44cc442d916b476`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.cloud

  :white_check_mark: 72 packages built:

- home-assistant
- home-assistant-component-tests.alexa
- home-assistant-component-tests.august
- home-assistant-component-tests.automation
- home-assistant-component-tests.cast
- home-assistant-component-tests.default_config
- home-assistant-component-tests.google_assistant
- home-assistant-component-tests.http
- home-assistant-component-tests.loqed
- home-assistant-component-tests.matter
- home-assistant-component-tests.miele
- home-assistant-component-tests.mobile_app
- home-assistant-component-tests.netatmo
- home-assistant-component-tests.onedrive
- home-assistant-component-tests.overseerr
- home-assistant-component-tests.owntracks
- home-assistant-component-tests.plaato
- home-assistant-component-tests.rachio
- home-assistant-component-tests.recovery_mode
- home-assistant-component-tests.script
- home-assistant-component-tests.toon
- home-assistant-component-tests.withings
- home-assistant-component-tests.yale
- home-assistant-component-tests.yolink
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- python-matter-server
- python-matter-server.dist
- python313Packages.databackend
- python313Packages.databackend.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pip-tools
- python313Packages.pip-tools.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python313Packages.sphinx-markdown-builder
- python313Packages.sphinx-markdown-builder.dist
- python314Packages.databackend
- python314Packages.databackend.dist
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-clusters.dist
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-core.dist
- python314Packages.home-assistant-chip-wheels
- python314Packages.pip-tools
- python314Packages.pip-tools.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- python314Packages.sphinx-markdown-builder
- python314Packages.sphinx-markdown-builder.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.cloud
<pre>    self.proc._pipe_connection_lost(self.fd, exc)
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 227, in _pipe_connection_lost
    self._try_finish()
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 273, in _try_finish
    self._call(self._call_connection_lost, None)
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 223, in _call
    self._loop.call_soon(cb, *data)
Traceback (most recent call last):
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/asyncio/events.py&quot;, line 89, in _run
    self._context.run(self._callback, *self._args)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 282, in _call_connection_lost
    waiter.set_result(self._returncode)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
asyncio.exceptions.InvalidStateError: invalid state
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/cloud/test_client.py::test_async_create_repair_issue_known[no_subscription] - asyncio.exceptions.InvalidStateError: invalid state
=================== 415 passed, 1 error in 79.42s (0:01:19) ====================</pre>
