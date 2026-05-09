From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.schedula: skip form-extras test that lacks proper guard
Date: Sat, 09 May 2026 18:26:00 +0000
Message-ID: <518458.c4413337671@nixpkgs.nixlore.dev>
In-Reply-To: <518458@nixpkgs.nixlore.dev>
References: <518458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518458#issuecomment-4413337671
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518458`
Commit: [`f7e6d4f07305bba11dcbc9c7475a278641fb8676`](https://github.com/NixOS/nixpkgs/commit/f7e6d4f07305bba11dcbc9c7475a278641fb8676) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7e6d4f07305bba11dcbc9c7475a278641fb8676..pull/518458/head))
Merge: [`1471fe33ae0f101e890b6568b5bd06238c127140`](https://github.com/NixOS/nixpkgs/commit/1471fe33ae0f101e890b6568b5bd06238c127140)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25608398912

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.schedula
- python314Packages.schedula.dist

  :white_check_mark: 3 packages built:

- python313Packages.schedula
- python313Packages.schedula.dist
- tests.config-nix-unit

---

Error logs: `x86_64-linux`

python314Packages.schedula
<pre>FAILED tests/test_dispatcher.py::TestAsyncParallel::test_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_dispatch_pipe - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_1_async - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_2_parallel - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_3_parallel_pool - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_4_parallel_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_map_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_multiple - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_parallel_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_1_async - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_2_parallel - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_3_parallel_pool - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_4_parallel_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_executors - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestDispatch::test_raises - AssertionError: &quot;Failed DISPATCHING &#x27;log&#x27; due to:\n  ValueError(&#x27;math domai...
FAILED tests/utils/test_blue.py::TestBlueDispatcher::test_blue_io - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/utils/test_io.py::TestDoctest::runTest - AssertionError: 3 != 0 : (3, 48)
FAILED tests/utils/test_io.py::TestReadWrite::test_load_dispatcher - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/utils/test_io.py::TestReadWrite::test_save_dispatcher - TypeError: cannot pickle &#x27;itertools.count&#x27; object
========== 26 failed, 74 passed, 1 deselected, 26 warnings in 36.82s ===========</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.schedula
- python314Packages.schedula.dist

  :white_check_mark: 3 packages built:

- python313Packages.schedula
- python313Packages.schedula.dist
- tests.config-nix-unit

---

Error logs: `aarch64-linux`

python314Packages.schedula
<pre>FAILED tests/test_dispatcher.py::TestAsyncParallel::test_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_dispatch_pipe - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_1_async - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_2_parallel - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_3_parallel_pool - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_errors_4_parallel_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_map_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_multiple - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_parallel_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_1_async - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_2_parallel - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_3_parallel_pool - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_4_parallel_dispatch - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestAsyncParallel::test_shutdown_executors - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/test_dispatcher.py::TestDispatch::test_raises - AssertionError: &quot;Failed DISPATCHING &#x27;log&#x27; due to:\n  ValueError(&#x27;math domai...
FAILED tests/utils/test_blue.py::TestBlueDispatcher::test_blue_io - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/utils/test_io.py::TestDoctest::runTest - AssertionError: 3 != 0 : (3, 48)
FAILED tests/utils/test_io.py::TestReadWrite::test_load_dispatcher - TypeError: cannot pickle &#x27;itertools.count&#x27; object
FAILED tests/utils/test_io.py::TestReadWrite::test_save_dispatcher - TypeError: cannot pickle &#x27;itertools.count&#x27; object
========== 26 failed, 74 passed, 1 deselected, 26 warnings in 35.45s ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
