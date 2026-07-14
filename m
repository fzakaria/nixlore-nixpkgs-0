From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.8.0 -> 4.8.1
Date: Tue, 14 Jul 2026 14:59:13 +0000
Message-ID: <541676.c4970648331@nixpkgs.nixlore.dev>
In-Reply-To: <541676@nixpkgs.nixlore.dev>
References: <541676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541676#issuecomment-4970648331
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541676`
Commit: `aa0354f232f7e742fe6dfb0c9786b8392f63aced`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- bambuddy
- mise
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.pykrige
- python313Packages.pyvista
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.pykrige
- python314Packages.pyvista

  :white_check_mark: 44 packages built:

- ark-pixel-font
- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- connect-box
- direnv
- fish
- fish-lsp
- fishMinimal
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- ghcherry
- ha-mcp
- kitty
- mcp-nixos
- music-assistant
- oh-my-fish
- oterm
- past-time
- prefect (python314Packages.prefect)
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.fastmcp
- python313Packages.prefect
- python313Packages.pylitterbot
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.fastmcp
- python314Packages.pylitterbot
- swaynotificationcenter
- tests.home-assistant-components.litterrobot
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---
### `aarch64-darwin`

  :x: 30 packages failed to build:

- ark-pixel-font
- bambuddy
- connect-box
- fishPlugins.fishtape_3
- fishPlugins.pure
- ghcherry
- ha-mcp
- mcp-nixos
- oterm
- past-time
- prefect (python314Packages.prefect)
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.emmiai-noether
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emmiai-noether
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.gstools
- python314Packages.pykrige
- python314Packages.pylitterbot
- python314Packages.pyvista

  :white_check_mark: 22 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fishMinimal
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.humantime-fish
- fzf-git-sh
- kitty
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---

mise
<pre>test wildcard::tests::test_wildcard_match_exact ... ok
test wildcard::tests::test_wildcard_match_multiple_stars_backtracks ... ok
test wildcard::tests::test_wildcard_match_question ... ok
test wildcard::tests::test_wildcard_match_star ... ok

failures:

---- shims::tests::list_executables_in_dir_skips_non_utf8_names stdout ----

thread &#x27;shims::tests::list_executables_in_dir_skips_non_utf8_names&#x27; (27221) panicked at src/shims.rs:730:34:
called `Result::unwrap()` on an `Err` value: Os { code: 84, kind: Uncategorized, message: &quot;Invalid or incomplete multibyte or wide character&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    shims::tests::list_executables_in_dir_skips_non_utf8_names

test result: FAILED. 1625 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 2.88s

error: test failed, to rerun pass `--bin mise`</pre>

---

Error logs: `aarch64-darwin`

fishPlugins.fishtape_3
<pre>	called on line 18 of file /nix/var/nix/builds/nix-5414-3108702743/source/tests/tap.fish

not ok 30 tap
  ---
    operator: =
    expected:
    actual: &#x27;# pass 5&#x27;
    at: /nix/var/nix/builds/nix-5414-3108702743/source/tests/tap.fish:18
  ...
not ok 31 tap
  ---
    operator: =
    expected: &#x27;# fail 1&#x27;
    actual: &#x27;&#x27;
    at: /nix/var/nix/builds/nix-5414-3108702743/source/tests/tap.fish:19
  ...

1..31
# pass 21
# fail 10</pre>

python313Packages.cyclopts
<pre>FAILED tests/completion/test_behavior.py::test_behavior[zsh-help-at-root] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-equals-form-option-value] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-help-at-nested-depth] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-multi-positional-third] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-iterable-positional-rest] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_whitespace - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_single_quote - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_backtick - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_dollar - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_value_after_keyword_option - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_space_form_value_completion - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_partial - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_path_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_value_option_repeatable_space_form - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_collection_option_repeats - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_multiple_iterable_positionals_emit_one_rest_spec - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_naked_tab_at_no_arg_subcommand_offers_help - pexpect.exceptions.TIMEOUT: Timeout exceeded.
==== 29 failed, 2495 passed, 6 skipped, 17 deselected in 738.91s (0:12:18) =====</pre>

python314Packages.cyclopts
<pre>FAILED tests/completion/test_behavior.py::test_behavior[zsh-help-at-root] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-equals-form-option-value] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-help-at-nested-depth] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-multi-positional-third] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-iterable-positional-rest] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_whitespace - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_single_quote - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_backtick - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_with_dollar - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_choice_value_after_keyword_option - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_space_form_value_completion - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_value_completion_partial - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_default_eq_form_path_completion_via_prepass - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_value_option_repeatable_space_form - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_collection_option_repeats - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_multiple_iterable_positionals_emit_one_rest_spec - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_naked_tab_at_no_arg_subcommand_offers_help - pexpect.exceptions.TIMEOUT: Timeout exceeded.
==== 29 failed, 2496 passed, 5 skipped, 17 deselected in 724.52s (0:12:04) =====</pre>
