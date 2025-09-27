From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.0.6 -> 4.0.8
Date: Sat, 27 Sep 2025 13:20:25 +0000
Message-ID: <443977.c3341706236@nixpkgs.nixlore.dev>
In-Reply-To: <443977@nixpkgs.nixlore.dev>
References: <443977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443977#issuecomment-3341706236
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443977`
Commit: [`6c5f5fe19a7442adcdf49a6431282c2e42e44eb0`](https://github.com/NixOS/nixpkgs/commit/6c5f5fe19a7442adcdf49a6431282c2e42e44eb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c5f5fe19a7442adcdf49a6431282c2e42e44eb0..pull/443977/head))
Merge: [`3b2b417c9dca967d9b9507f88ba08bfba53b5452`](https://github.com/NixOS/nixpkgs/commit/3b2b417c9dca967d9b9507f88ba08bfba53b5452)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18060134327

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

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

  :white_check_mark: 29 packages built:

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
### `x86_64-darwin` (sandbox = true)

  :x: 26 packages failed to build:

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
- tests.writers.bin.fish
- tests.writers.simple.fish

  :white_check_mark: 2 packages built:

- fishMinimal
- fishMinimal.doc

---

Error logs: `x86_64-darwin`

fish
<pre>        125 - tmux-autosuggestion.fish (Skipped)
        126 - tmux-bind.fish (Skipped)
        127 - tmux-bind2.fish (Skipped)
        128 - tmux-commandline.fish (Skipped)
        129 - tmux-complete.fish (Skipped)
        130 - tmux-complete2.fish (Skipped)
        131 - tmux-history-search.fish (Skipped)
        132 - tmux-job.fish (Skipped)
        133 - tmux-multiline-prompt.fish (Skipped)
        134 - tmux-prompt.fish (Skipped)
        135 - tmux-signal.fish (Skipped)
        136 - tmux-transient.fish (Skipped)
        137 - tmux-vi-key-bindings.fish (Skipped)

The following tests FAILED:
        181 - cargo-test (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/fish_run_tests /tmp/nix-build-fish-4.0.8.drv-0/source/build/CMakeFiles/fish_run_tests
cd /tmp/nix-build-fish-4.0.8.drv-0/source/build &amp;&amp; env FISH_FORCE_COLOR=1 FISH_SOURCE_DIR=/tmp/nix-build-fish-4.0.8.drv-0/source /nix/store/nwwacfh91ycnsipg1fm5rb1l0dpy66rn-cmake-3.31.7/bin/ctest --force-new-ctest-process --output-on-failure --progress
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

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
/nix/build/nix-4956-3271804576/source/tests/uninstaller/erases_bindings_and_vars.fish (line 1):
_fzf_uninstall &gt;/dev/null
^~~~~~~~~~~~~^
warning: notify_register_file_descriptor() failed with status 1000000.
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

test result: FAILED. 225 passed; 12 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.28s

error: test failed, to rerun pass `--bin mise`</pre>
