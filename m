From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.2.1 -> 4.3.1
Date: Mon, 29 Dec 2025 13:03:02 +0000
Message-ID: <474847.c3696466052@nixpkgs.nixlore.dev>
In-Reply-To: <474847@nixpkgs.nixlore.dev>
References: <474847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474847#issuecomment-3696466052
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474847`
Commit: [`533eccdff9330a151b7d6c8dae2a0ad672fe4e78`](https://github.com/NixOS/nixpkgs/commit/533eccdff9330a151b7d6c8dae2a0ad672fe4e78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/533eccdff9330a151b7d6c8dae2a0ad672fe4e78..pull/474847/head))
Merge: [`763c3cf3a0d8a9f469301455bc1e094f31f74fb1`](https://github.com/NixOS/nixpkgs/commit/763c3cf3a0d8a9f469301455bc1e094f31f74fb1)

Logs: https://github.com/lonerOrz/nixpkgs-review-gha/actions/runs/20571812150

---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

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
- fzf-git-sh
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

  :white_check_mark: 30 packages built:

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
- fzf-git-sh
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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 27 packages built:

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
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `x86_64-darwin`

mise
<pre>    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_empty_help
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::task_script_parser::tests::test_task_parse_option_env
    task::task_script_parser::tests::test_task_parse_task_source_files
    task::task_script_parser::tests::test_task_usage_hashmap
    task::task_script_parser::tests::test_task_usage_multistring
    task::tests::test_file_path_absolute
    task::tests::test_file_path_relative
    task::tests::test_file_path_with_templating
    task::tests::test_from_path
    task::tests::test_from_path_toml_headers
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 362 passed; 17 failed; 0 ignored; 0 measured; 3 filtered out; finished in 1.33s

error: test failed, to rerun pass `--bin mise`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 27 packages built:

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
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `aarch64-darwin`

mise
<pre>    task::task_script_parser::tests::test_task_parse_arg
    task::task_script_parser::tests::test_task_parse_arg_var
    task::task_script_parser::tests::test_task_parse_empty_help
    task::task_script_parser::tests::test_task_parse_flag
    task::task_script_parser::tests::test_task_parse_multi_use_arg
    task::task_script_parser::tests::test_task_parse_option
    task::task_script_parser::tests::test_task_parse_option_env
    task::task_script_parser::tests::test_task_parse_task_source_files
    task::task_script_parser::tests::test_task_usage_hashmap
    task::task_script_parser::tests::test_task_usage_multistring
    task::tests::test_file_path_absolute
    task::tests::test_file_path_relative
    task::tests::test_file_path_with_templating
    task::tests::test_from_path
    task::tests::test_from_path_toml_headers
    toolset::tool_version_list::tests::test_tool_version_list

test result: FAILED. 362 passed; 19 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.39s

error: test failed, to rerun pass `--bin mise`</pre>
