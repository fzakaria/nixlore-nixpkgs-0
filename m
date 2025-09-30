From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.1.0 -> 4.1.1
Date: Tue, 30 Sep 2025 21:14:07 +0000
Message-ID: <447575.c3353828384@nixpkgs.nixlore.dev>
In-Reply-To: <447575@nixpkgs.nixlore.dev>
References: <447575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447575#issuecomment-3353828384
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447575 --additional-package fish.tests`
Commit: `31226e56293b90961e0286cabc1976623dcb1985`

---
### `x86_64-linux`

  :white_check_mark: 31 packages built:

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
- fish.doc
- fish.tests.fishConfig
- fish.tests.nixos
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `aarch64-linux`

  :white_check_mark: 31 packages built:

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
- fish.doc
- fish.tests.fishConfig
- fish.tests.nixos
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- fish.tests.fishConfig
- fishPlugins.fzf-fish
- mise

  :white_check_mark: 26 packages built:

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
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.humantime-fish
- fishPlugins.pure
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `aarch64-darwin`

fishPlugins.fzf-fish
<pre>warning: Universal variable notifications may not be received.
ok 17 outputs only pids
fish: Unknown command: _fzf_uninstall
/nix/var/nix/builds/nix-29679-2791356126/source/tests/uninstaller/erases_bindings_and_vars.fish (line 1):
_fzf_uninstall &gt;/dev/null
^~~~~~~~~~~~~^
warning: notify_register_file_descriptor() failed with status 9.
warning: Universal variable notifications may not be received.
ok 18 erases all fzf key bindings
ok 19 erases _fzf_search_vars_command
warning: notify_register_file_descriptor() failed with status 9.
warning: Universal variable notifications may not be received.
ok 20 doesn&#x27;t clobber SHELL
ok 21 doesn&#x27;t clobber FZF_DEFAULT_OPTS

1..21
# pass 20
# fail 1

Script done, output file is /dev/null</pre>

mise
<pre>Once instance has previously been poisoned

failures:
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_with_cache
    task::task_file_providers::remote_task_http::tests::test_http_remote_task_get_local_path_without_cache
    task::task_script_parser::tests::test_task_nested_template
    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_empty_help
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::tests::test_from_path
    task::tests::test_from_path_toml_headers
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 258 passed; 12 failed; 0 ignored; 0 measured; 1 filtered out; finished in 1.04s

error: test failed, to rerun pass `--bin mise`</pre>
