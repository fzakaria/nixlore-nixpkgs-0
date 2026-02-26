From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prana-api-client: init at 0.12.0
Date: Thu, 26 Feb 2026 19:23:04 +0000
Message-ID: <494434.c3968707134@nixpkgs.nixlore.dev>
In-Reply-To: <494434@nixpkgs.nixlore.dev>
References: <494434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494434#issuecomment-3968707134
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494434`
Commit: [`86347dc201e188a2b25c1723a39dd607de7cb4c0`](https://github.com/NixOS/nixpkgs/commit/86347dc201e188a2b25c1723a39dd607de7cb4c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86347dc201e188a2b25c1723a39dd607de7cb4c0..pull/494434/head))
Merge: [`1430f43c69a31c989fa8b5ae2407240ecef221cf`](https://github.com/NixOS/nixpkgs/commit/1430f43c69a31c989fa8b5ae2407240ecef221cf)

Logs: https://github.com/JamieMagee/nixpkgs-review-gha/actions/runs/22457383588

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.prana

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-component-tests.prana
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/build/source/homeassistant/components/prana/switch.py&quot;, line 6, in &lt;module&gt;
    from aioesphomeapi import dataclass
ModuleNotFoundError: No module named &#x27;aioesphomeapi&#x27;
--------------------------- snapshot report summary ----------------------------
11 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/prana/test_init.py::test_async_setup_entry_and_unload_entry - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/prana/test_init.py::test_device_info_registered - assert None is not None
FAILED tests/components/prana/test_switch.py::test_switches - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[winter-_winter] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[heater-_heater] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto-_auto] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[bound-_bound] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto_plus-_auto_plus] - assert []
========================= 8 failed, 6 passed in 1.09s ==========================</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-component-tests.prana

  :white_check_mark: 4 packages built:

- python313Packages.prana-api-client
- python313Packages.prana-api-client.dist
- python314Packages.prana-api-client
- python314Packages.prana-api-client.dist

---

Error logs: `aarch64-linux`

tests.home-assistant-component-tests.prana
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/build/source/homeassistant/components/prana/switch.py&quot;, line 6, in &lt;module&gt;
    from aioesphomeapi import dataclass
ModuleNotFoundError: No module named &#x27;aioesphomeapi&#x27;
--------------------------- snapshot report summary ----------------------------
11 snapshots unused.

Re-run pytest with --snapshot-update to delete unused snapshots.
=========================== short test summary info ============================
FAILED tests/components/prana/test_init.py::test_async_setup_entry_and_unload_entry - AssertionError: assert &lt;ConfigEntryState.SETUP_ERROR: &#x27;setup_error&#x27;&gt; is &lt;Co...
FAILED tests/components/prana/test_init.py::test_device_info_registered - assert None is not None
FAILED tests/components/prana/test_switch.py::test_switches - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[winter-_winter] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[heater-_heater] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto-_auto] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[bound-_bound] - assert []
FAILED tests/components/prana/test_switch.py::test_switches_actions[auto_plus-_auto_plus] - assert []
========================= 8 failed, 6 passed in 0.90s ==========================</pre>
