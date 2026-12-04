From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.5.3 -> 5.6.0
Date: Fri, 04 Dec 2026 03:50:53 +0000
Message-ID: <596495.c7400525660@nixpkgs.nixlore.dev>
In-Reply-To: <596495@nixpkgs.nixlore.dev>
References: <596495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596495#issuecomment-7400525660
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596495`
Commit: `602933fd1b5340743810233eb22168b183814155`

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp

  ✅ 31 packages built:

- ark-pixel-font
- connect-box
- ghcherry
- bambuddy
- mcp-clickhouse
- mcp-nixos
- past-time
- pdf-mcp
- hindsight-api-slim
- powerview
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.emerge
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.prefect
- python313Packages.emmiai-noether
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.gstools
- python313Packages.pykrige
- python314Packages.prefect
- python314Packages.pyvista
- python314Packages.pykrige

---

Error logs: `aarch64-darwin`

ha-mcp
<pre>SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:103: node not installed — install Node.js to run JS behaviour tests
SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:280: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:292: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:301: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:323: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:344: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:379: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:425: Linux-only branch
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:43: numpy not installed on this platform
FAILED tests/src/unit/policy/test_middleware.py::test_block_then_approve_returns_real_result[asyncio] - IndexError(&#x27;list index out of range&#x27;) [single exception in ExceptionGroup]
FAILED tests/src/unit/test_listen_sockets.py::test_port_in_use_is_reported_not_skipped - Failed: DID NOT RAISE OSError
FAILED tests/src/unit/test_listen_sockets.py::test_port_held_on_ipv6_only_keeps_the_ipv4_listener - assert [&lt;AddressFami...y.AF_INET: 2&gt;] == [&lt;AddressFamily.AF_INET: 2&gt;]
FAILED tests/src/unit/test_embedded_listen.py::test_busy_port_reads_as_a_startup_exit - AssertionError: assert &#x27;exited during startup&#x27; in &#x27;served on a busy port&#x27;
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 4 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
=========== 4 failed, 10019 passed, 106 skipped in 203.66s (0:03:23) ===========</pre>

python313Packages.ha-mcp
<pre>SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [9] tests/src/unit/test_rendered_scripts_parse.py:52: node not installed — install Node.js to run parse guard
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:280: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:292: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:301: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:323: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:344: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:379: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:425: Linux-only branch
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:43: numpy not installed on this platform
SKIPPED [15] tests/src/unit/test_settings_ui_i18n.py:576: translated-catalog completeness is verified by the post-merge locale-sync workflow — set LOCALE_COMPLETENESS_CHECKS=1 to run
FAILED tests/src/unit/test_embedded_listen.py::test_busy_port_reads_as_a_startup_exit - AssertionError: assert &#x27;exited during startup&#x27; in &#x27;served on a busy port&#x27;
FAILED tests/src/unit/test_listen_sockets.py::test_port_in_use_is_reported_not_skipped - Failed: DID NOT RAISE OSError
FAILED tests/src/unit/test_listen_sockets.py::test_port_held_on_ipv6_only_keeps_the_ipv4_listener - assert [&lt;AddressFami...y.AF_INET: 2&gt;] == [&lt;AddressFamily.AF_INET: 2&gt;]
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 3 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
=========== 3 failed, 11450 passed, 152 skipped in 324.38s (0:05:24) ===========</pre>

python314Packages.ha-mcp
<pre>SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:103: node not installed — install Node.js to run JS behaviour tests
SKIPPED [4] tests/src/unit/test_astro_setup_wizard_platforms.py:114: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:135: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_astro_setup_wizard_platforms.py:160: node not installed — install Node.js to run JS behaviour tests
SKIPPED [1] tests/src/unit/test_issue_intake.py:15: Node is unavailable for issue-intake regression tests
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:280: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:292: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:301: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:323: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:344: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:379: Linux-only branch
SKIPPED [1] tests/src/unit/test_kill_signal_diagnostics.py:425: Linux-only branch
SKIPPED [9] tests/src/unit/test_rendered_scripts_parse.py:52: node not installed — install Node.js to run parse guard
SKIPPED [1] tests/src/unit/test_numpy_version_constraint.py:43: numpy not installed on this platform
FAILED tests/src/unit/test_embedded_listen.py::test_busy_port_reads_as_a_startup_exit - AssertionError: assert &#x27;exited during startup&#x27; in &#x27;served on a busy port&#x27;
FAILED tests/src/unit/test_listen_sockets.py::test_port_in_use_is_reported_not_skipped - Failed: DID NOT RAISE OSError
FAILED tests/src/unit/test_listen_sockets.py::test_port_held_on_ipv6_only_keeps_the_ipv4_listener - assert [&lt;AddressFami...y.AF_INET: 2&gt;] == [&lt;AddressFamily.AF_INET: 2&gt;]
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 3 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
!!!!!!!!!!!! xdist.dsession.Interrupted: stopping after 3 failures !!!!!!!!!!!!!
=========== 3 failed, 10683 passed, 115 skipped in 189.50s (0:03:09) ===========</pre>
