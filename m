From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.0.181 -> 0.0.185
Date: Sat, 29 Nov 2025 23:30:56 +0000
Message-ID: <466389.r3520870188@nixpkgs.nixlore.dev>
In-Reply-To: <466389@nixpkgs.nixlore.dev>
References: <466389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466389#pullrequestreview-3520870188
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`checkPhase` on `aarch64-darwin` is still flaky

See also https://github.com/NixOS/nixpkgs/pull/464300#pullrequestreview-3497893366

---

sandbox - true

https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/19790229064

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466389`
Commit: `cc5d9567155fbbdda0287db7ebd5cd4d4ece7aef`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `aarch64-darwin`

rumdl
<pre>

    test test_explicit_config_precedence ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.07s

        FAIL [   0.065s] rumdl::perf_regression_issue_148 test_md020_linear_complexity
warning: 149/4511 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:38] =======&gt; 4362/4511: 1 running, 0 passed, 0 skipped
             [ 00:00:00] rumdl::pyproject_config_tests xplicit_config_precedence

error: test run failed</pre>

---

https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/19790518580

sandbox - false

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466389`
Commit: `cc5d9567155fbbdda0287db7ebd5cd4d4ece7aef`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `aarch64-darwin`

rumdl
<pre>    running 1 test
    MD027 with 50 entries: 3.256833ms (50 warnings, 8092 bytes)
    MD027 with 100 entries: 3.544ms (100 warnings, 16192 bytes)
    MD027 with 200 entries: 13.070208ms (200 warnings, 32592 bytes)
    Growth ratios: 50→100: 1.09x, 100→200: 3.69x
    test test_md027_linear_complexity ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 3 filtered out; finished in 0.04s

        FAIL [   0.061s] rumdl::perf_regression_issue_148 test_md020_linear_complexity
warning: 151/4511 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:34] =======&gt; 4360/4511: 1 running, 0 passed, 0 skipped
             [ 00:00:00] rumdl::perf_regression_issue_148 d027_linear_complexity

error: test run failed</pre>

---

sandbox - true

https://github.com/kachick/nixpkgs-reviewing-workspace/actions/runs/19790515709

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466389`
Commit: `cc5d9567155fbbdda0287db7ebd5cd4d4ece7aef`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- rumdl

Reviewed-by: kachick <kachick@users.noreply.github.com>
