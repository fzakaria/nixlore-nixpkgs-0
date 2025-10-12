From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.9.10 -> 2025.10.7
Date: Sun, 12 Oct 2025 10:21:54 +0000
Message-ID: <451269.c3394131665@nixpkgs.nixlore.dev>
In-Reply-To: <451269@nixpkgs.nixlore.dev>
References: <451269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451269#issuecomment-3394131665
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451269`
Commit: [`f1fa1a06009b45405b203e64776d4e0f748163ab`](https://github.com/NixOS/nixpkgs/commit/f1fa1a06009b45405b203e64776d4e0f748163ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1fa1a06009b45405b203e64776d4e0f748163ab..pull/451269/head))
Merge: [`80a56854fcdd5706f00161504ebc9b13d5af142a`](https://github.com/NixOS/nixpkgs/commit/80a56854fcdd5706f00161504ebc9b13d5af142a)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18442033329

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mise

---

Error logs: `x86_64-linux`

mise
<pre>                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/jitterentropy.h:168,
                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/src/jitterentropy-internal.h:45,
                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/src/jitterentropy-gcd.h:23,
                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/src/jitterentropy-base.c:33:
  /nix/store/0zv32kh0zb4s1v4ld6mc99vmzydj9nm9-glibc-2.40-66-dev/include/features.h:422:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
    422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
        |    ^~~~~~~
  cc1: note: unrecognized command-line option &#x27;-Wno-c11-extensions&#x27; may have been intended to silence earlier diagnostics
  cc1: all warnings being treated as errors
  make[2]: *** [aws-lc/third_party/jitterentropy/CMakeFiles/jitterentropy.dir/build.make:79: aws-lc/third_party/jitterentropy/CMakeFiles/jitterentropy.dir/jitterentropy-library/src/jitterentropy-base.c.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:262: aws-lc/third_party/jitterentropy/CMakeFiles/jitterentropy.dir/all] Error 2
  make: *** [Makefile:136: all] Error 2

  thread &#x27;main&#x27; panicked at /build/mise-2025.10.7-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mise

---

Error logs: `aarch64-linux`

mise
<pre>                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/jitterentropy.h:168,
                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/src/jitterentropy-internal.h:45,
                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/src/jitterentropy-gcd.h:23,
                   from /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/aws-lc/third_party/jitterentropy/jitterentropy-library/src/jitterentropy-base.c:33:
  /nix/store/kpwwc8ml9cvzv24glz7h2vc5xmdrab96-glibc-2.40-66-dev/include/features.h:422:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
    422 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
        |    ^~~~~~~
  cc1: note: unrecognized command-line option &#x27;-Wno-c11-extensions&#x27; may have been intended to silence earlier diagnostics
  cc1: all warnings being treated as errors
  make[2]: *** [aws-lc/third_party/jitterentropy/CMakeFiles/jitterentropy.dir/build.make:79: aws-lc/third_party/jitterentropy/CMakeFiles/jitterentropy.dir/jitterentropy-library/src/jitterentropy-base.c.o] Error 1
  make[1]: *** [CMakeFiles/Makefile2:262: aws-lc/third_party/jitterentropy/CMakeFiles/jitterentropy.dir/all] Error 2
  make: *** [Makefile:136: all] Error 2

  thread &#x27;main&#x27; panicked at /build/mise-2025.10.7-vendor/cmake-0.1.54/src/lib.rs:1119:5:

  command did not execute successfully, got: exit status: 2

  build script failed, must exit now
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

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

test result: FAILED. 270 passed; 10 failed; 0 ignored; 0 measured; 3 filtered out; finished in 2.94s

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

test result: FAILED. 270 passed; 12 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.39s

error: test failed, to rerun pass `--bin mise`</pre>
