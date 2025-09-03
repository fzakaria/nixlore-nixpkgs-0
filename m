From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usage: 2.1.1 -> 2.2.2
Date: Wed, 03 Sep 2025 14:49:04 +0000
Message-ID: <438766.c3249582912@nixpkgs.nixlore.dev>
In-Reply-To: <438766@nixpkgs.nixlore.dev>
References: <438766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438766#issuecomment-3249582912
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438766`
Commit: [`9c4b246222ff61134eb7fb89e9b3017527c292e6`](https://github.com/NixOS/nixpkgs/commit/9c4b246222ff61134eb7fb89e9b3017527c292e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c4b246222ff61134eb7fb89e9b3017527c292e6..pull/438766/head))
Merge: [`ac32bd16f11d1b718465967444b82d9b7e5eee52`](https://github.com/NixOS/nixpkgs/commit/ac32bd16f11d1b718465967444b82d9b7e5eee52)

Logs: https://github.com/konradmalik/nixpkgs-review-gha/actions/runs/17436236490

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
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- usage

---

Error logs: `x86_64-darwin`

mise
<pre>
thread &#x27;toolset::tool_version_list::tests::test_tool_version_list&#x27; panicked at /private/tmp/nix-build-rustc-1.89.0.drv-0/rustc-1.89.0-src/library/std/src/sync/lazy_lock.rs:209:19:
Once instance has previously been poisoned

failures:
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

test result: FAILED. 225 passed; 10 failed; 0 ignored; 0 measured; 3 filtered out; finished in 2.20s

error: test failed, to rerun pass `--bin mise`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

  :white_check_mark: 1 package built:

- usage

---

Error logs: `aarch64-darwin`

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

test result: FAILED. 225 passed; 12 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.19s

error: test failed, to rerun pass `--bin mise`</pre>
