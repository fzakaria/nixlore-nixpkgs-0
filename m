From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.4.0 -> 1.6.0
Date: Sun, 24 Aug 2025 07:06:14 +0000
Message-ID: <436354.c3217895829@nixpkgs.nixlore.dev>
In-Reply-To: <436354@nixpkgs.nixlore.dev>
References: <436354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436354#issuecomment-3217895829
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436354`

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/17185226710

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goose-cli

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- goose-cli

---

Error logs: `x86_64-darwin`

goose-cli
<pre>Test directory: /nix/build/nix-build-goose-cli-1.6.0.drv-7306-663785231/goose_test_no_session_2241708974_l1i4E5/goose_test_test_session_with_error_1836190404_cNnCqm/goose_test_test_session_without_error_512675385_EfrSsi
Log directory created: true
Wrote first test log entry
Wrote second test log entry
Log directory exists: false
Error reading log directory: No such file or directory (os error 2)

thread 'logging::tests::test_log_file_name_session_without_error_capture' panicked at crates/goose-cli/src/logging.rs:311:17:
Failed to read log directory: No such file or directory (os error 2)

failures:
    logging::tests::test_log_file_name_session_without_error_capture
    recipes::extract_from_cli::tests::test_extract_recipe_info_from_cli_basic
    recipes::extract_from_cli::tests::test_extract_recipe_info_from_cli_with_additional_sub_recipes
    recipes::recipe::tests::load_recipe::test_load_recipe_success

test result: FAILED. 82 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.86s

error: test failed, to rerun pass `-p goose-cli --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goose-cli
