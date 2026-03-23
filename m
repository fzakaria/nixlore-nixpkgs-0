From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cwltool,python3Packages.{cwl-{upgrader,utils},schema-salad}}: fix build
Date: Mon, 23 Mar 2026 04:45:55 +0000
Message-ID: <502396.c4107956126@nixpkgs.nixlore.dev>
In-Reply-To: <502396@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396#issuecomment-4107956126
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502396`
Commit: [`257159e6ea32d547354d7ab8efda006fbc510819`](https://github.com/NixOS/nixpkgs/commit/257159e6ea32d547354d7ab8efda006fbc510819) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/257159e6ea32d547354d7ab8efda006fbc510819..pull/502396/head))
Merge: [`e0f91d07edb349da1cddacec9bc714270f54dc91`](https://github.com/NixOS/nixpkgs/commit/e0f91d07edb349da1cddacec9bc714270f54dc91)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/23421457118

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- cwltool
- cwltool.dist
- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

  :white_check_mark: 12 packages built:

- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist

---

Error logs: `aarch64-linux`

cwltool
<pre>SKIPPED [1] tests/test_subgraph.py:324: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:116: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:171: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:229: Requires the singularity executable on the system path.
SKIPPED [11] tests/test_toolargparse.py:207: Requires the docker executable on the system path.
SKIPPED [1] tests/test_examples.py:1315: Requires the docker executable on the system path.
SKIPPED [1] tests/test_examples.py:1382: Requires the docker executable on the system path.
SKIPPED [4] tests/test_examples.py:1397: Requires the docker executable on the system path.
SKIPPED [4] tests/test_examples.py:1419: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:315: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:74: Requires the podman executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:94: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_iwdr.py:24: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:48: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:81: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:190: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:251: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_misc_cli.py:49: Requires the docker executable on the system path.
FAILED tests/test_mpi.py::test_singularity - schema_salad.exceptions.ValidationException: checking field &#x27;requirements&#x27;
========== 1 failed, 503 passed, 180 skipped, 791 warnings in 19.00s ===========</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

  :white_check_mark: 12 packages built:

- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist

---

Error logs: `x86_64-darwin`

cwltool
<pre>SKIPPED [1] tests/test_examples.py:1615: Need a container engine (docker, podman, or singularity) or jq to run this test.
SKIPPED [1] tests/test_iwdr.py:24: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:48: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:81: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:190: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:251: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_iwdr.py:315: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:74: Requires the podman executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:94: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_ext.py:14: Requires the docker executable on the system path.
SKIPPED [1] tests/test_ext.py:23: Requires the docker executable on the system path.
FAILED tests/test_caching.py::test_cache_default_literal_file[--parallel] - assert &#x27;completed success&#x27; in &quot;\x1b[1;30mINFO\x1b[0m 3.1.20251031082601\n\x...
FAILED tests/test_caching.py::test_cache_default_literal_file[--parallel --debug] - assert &#x27;completed success&#x27; in &#x27;\x1b[1;30mINFO\x1b[0m 3.1.20251031082601\n\x...
FAILED tests/test_examples.py::test_js_console_cmd_line_tool[--parallel] - assert &#x27;[log] Log message&#x27; in &#x27; 3.1.20251031082601\nResolved \&#x27;/nix/build/n...
FAILED tests/test_examples.py::test_js_console_cmd_line_tool[--parallel --debug] - assert &#x27;[log] Log message&#x27; in &#x27; 3.1.20251031082601\nResolved \&#x27;/nix/build/n...
FAILED tests/test_examples.py::test_bad_basecommand[--parallel] - AssertionError: INFO 3.1.20251031082601
FAILED tests/test_examples.py::test_bad_basecommand[--parallel --debug] - AssertionError: INFO 3.1.20251031082601
FAILED tests/test_examples.py::test_optional_numeric_output_0[--parallel] - assert &#x27;completed success&#x27; in &quot;\x1b[1;30mINFO\x1b[0m 3.1.20251031082601\n\x...
FAILED tests/test_examples.py::test_optional_numeric_output_0[--parallel --debug] - assert &#x27;completed success&#x27; in &#x27;\x1b[1;30mINFO\x1b[0m 3.1.20251031082601\n\x...
===== 8 failed, 496 passed, 180 skipped, 790 warnings in 80.96s (0:01:20) ======</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- cwltool
- cwltool.dist
- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist
