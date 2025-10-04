From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwltool: 3.1.20250110105449 -> 3.1.20250925164626
Date: Sat, 04 Oct 2025 15:29:42 +0000
Message-ID: <448423.c3368355952@nixpkgs.nixlore.dev>
In-Reply-To: <448423@nixpkgs.nixlore.dev>
References: <448423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448423#issuecomment-3368355952
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448423`
Commit: [`bbfcbf1c498f56e4fc4b8bd5b2794d7110ad5afe`](https://github.com/NixOS/nixpkgs/commit/bbfcbf1c498f56e4fc4b8bd5b2794d7110ad5afe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbfcbf1c498f56e4fc4b8bd5b2794d7110ad5afe..pull/448423/head))
Merge: [`7adc5de22a312e48dad3a6bd20af2add6f03860f`](https://github.com/NixOS/nixpkgs/commit/7adc5de22a312e48dad3a6bd20af2add6f03860f)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18245446114

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- cwltool
- cwltool.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

---

Error logs: `aarch64-linux`

cwltool
<pre>SKIPPED [1] tests/test_subgraph.py:324: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:116: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:171: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:229: Requires the singularity executable on the system path.
SKIPPED [11] tests/test_toolargparse.py:207: Requires the docker executable on the system path.
SKIPPED [1] tests/test_examples.py:1312: Requires the docker executable on the system path.
SKIPPED [1] tests/test_examples.py:1379: Requires the docker executable on the system path.
SKIPPED [4] tests/test_examples.py:1394: Requires the docker executable on the system path.
SKIPPED [4] tests/test_examples.py:1416: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:251: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_iwdr.py:315: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:74: Requires the podman executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:94: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_misc_cli.py:49: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:24: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:48: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:81: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:190: Requires the docker executable on the system path.
FAILED tests/test_mpi.py::test_singularity - schema_salad.exceptions.ValidationException: checking field &#x27;requirements&#x27;
=========== 1 failed, 503 passed, 180 skipped, 20 warnings in 20.00s ===========</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

---

Error logs: `x86_64-darwin`

cwltool
<pre>SKIPPED [1] tests/test_iwdr.py:48: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:81: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:190: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:251: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_iwdr.py:315: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:74: Requires the podman executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:94: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_ext.py:14: Requires the docker executable on the system path.
SKIPPED [1] tests/test_ext.py:23: Requires the docker executable on the system path.
SKIPPED [1] tests/test_ext.py:44: Requires the docker executable on the system path.
SKIPPED [1] tests/test_ext.py:33: Requires the docker executable on the system path.
FAILED tests/test_caching.py::test_cache_default_literal_file[--parallel] - assert &#x27;completed success&#x27; in &quot;\x1b[1;30mINFO\x1b[0m 3.1.20250925164626\n\x...
FAILED tests/test_caching.py::test_cache_default_literal_file[--parallel --debug] - assert &#x27;completed success&#x27; in &#x27;\x1b[1;30mINFO\x1b[0m 3.1.20250925164626\n\x...
FAILED tests/test_examples.py::test_js_console_cmd_line_tool[--parallel] - assert &#x27;[log] Log message&#x27; in &#x27; 3.1.20250925164626\nResolved \&#x27;/nix/build/n...
FAILED tests/test_examples.py::test_js_console_cmd_line_tool[--parallel --debug] - assert &#x27;[log] Log message&#x27; in &#x27; 3.1.20250925164626\nResolved \&#x27;/nix/build/n...
FAILED tests/test_examples.py::test_bad_basecommand[--parallel] - AssertionError: INFO 3.1.20250925164626
FAILED tests/test_examples.py::test_bad_basecommand[--parallel --debug] - AssertionError: INFO 3.1.20250925164626
FAILED tests/test_examples.py::test_optional_numeric_output_0[--parallel] - assert &#x27;completed success&#x27; in &quot;\x1b[1;30mINFO\x1b[0m 3.1.20250925164626\n\x...
FAILED tests/test_examples.py::test_optional_numeric_output_0[--parallel --debug] - assert &#x27;completed success&#x27; in &#x27;\x1b[1;30mINFO\x1b[0m 3.1.20250925164626\n\x...
====== 8 failed, 496 passed, 180 skipped, 19 warnings in 77.39s (0:01:17) ======</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cwltool
- cwltool.dist
