From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Wed, 13 Aug 2025 09:06:08 +0000
Message-ID: <432526.c3182870655@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#issuecomment-3182870655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 432526`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16932394273

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gz-cmake
- gz-math
- gz-utils
- gz-utils.doc
- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)
- sdformat

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- gz-cmake
- gz-math
- gz-utils
- gz-utils.doc
- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)
- sdformat

---
### `x86_64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- gz-cmake
- gz-math
- gz-utils
- gz-utils.doc
- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)
- sdformat

---

Error logs: `x86_64-darwin`

gz-cmake
<pre>-- Found Python3: /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter
-- Adding codecheck target
-- Build configuration successful
-- Configuring incomplete, errors occurred!
make[2]: *** [examples/CMakeFiles/gz_conf_RWD.dir/build.make:102: examples/gz_conf_RWD-prefix/src/gz_conf_RWD-stamp/gz_conf_RWD-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1591: examples/CMakeFiles/gz_conf_RWD.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
-- Found Python3: /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter
-- Adding codecheck target
-- Build configuration successful
-- Configuring incomplete, errors occurred!
make[2]: *** [examples/CMakeFiles/gz_conf_D.dir/build.make:102: examples/gz_conf_D-prefix/src/gz_conf_D-stamp/gz_conf_D-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1623: examples/CMakeFiles/gz_conf_D.dir/all] Error 2
-- Found Python3: /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/bin/python3.13 (found version "3.13.5") found components: Interpreter
-- Adding codecheck target
-- Build configuration successful
-- Configuring incomplete, errors occurred!
make[2]: *** [examples/CMakeFiles/gz_conf_R.dir/build.make:102: examples/gz_conf_R-prefix/src/gz_conf_R-stamp/gz_conf_R-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:1559: examples/CMakeFiles/gz_conf_R.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.gz-math (python313Packages.gz-math)
- python312Packages.gz-math.python (python313Packages.gz-math.python)

  :white_check_mark: 5 packages built:

- gz-cmake
- gz-math
- gz-utils
- gz-utils.doc
- sdformat

---

Error logs: `aarch64-darwin`

python312Packages.gz-math
<pre>        Start 136: UNIT_Conversions_TEST
134/139 Test #136: UNIT_Conversions_TEST ..................................   Passed    0.01 sec
        Start 137: check_UNIT_Conversions_TEST
135/139 Test #137: check_UNIT_Conversions_TEST ............................   Passed    0.01 sec
        Start 138: UNIT_Util_TEST
136/139 Test #138: UNIT_Util_TEST .........................................   Passed    0.01 sec
        Start 139: check_UNIT_Util_TEST
137/139 Test #139: check_UNIT_Util_TEST ...................................   Passed    0.01 sec
138/139 Test #135: ruby_TEST.rb ...........................................   Passed    0.08 sec
139/139 Test  #93: UNIT_Stopwatch_TEST ....................................   Passed    2.10 sec

99% tests passed, 2 tests failed out of 139

Total Test time (real) =   2.59 sec

The following tests FAILED:
	129 - GaussMarkovProcess_TEST.rb (Failed)
	130 - Rand_TEST.rb (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>
