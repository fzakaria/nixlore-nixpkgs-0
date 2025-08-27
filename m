From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mise: 2025.8.20 -> 2025.8.21
Date: Wed, 27 Aug 2025 14:52:08 +0000
Message-ID: <437516.c3228535947@nixpkgs.nixlore.dev>
In-Reply-To: <437516@nixpkgs.nixlore.dev>
References: <437516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437516#issuecomment-3228535947
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437516`

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/17269279813

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

---

Error logs: `x86_64-darwin`

mise
<pre>
thread 'toolset::tool_version_list::tests::test_tool_version_list' panicked at /private/tmp/nix-build-rustc-1.89.0.drv-0/rustc-1.89.0-src/library/std/src/sync/lazy_lock.rs:209:19:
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

test result: FAILED. 225 passed; 10 failed; 0 ignored; 0 measured; 3 filtered out; finished in 2.36s

error: test failed, to rerun pass `--bin mise`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- mise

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

test result: FAILED. 225 passed; 12 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.20s

error: test failed, to rerun pass `--bin mise`</pre>
