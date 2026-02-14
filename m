From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.graphemeu: init at 0.10.0, python3Packages.grapheme: remove
Date: Sat, 14 Feb 2026 13:16:45 +0000
Message-ID: <473415.c3901903382@nixpkgs.nixlore.dev>
In-Reply-To: <473415@nixpkgs.nixlore.dev>
References: <473415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473415#issuecomment-3901903382
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473415`
Commit: [`fb9b77ca61e5dfffeb62403a01784fd9c25700e1`](https://github.com/NixOS/nixpkgs/commit/fb9b77ca61e5dfffeb62403a01784fd9c25700e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb9b77ca61e5dfffeb62403a01784fd9c25700e1..pull/473415/head))
Merge: [`e67b4a9f864ee4756e95926e8a70de30a24c09a8`](https://github.com/NixOS/nixpkgs/commit/e67b4a9f864ee4756e95926e8a70de30a24c09a8)

Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/22017130561

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.mypyllant
- tests.home-assistant-component-tests.plaato

  :white_check_mark: 99 packages built:

- bikeshed
- bikeshed.dist
- forbidden
- forbidden.dist
- ghost
- ghost.dist
- ghunt
- ghunt.dist
- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- maigret
- maigret.dist
- mastodon-archive
- mastodon-archive.dist
- prowler
- prowler.dist
- python-matter-server
- python-matter-server.dist
- python313Packages.alive-progress
- python313Packages.alive-progress.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.graphemeu
- python313Packages.graphemeu.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mastodon-py
- python313Packages.mastodon-py.dist
- python313Packages.pex-entysec
- python313Packages.pex-entysec.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python314Packages.alive-progress
- python314Packages.alive-progress.dist
- python314Packages.graphemeu
- python314Packages.graphemeu.dist
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-clusters.dist
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-core.dist
- python314Packages.home-assistant-chip-wheels
- python314Packages.mastodon-py
- python314Packages.mastodon-py.dist
- python314Packages.pex-entysec
- python314Packages.pex-entysec.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- retool
- retool.dist
- subprober
- subprober.dist
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.mastodon
- tests.home-assistant-component-tests.matter
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yale
- tests.home-assistant-component-tests.yolink
- world-serpant-search
- world-serpant-search.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.mypyllant
<pre>ERROR tests/test_services.py::test_service_generate_test_data[test_data17] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data5] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data5] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data10] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data0] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data11] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data6] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data11] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data15] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data12] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data7] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data12] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data16] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data13] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data17] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data14] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data8] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data9] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data10] - KeyError: &#x27;conditions&#x27;
================= 301 passed, 14 skipped, 36 errors in 42.39s ==================</pre>

tests.home-assistant-component-tests.plaato
<pre>    self.proc._pipe_connection_lost(self.fd, exc)
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 227, in _pipe_connection_lost
    self._try_finish()
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 273, in _try_finish
    self._call(self._call_connection_lost, None)
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 223, in _call
    self._loop.call_soon(cb, *data)
Traceback (most recent call last):
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/events.py&quot;, line 89, in _run
    self._context.run(self._callback, *self._args)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/asyncio/base_subprocess.py&quot;, line 282, in _call_connection_lost
    waiter.set_result(self._returncode)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
asyncio.exceptions.InvalidStateError: invalid state
--------------------------- snapshot report summary ----------------------------
28 snapshots passed.
=========================== short test summary info ============================
ERROR tests/components/plaato/test_config_flow.py::test_show_config_form_validate_webhook_not_connected - asyncio.exceptions.InvalidStateError: invalid state
========================= 13 passed, 1 error in 5.11s ==========================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.mypyllant

  :white_check_mark: 100 packages built:

- bikeshed
- bikeshed.dist
- forbidden
- forbidden.dist
- ghost
- ghost.dist
- ghunt
- ghunt.dist
- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- maigret
- maigret.dist
- mastodon-archive
- mastodon-archive.dist
- prowler
- prowler.dist
- python-matter-server
- python-matter-server.dist
- python313Packages.alive-progress
- python313Packages.alive-progress.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.graphemeu
- python313Packages.graphemeu.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mastodon-py
- python313Packages.mastodon-py.dist
- python313Packages.pex-entysec
- python313Packages.pex-entysec.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python314Packages.alive-progress
- python314Packages.alive-progress.dist
- python314Packages.graphemeu
- python314Packages.graphemeu.dist
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-clusters.dist
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-core.dist
- python314Packages.home-assistant-chip-wheels
- python314Packages.mastodon-py
- python314Packages.mastodon-py.dist
- python314Packages.pex-entysec
- python314Packages.pex-entysec.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- retool
- retool.dist
- subprober
- subprober.dist
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.mastodon
- tests.home-assistant-component-tests.matter
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yale
- tests.home-assistant-component-tests.yolink
- world-serpant-search
- world-serpant-search.dist

---

Error logs: `aarch64-linux`

home-assistant-custom-components.mypyllant
<pre>ERROR tests/test_services.py::test_service_generate_test_data[test_data14] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data5] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data10] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data3] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data8] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_generate_test_data[test_data15] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data13] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data4] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data14] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data9] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data17] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data5] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data15] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data10] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data6] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data16] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data11] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data7] - KeyError: &#x27;conditions&#x27;
ERROR tests/test_services.py::test_service_export[test_data12] - KeyError: &#x27;conditions&#x27;
================= 301 passed, 14 skipped, 36 errors in 18.74s ==================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- prowler
- prowler.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist

  :white_check_mark: 26 packages built:

- bikeshed
- bikeshed.dist
- forbidden
- forbidden.dist
- ghunt
- ghunt.dist
- mastodon-archive
- mastodon-archive.dist
- python313Packages.alive-progress
- python313Packages.alive-progress.dist
- python313Packages.graphemeu
- python313Packages.graphemeu.dist
- python313Packages.mastodon-py
- python313Packages.mastodon-py.dist
- python314Packages.alive-progress
- python314Packages.alive-progress.dist
- python314Packages.graphemeu
- python314Packages.graphemeu.dist
- python314Packages.mastodon-py
- python314Packages.mastodon-py.dist
- retool
- retool.dist
- subprober
- subprober.dist
- world-serpant-search
- world-serpant-search.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 32 packages built:

- bikeshed
- bikeshed.dist
- forbidden
- forbidden.dist
- ghunt
- ghunt.dist
- mastodon-archive
- mastodon-archive.dist
- prowler
- prowler.dist
- python313Packages.alive-progress
- python313Packages.alive-progress.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.graphemeu
- python313Packages.graphemeu.dist
- python313Packages.mastodon-py
- python313Packages.mastodon-py.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python314Packages.alive-progress
- python314Packages.alive-progress.dist
- python314Packages.graphemeu
- python314Packages.graphemeu.dist
- python314Packages.mastodon-py
- python314Packages.mastodon-py.dist
- retool
- retool.dist
- subprober
- subprober.dist
- world-serpant-search
- world-serpant-search.dist
