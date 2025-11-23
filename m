From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.lix_2_94: init at 2.94.0, lixPackageSets.git: 2.94.0-pre-20251018_6e2edbff930d -> 2.95.0-pre-20251121_b707403a3080
Date: Sun, 23 Nov 2025 12:54:49 +0000
Message-ID: <455756.c3567926850@nixpkgs.nixlore.dev>
In-Reply-To: <455756@nixpkgs.nixlore.dev>
References: <455756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455756#issuecomment-3567926850
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455756`
Commit: [`0518f011db04993b1aba84f5861a0a8ca1a8c3d1`](https://github.com/NixOS/nixpkgs/commit/0518f011db04993b1aba84f5861a0a8ca1a8c3d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0518f011db04993b1aba84f5861a0a8ca1a8c3d1..pull/455756/head))
Merge: [`4fc1b74cdeeb9e4dcfd91a8d67eceff798c2d160`](https://github.com/NixOS/nixpkgs/commit/4fc1b74cdeeb9e4dcfd91a8d67eceff798c2d160)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19610208438

---
### `x86_64-linux`

  :x: 30 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_94.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_94.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_94.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_94.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_94.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)

---

Error logs: `x86_64-linux`

lixPackageSets.git.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_build_multiple_outputs.py::test_build_stdin_stuff[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_timeout[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_silent[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_close_log[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_nix3_silent[files0]
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
====== 28 failed, 597 passed, 6 skipped, 3 xfailed, 4 warnings in 31.46s =======

Ok:                119
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_close_log[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_precise_depends[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_nix3_silent[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_self_ref[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_all[files0] - ...
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
============ 28 failed, 497 passed, 6 skipped, 3 xfailed in 26.78s =============

Ok:                123
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 30 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_94.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_94.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_94.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_94.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_94.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)

---

Error logs: `aarch64-linux`

lixPackageSets.git.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_timeout[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_max_log[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_silent[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_close_log[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_nix3_silent[files0]
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
====== 29 failed, 596 passed, 6 skipped, 3 xfailed, 4 warnings in 16.96s =======

Ok:                119
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_nix3_silent[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_fast_depends[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_precise_depends[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_self_ref[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_all[files0] - ...
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
============ 28 failed, 497 passed, 6 skipped, 3 xfailed in 14.17s =============

Ok:                123
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 28 packages failed to build:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_94.lix)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_94.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_94.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_94.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)

---

Error logs: `x86_64-darwin`

lixPackageSets.git.lix
<pre>../tests/functional2/commands/test_custom_sub_commands.py::test_custom_sub_command_flag_handling
[gw1] [ 92%] SKIPPED ../tests/functional2/commands/test_custom_sub_commands.py::test_custom_sub_command_flag_handling
../tests/functional2/commands/test_custom_sub_commands.py::test_custom_sub_command_signals
[gw1] [ 92%] PASSED ../tests/functional2/commands/test_custom_sub_commands.py::test_custom_sub_command_signals
../tests/functional2/commands/test_hash.py::test_hash[True---base16--md5]
[gw1] [ 92%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16--md5]
../tests/functional2/commands/test_hash.py::test_hash[True---base16--sha1]
[gw1] [ 93%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16--sha1]
../tests/functional2/commands/test_hash.py::test_hash[True---base16--sha256]
[gw1] [ 93%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16--sha256]
../tests/functional2/commands/test_hash.py::test_hash[True---base16--sha512]

Ok:                114
Fail:              0
Skipped:           14
Timeout:           7

Full log written to /nix/build/nix-19906-1851357918/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>[gw2] [ 80%] PASSED ../tests/functional2/lang/test_lang.py::test_xfail_parser[regression-20060610:parse-fail]
../tests/functional2/commands/test_build/test_build_multiple_outputs.py::test_build_non_drv[files0]
../tests/functional2/lang/test_lang.py::test_xfail_parser[line_endings:depr]
[gw2] [ 80%] PASSED ../tests/functional2/lang/test_lang.py::test_xfail_parser[line_endings:depr]
../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-7]
[gw2] [ 80%] PASSED ../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-7]
../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-1]
[gw2] [ 80%] PASSED ../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-1]
../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-2]
[gw2] [ 80%] PASSED ../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-2]
../tests/functional2/lang/test_lang.py::test_xfail_parser[dup-attrs:parse-fail-3]

Ok:                118
Fail:              0
Skipped:           14
Timeout:           7

Full log written to /nix/build/nix-19906-1851357917/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 28 packages built:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_94.lix)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_94.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_94.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_94.lix.man)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
