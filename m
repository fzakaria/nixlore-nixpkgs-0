From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headson: init at 0.17.1
Date: Mon, 03 Nov 2025 03:01:51 +0000
Message-ID: <457950.c3478747943@nixpkgs.nixlore.dev>
In-Reply-To: <457950@nixpkgs.nixlore.dev>
References: <457950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457950#issuecomment-3478747943
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457950`
Commit: [`6eb677c4eca677c90d023295bd0904d58f3ea897`](https://github.com/NixOS/nixpkgs/commit/6eb677c4eca677c90d023295bd0904d58f3ea897) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6eb677c4eca677c90d023295bd0904d58f3ea897..pull/457950/head))
Merge: [`1faaebaf304d17abafe8f6aa8a39e4e849154b17`](https://github.com/NixOS/nixpkgs/commit/1faaebaf304d17abafe8f6aa8a39e4e849154b17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19022238918

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457950-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckxpnjv8dj0sss7jqdsb4gyl31ixa2cy-headson-0.6.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457950-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mmhadd9pagw50pmg5119bvplmr30f4y-headson-0.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- headson

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- headson

---

Error logs: `x86_64-darwin`

headson
<pre>test global_budget_limits_total_output_vs_per_file_budget ... FAILED
test only_ignored_inputs_result_in_empty_output_and_notices ... ok
test unreadable_file_path_errors_with_stderr ... ok
test stdin_and_input_path_produce_identical_output ... ok

failures:

---- global_budget_limits_total_output_vs_per_file_budget stdout ----

thread &#x27;global_budget_limits_total_output_vs_per_file_budget&#x27; panicked at tests/cli_input.rs:217:5:
expected global budget output to be strictly shorter for these inputs
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    global_budget_limits_total_output_vs_per_file_budget

test result: FAILED. 4 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.29s

error: test failed, to rerun pass `--test cli_input`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- headson

---

Error logs: `aarch64-darwin`

headson
<pre>test only_ignored_inputs_result_in_empty_output_and_notices ... ok
test global_budget_limits_total_output_vs_per_file_budget ... FAILED
test unreadable_file_path_errors_with_stderr ... ok
test stdin_and_input_path_produce_identical_output ... ok

failures:

---- global_budget_limits_total_output_vs_per_file_budget stdout ----

thread &#x27;global_budget_limits_total_output_vs_per_file_budget&#x27; panicked at tests/cli_input.rs:217:5:
expected global budget output to be strictly shorter for these inputs
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    global_budget_limits_total_output_vs_per_file_budget

test result: FAILED. 4 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--test cli_input`</pre>
