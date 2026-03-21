From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xonsh: clean up disabled tests
Date: Sat, 21 Mar 2026 14:21:23 +0000
Message-ID: <499853.c4103435570@nixpkgs.nixlore.dev>
In-Reply-To: <499853@nixpkgs.nixlore.dev>
References: <499853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499853#issuecomment-4103435570
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499853`
Commit: [`89acd92672299d1c707dab9ff4473d8bcd927e00`](https://github.com/NixOS/nixpkgs/commit/89acd92672299d1c707dab9ff4473d8bcd927e00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89acd92672299d1c707dab9ff4473d8bcd927e00..pull/499853/head))
Merge: [`161a08b9d91f708da3ea2a96419758309c74a63d`](https://github.com/NixOS/nixpkgs/commit/161a08b9d91f708da3ea2a96419758309c74a63d)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23381454432

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.xonsh
- python313Packages.xonsh.dist
- python314Packages.xonsh
- python314Packages.xonsh.dist
- xonsh

---

Error logs: `x86_64-linux`

python313Packages.xonsh
<pre>
tests/test_environ.py::test_env_deprecated
  /build/source/xonsh/environ.py:2396: DeprecationWarning: env: Setting deprecated env variable &#x27;AUTO_SUGGEST&#x27;. Replace it to &#x27;XONSH_PROMPT_AUTO_SUGGEST&#x27;.
    self._set_item(key, val)

tests/test_tools.py::test_is_tok_color_dict[val1-False]
tests/test_tools.py::test_is_tok_color_dict[val2-False]
  /build/source/tests/test_tools.py:2050: RuntimeWarning: &quot;1&quot; is not a valid Token.
    assert is_tok_color_dict(val) == exp

tests/test_tools.py::test_is_tok_color_dict[val3-False]
  /build/source/tests/test_tools.py:2050: RuntimeWarning: &quot;{Token.Literal.String: &#x27;123&#x27;}&quot; contains an invalid style.
    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/prompt/test_vc.py::test_vc_get_branch[hg] - AssertionError: assert None in {&#x27;default&#x27;}
= 1 failed, 5072 passed, 35 skipped, 114 deselected, 17 xfailed, 22 warnings in 94.16s (0:01:34) =
Exception ignored in: &lt;_io.BufferedWriter name=15&gt;
OSError: [Errno 9] Bad file descriptor</pre>

python314Packages.xonsh
<pre>
tests/test_environ.py::test_env_deprecated
  /build/source/xonsh/environ.py:2396: DeprecationWarning: env: Setting deprecated env variable &#x27;AUTO_SUGGEST&#x27;. Replace it to &#x27;XONSH_PROMPT_AUTO_SUGGEST&#x27;.
    self._set_item(key, val)

tests/test_tools.py::test_is_tok_color_dict[val1-False]
tests/test_tools.py::test_is_tok_color_dict[val2-False]
  /build/source/tests/test_tools.py:2050: RuntimeWarning: &quot;1&quot; is not a valid Token.
    assert is_tok_color_dict(val) == exp

tests/test_tools.py::test_is_tok_color_dict[val3-False]
  /build/source/tests/test_tools.py:2050: RuntimeWarning: &quot;{Token.Literal.String: &#x27;123&#x27;}&quot; contains an invalid style.
    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/prompt/test_vc.py::test_vc_get_branch[hg] - AssertionError: assert None in {&#x27;default&#x27;}
= 1 failed, 5072 passed, 35 skipped, 114 deselected, 17 xfailed, 23 warnings in 99.64s (0:01:39) =
Exception ignored while finalizing file &lt;_io.BufferedWriter name=16&gt;:
OSError: [Errno 9] Bad file descriptor</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.xonsh
- python314Packages.xonsh.dist

  :white_check_mark: 3 packages built:

- python313Packages.xonsh
- python313Packages.xonsh.dist
- xonsh

---

Error logs: `aarch64-linux`

python314Packages.xonsh
<pre>tests/test_environ.py::test_env_deprecated
  /build/source/xonsh/environ.py:2396: DeprecationWarning: env: Setting deprecated env variable &#x27;AUTO_SUGGEST&#x27;. Replace it to &#x27;XONSH_PROMPT_AUTO_SUGGEST&#x27;.
    self._set_item(key, val)

tests/test_tools.py::test_is_tok_color_dict[val1-False]
tests/test_tools.py::test_is_tok_color_dict[val2-False]
  /build/source/tests/test_tools.py:2050: RuntimeWarning: &quot;1&quot; is not a valid Token.
    assert is_tok_color_dict(val) == exp

tests/test_tools.py::test_is_tok_color_dict[val3-False]
  /build/source/tests/test_tools.py:2050: RuntimeWarning: &quot;{Token.Literal.String: &#x27;123&#x27;}&quot; contains an invalid style.
    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/prompt/test_vc.py::test_vc_get_branch[hg] - AssertionError: assert None in {&#x27;default&#x27;}
FAILED tests/test_integrations.py::test_catching_exit_signal - assert 0 &gt; 0
= 2 failed, 5071 passed, 35 skipped, 114 deselected, 17 xfailed, 22 warnings in 73.74s (0:01:13) =
Exception ignored while finalizing file &lt;_io.BufferedWriter name=16&gt;:
OSError: [Errno 9] Bad file descriptor</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- python313Packages.xonsh
- python313Packages.xonsh.dist
- python314Packages.xonsh
- python314Packages.xonsh.dist
- xonsh

---

Error logs: `x86_64-darwin`

python313Packages.xonsh
<pre>    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/completers/test_command_completers.py::test_complete_command - AssertionError: assert &#x27;grep&#x27; in set()
FAILED tests/completers/test_command_completers.py::test_skipper_command - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/procs/test_specs.py::test_spec_decorator_alias_output_format - AssertionError: assert [] == [&#x27;1&#x27;, &#x27;2&#x27;, &#x27;3&#x27;]
FAILED tests/procs/test_specs.py::test_on_command_not_found_replacement - AssertionError: assert &#x27;&#x27; == &#x27;replaced&#x27;
FAILED tests/prompt/test_vc.py::test_vc_get_branch[git] - AssertionError: assert None in {&#x27;main&#x27;, &#x27;master&#x27;}
FAILED tests/prompt/test_vc.py::test_dirty_working_directory[git] - assert None
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[ls-0] - Failed: Token (Token.Name.Builtin, &#x27;ls&#x27;) missing: [(Token.Text.Whitespace, ...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-0] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-2] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Name.Builtin, &#x27;...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[macro-1] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/test_commands_cache.py::Test_is_only_functional_alias::test_bash_and_is_alias_is_only_functional_alias - AssertionError: assert True is False
FAILED tests/test_man.py::test_man_completion[yes-exp0] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
FAILED tests/test_man.py::test_man_completion[man-exp1] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
= 13 failed, 5053 passed, 42 skipped, 114 deselected, 17 xfailed, 22 warnings in 161.05s (0:02:41) =
Exception ignored in: &lt;_io.BufferedWriter name=14&gt;
OSError: [Errno 9] Bad file descriptor</pre>

python314Packages.xonsh
<pre>    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/completers/test_command_completers.py::test_complete_command - AssertionError: assert &#x27;grep&#x27; in set()
FAILED tests/completers/test_command_completers.py::test_skipper_command - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/procs/test_specs.py::test_spec_decorator_alias_output_format - AssertionError: assert [] == [&#x27;1&#x27;, &#x27;2&#x27;, &#x27;3&#x27;]
FAILED tests/procs/test_specs.py::test_on_command_not_found_replacement - AssertionError: assert &#x27;&#x27; == &#x27;replaced&#x27;
FAILED tests/prompt/test_vc.py::test_vc_get_branch[git] - AssertionError: assert None in {&#x27;main&#x27;, &#x27;master&#x27;}
FAILED tests/prompt/test_vc.py::test_dirty_working_directory[git] - assert None
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[ls-0] - Failed: Token (Token.Name.Builtin, &#x27;ls&#x27;) missing: [(Token.Text.Whitespace, ...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-0] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-2] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Name.Builtin, &#x27;...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[macro-1] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/test_commands_cache.py::Test_is_only_functional_alias::test_bash_and_is_alias_is_only_functional_alias - AssertionError: assert True is False
FAILED tests/test_man.py::test_man_completion[yes-exp0] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
FAILED tests/test_man.py::test_man_completion[man-exp1] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
= 13 failed, 5053 passed, 42 skipped, 114 deselected, 17 xfailed, 22 warnings in 168.64s (0:02:48) =
Exception ignored while finalizing file &lt;_io.BufferedWriter name=14&gt;:
OSError: [Errno 9] Bad file descriptor</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- python313Packages.xonsh
- python313Packages.xonsh.dist
- python314Packages.xonsh
- python314Packages.xonsh.dist
- xonsh

---

Error logs: `aarch64-darwin`

python313Packages.xonsh
<pre>    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/completers/test_command_completers.py::test_complete_command - AssertionError: assert &#x27;grep&#x27; in set()
FAILED tests/completers/test_command_completers.py::test_skipper_command - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x10...
FAILED tests/procs/test_specs.py::test_spec_decorator_alias_output_format - AssertionError: assert [] == [&#x27;1&#x27;, &#x27;2&#x27;, &#x27;3&#x27;]
FAILED tests/procs/test_specs.py::test_on_command_not_found_replacement - AssertionError: assert &#x27;&#x27; == &#x27;replaced&#x27;
FAILED tests/prompt/test_vc.py::test_vc_get_branch[git] - AssertionError: assert None in {&#x27;main&#x27;, &#x27;master&#x27;}
FAILED tests/prompt/test_vc.py::test_dirty_working_directory[git] - assert None
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[ls-0] - Failed: Token (Token.Name.Builtin, &#x27;ls&#x27;) missing: [(Token.Text.Whitespace, ...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-0] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-2] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Name.Builtin, &#x27;...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[macro-1] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/test_commands_cache.py::Test_is_only_functional_alias::test_bash_and_is_alias_is_only_functional_alias - AssertionError: assert True is False
FAILED tests/test_man.py::test_man_completion[yes-exp0] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
FAILED tests/test_man.py::test_man_completion[man-exp1] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
= 13 failed, 5053 passed, 42 skipped, 114 deselected, 17 xfailed, 22 warnings in 73.06s (0:01:13) =
Exception ignored in: &lt;_io.BufferedWriter name=14&gt;
OSError: [Errno 9] Bad file descriptor</pre>

python314Packages.xonsh
<pre>    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/completers/test_command_completers.py::test_complete_command - AssertionError: assert &#x27;grep&#x27; in set()
FAILED tests/completers/test_command_completers.py::test_skipper_command - AssertionError: assert &#x27;grep&#x27; in &lt;generator object complete_command at 0x11...
FAILED tests/procs/test_specs.py::test_spec_decorator_alias_output_format - AssertionError: assert [] == [&#x27;1&#x27;, &#x27;2&#x27;, &#x27;3&#x27;]
FAILED tests/procs/test_specs.py::test_on_command_not_found_replacement - AssertionError: assert &#x27;&#x27; == &#x27;replaced&#x27;
FAILED tests/prompt/test_vc.py::test_vc_get_branch[git] - AssertionError: assert None in {&#x27;main&#x27;, &#x27;master&#x27;}
FAILED tests/prompt/test_vc.py::test_dirty_working_directory[git] - assert None
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[ls-0] - Failed: Token (Token.Name.Builtin, &#x27;ls&#x27;) missing: [(Token.Text.Whitespace, ...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-0] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[nested-2] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Name.Builtin, &#x27;...
FAILED tests/shell/test_ptk_highlight.py::test_xonsh_lexer_no_win[macro-1] - Failed: Token (Token.Name.Builtin, &#x27;echo&#x27;) missing: [(Token.Text.Whitespace...
FAILED tests/test_commands_cache.py::Test_is_only_functional_alias::test_bash_and_is_alias_is_only_functional_alias - AssertionError: assert True is False
FAILED tests/test_man.py::test_man_completion[yes-exp0] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
FAILED tests/test_man.py::test_man_completion[man-exp1] - PermissionError: [Errno 1] Operation not permitted: &#x27;man&#x27;
= 13 failed, 5053 passed, 42 skipped, 114 deselected, 17 xfailed, 23 warnings in 78.51s (0:01:18) =
Exception ignored while finalizing file &lt;_io.BufferedWriter name=14&gt;:
OSError: [Errno 9] Bad file descriptor</pre>
