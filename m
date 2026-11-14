From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.4.0 -> 5.4.2
Date: Sat, 14 Nov 2026 16:09:00 +0000
Message-ID: <587502.c6880368540@nixpkgs.nixlore.dev>
In-Reply-To: <587502@nixpkgs.nixlore.dev>
References: <587502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587502#issuecomment-6880368540
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587502`
Commit: `3f161d2953f8fd88f18f381e82093b76eb20bc9e`

---
### `x86_64-linux`

  ✅ 36 packages built:

- ark-pixel-font
- connect-box
- ghcherry
- bambuddy
- home-assistant-custom-components.ha_mcp_tools
- ha-mcp
- mcp-clickhouse
- past-time
- mcp-nixos
- prefect
- hindsight-api-slim
- python313Packages.connect-box3
- pdf-mcp
- music-assistant
- python313Packages.cyclopts
- python313Packages.emerge
- python313Packages.gstools
- powerview
- python313Packages.ha-mcp
- python313Packages.fast-simplification
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emerge
- python313Packages.pykrige
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.emmiai-noether
- python314Packages.ha-mcp
- python313Packages.emsutil
- python314Packages.prefect
- python314Packages.pyvista
- python314Packages.pykrige
- python313Packages.prefect
- python313Packages.emmiai-noether

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- ha-mcp

  ✅ 35 packages built:

- ark-pixel-font
- connect-box
- ghcherry
- bambuddy
- home-assistant-custom-components.ha_mcp_tools
- past-time
- mcp-clickhouse
- hindsight-api-slim
- mcp-nixos
- prefect
- python313Packages.connect-box3
- pdf-mcp
- python313Packages.emerge
- python313Packages.emsutil
- python313Packages.fast-simplification
- powerview
- python313Packages.gstools
- python313Packages.cyclopts
- python313Packages.prefect
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.ha-mcp
- python314Packages.prefect
- music-assistant
- python313Packages.ha-mcp
- python314Packages.pykrige
- python313Packages.pykrige
- python313Packages.emmiai-noether
- python314Packages.pyvista

---

ha-mcp
<pre>SKIPPED [430] tests/src/unit/_js_harness.py:90: node not installed — install Node.js to run JS behaviour tests
SKIPPED [3] tests/src/unit/test_astro_setup_wizard_platforms.py:70: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:92: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:103: node not installed — install Node.js to run JS behaviour tests
SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:35: NumPy version pin only applies to x86_64 platforms
SKIPPED [9] tests/src/unit/test_rendered_scripts_parse.py:52: node not installed — install Node.js to run parse guard
SKIPPED [15] tests/src/unit/test_settings_ui_i18n.py:576: translated-catalog completeness is verified by the post-merge locale-sync workflow — set LOCALE_COMPLETENESS_CHECKS=1 to run
SKIPPED [1] tests/src/unit/test_sidecar_pin_port.py:64: Windows-only SO_REUSEADDR hijack semantics
SKIPPED [1] tests/src/unit/test_slash_agent.py:43: Node is unavailable for slash-agent regression tests
SKIPPED [1] tests/src/unit/test_slash_agent.py:176: Node is unavailable for slash-agent failure-log test
SKIPPED [1] tests/src/unit/test_translate_locales.py:796: translated-catalog completeness is verified by the post-merge locale-sync workflow — set LOCALE_COMPLETENESS_CHECKS=1 to run
SKIPPED [1] tests/src/unit/test_ui_panel.py:544: node is not available
SKIPPED [1] tests/src/unit/test_webhook_proxy_sync.py:440: committed-tree drift guards apply only at promote/reset sync points (WEBHOOK_PROXY_TREES_SYNCED=1); the dev flavor intentionally runs ahead of stable between promotes
SKIPPED [1] tests/src/unit/test_webhook_proxy_sync.py:454: committed-tree drift guards apply only at promote/reset sync points (WEBHOOK_PROXY_TREES_SYNCED=1); the dev flavor intentionally runs ahead of stable between promotes
FAILED tests/src/unit/test_websocket_late_release.py::test_background_release_collects_outcome[send_closed-late_ack] - assert not [&lt;LogRecord: asyncio, 40, /nix/store/9zyabiswyisqky2gd1d3z1ig5rm...
=========== 1 failed, 16615 passed, 474 skipped in 167.77s (0:02:47) ===========</pre>
