From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.5.3 -> 5.6.0
Date: Thu, 03 Dec 2026 09:29:26 +0000
Message-ID: <596495.c7373742358@nixpkgs.nixlore.dev>
In-Reply-To: <596495@nixpkgs.nixlore.dev>
References: <596495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596495#issuecomment-7373742358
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

  ❌ 34 packages failed to build:

- ark-pixel-font
- connect-box
- ghcherry
- ha-mcp
- bambuddy
- mcp-clickhouse
- mcp-nixos
- past-time
- pdf-mcp
- powerview
- hindsight-api-slim
- prefect
- python313Packages.cyclopts
- python313Packages.connect-box3
- python313Packages.emerge
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.emmiai-noether
- python313Packages.ha-mcp
- python313Packages.prefect
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python313Packages.pykrige
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.emerge
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.gstools
- python314Packages.pyvista
- python314Packages.pykrige

---

python313Packages.cyclopts
<pre>
    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

tests/test_parse_mode_fuzz.py:362
  /nix/var/nix/builds/nix-57277-1289552915/source/tests/test_parse_mode_fuzz.py:362: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(600)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
24 snapshots passed.
=========================== short test summary info ============================
FAILED tests/completion/test_dynamic.py::test_e2e_option_value[fish] - AssertionError: assert [] == [&#x27;alice&#x27;, &#x27;bob&#x27;, &#x27;carol&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_option_value_prefix[fish] - AssertionError: assert [] == [&#x27;alice&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_descriptions[fish] - AssertionError: assert [] == [&#x27;dev&#x27;, &#x27;prod&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_subcommand_named_like_path_executable[fish] - AssertionError: assert [] == [&#x27;alice&#x27;, &#x27;bob&#x27;, &#x27;carol&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_eq_form_option_value[fish] - AssertionError: assert [] == [&#x27;alice&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_dependent_completion[fish] - AssertionError: assert [] == [&#x27;wa-1&#x27;, &#x27;wa-2&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_wire_protocol_forward_compat[fish] - AssertionError: assert [] == [&#x27;real&#x27;, &#x27;val&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_default_completer_positional_with_subcommands[fish] - AssertionError: assert [&#x27;status&#x27;] == [&#x27;api&#x27;, &#x27;status&#x27;, &#x27;web&#x27;]
= 8 failed, 4412 passed, 154 skipped, 26 deselected, 2 warnings in 81.78s (0:01:21) =</pre>

python314Packages.cyclopts
<pre>
    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

tests/test_parse_mode_fuzz.py:362
  /nix/var/nix/builds/nix-57277-1289552716/source/tests/test_parse_mode_fuzz.py:362: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(600)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
--------------------------- snapshot report summary ----------------------------
24 snapshots passed.
=========================== short test summary info ============================
FAILED tests/completion/test_dynamic.py::test_e2e_option_value[fish] - AssertionError: assert [] == [&#x27;alice&#x27;, &#x27;bob&#x27;, &#x27;carol&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_option_value_prefix[fish] - AssertionError: assert [] == [&#x27;alice&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_descriptions[fish] - AssertionError: assert [] == [&#x27;dev&#x27;, &#x27;prod&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_subcommand_named_like_path_executable[fish] - AssertionError: assert [] == [&#x27;alice&#x27;, &#x27;bob&#x27;, &#x27;carol&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_eq_form_option_value[fish] - AssertionError: assert [] == [&#x27;alice&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_dependent_completion[fish] - AssertionError: assert [] == [&#x27;wa-1&#x27;, &#x27;wa-2&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_wire_protocol_forward_compat[fish] - AssertionError: assert [] == [&#x27;real&#x27;, &#x27;val&#x27;]
FAILED tests/completion/test_dynamic.py::test_e2e_default_completer_positional_with_subcommands[fish] - AssertionError: assert [&#x27;status&#x27;] == [&#x27;api&#x27;, &#x27;status&#x27;, &#x27;web&#x27;]
= 8 failed, 4413 passed, 153 skipped, 26 deselected, 2 warnings in 83.47s (0:01:23) =</pre>
