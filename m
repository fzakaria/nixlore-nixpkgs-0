From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.9.10 -> 2025.11.6
Date: Mon, 13 Oct 2025 20:01:04 +0000
Message-ID: <451589.c3398891793@nixpkgs.nixlore.dev>
In-Reply-To: <451589@nixpkgs.nixlore.dev>
References: <451589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451589#issuecomment-3398891793
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451589`
Commit: [`805d5a5273ac79535d57ca0ecebe9892d9786170`](https://github.com/NixOS/nixpkgs/commit/805d5a5273ac79535d57ca0ecebe9892d9786170) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/805d5a5273ac79535d57ca0ecebe9892d9786170..pull/451589/head))
Merge: [`45fa4b059d6d7690c2e654019ba27cde3c7ebb71`](https://github.com/NixOS/nixpkgs/commit/45fa4b059d6d7690c2e654019ba27cde3c7ebb71)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18475662285

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451589-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/anyal8vhmwbhhrpcx3qxq8kmc5vaw6lv-mise-2025.10.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451589-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mm6nclpyd1h2b2mmqs1dzn9qcilqw908-mise-2025.10.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mise

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

---

Error logs: `x86_64-darwin`

mise
<pre>
thread &#x27;toolset::tool_version_list::tests::test_tool_version_list&#x27; panicked at /private/tmp/nix-build-rustc-1.89.0.drv-1/rustc-1.89.0-src/library/std/src/sync/lazy_lock.rs:209:19:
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

test result: FAILED. 271 passed; 10 failed; 0 ignored; 0 measured; 3 filtered out; finished in 2.62s

error: test failed, to rerun pass `--bin mise`</pre>

---
### `aarch64-darwin` (sandbox = true)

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

test result: FAILED. 271 passed; 12 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.25s

error: test failed, to rerun pass `--bin mise`</pre>
