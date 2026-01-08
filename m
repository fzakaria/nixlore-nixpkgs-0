From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: 2.8.0 -> 2.11.0
Date: Thu, 08 Jan 2026 10:14:21 +0000
Message-ID: <477999.c3723165011@nixpkgs.nixlore.dev>
In-Reply-To: <477999@nixpkgs.nixlore.dev>
References: <477999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477999#issuecomment-3723165011
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477999`
Commit: [`51ca1cb10f9bfca24c1b4b9a9a83f3df8d17a0a7`](https://github.com/NixOS/nixpkgs/commit/51ca1cb10f9bfca24c1b4b9a9a83f3df8d17a0a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51ca1cb10f9bfca24c1b4b9a9a83f3df8d17a0a7..pull/477999/head))
Merge: [`e17dd6d87a01d61fa4c13a80bad767a538c48af0`](https://github.com/NixOS/nixpkgs/commit/e17dd6d87a01d61fa4c13a80bad767a538c48af0)

Logs: https://github.com/konradmalik/nixpkgs-review-gha/actions/runs/20811282243

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mise
- usage

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mise
- usage

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- usage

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

test result: FAILED. 366 passed; 17 failed; 0 ignored; 0 measured; 3 filtered out; finished in 2.53s

error: test failed, to rerun pass `--bin mise`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- usage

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

test result: FAILED. 366 passed; 19 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.46s

error: test failed, to rerun pass `--bin mise`</pre>
