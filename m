From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycapnp: fix failing tests
Date: Tue, 03 Feb 2026 17:16:10 +0000
Message-ID: <482314.c3842594152@nixpkgs.nixlore.dev>
In-Reply-To: <482314@nixpkgs.nixlore.dev>
References: <482314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482314#issuecomment-3842594152
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482314`
Commit: [`ee73638c1b6b1652089f715d0b170f05977c6e93`](https://github.com/NixOS/nixpkgs/commit/ee73638c1b6b1652089f715d0b170f05977c6e93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee73638c1b6b1652089f715d0b170f05977c6e93..pull/482314/head))
Merge: [`ff3157277b9601e630300a949ec60c801d8af367`](https://github.com/NixOS/nixpkgs/commit/ff3157277b9601e630300a949ec60c801d8af367)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/21635296869

---
### `x86_64-linux`

  :x: 36 packages failed to build:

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
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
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
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)

  :white_check_mark: 4 packages built:

- python313Packages.pycapnp
- python313Packages.pycapnp.dist
- python314Packages.pycapnp
- python314Packages.pycapnp.dist

---

Error logs: `x86_64-linux`

lixPackageSets.git.lix
<pre>SKIPPED [1] ../tests/functional2/build/test_fixed.py:107: TODO(Commentator2.0, 2025-10): Doesn&#x27;t work for some reason, f1 test is kept for now
SKIPPED [6] ../tests/functional2/testlib/fixtures/nix.py:291: linux does not support full sandboxing
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/cli/test_completions.py:145: SKIP(Hufschmitt 2022-07): Options as CLI-flags currently don&#x27;t have completions
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
====== 74 failed, 657 passed, 14 skipped, 3 xfailed, 4 warnings in 20.42s ======
stderr:
unshare: cannot change root filesystem propagation: Permission denied

Ok:                113
Fail:              1
Skipped:           10

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>FAILED ../tests/functional2/commands/test_why_depends.py::test_precise_depends[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_close_log[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_self_ref[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_nix3_silent[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_all[files0] - ...
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
============ 28 failed, 497 passed, 6 skipped, 3 xfailed in 24.81s =============

Ok:                123
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 36 packages failed to build:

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
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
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
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)

  :white_check_mark: 4 packages built:

- python313Packages.pycapnp
- python313Packages.pycapnp.dist
- python314Packages.pycapnp
- python314Packages.pycapnp.dist

---

Error logs: `aarch64-linux`

lixPackageSets.git.lix
<pre>SKIPPED [1] ../tests/functional2/build/test_fixed.py:107: TODO(Commentator2.0, 2025-10): Doesn&#x27;t work for some reason, f1 test is kept for now
SKIPPED [6] ../tests/functional2/testlib/fixtures/nix.py:291: linux does not support full sandboxing
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/cli/test_completions.py:145: SKIP(Hufschmitt 2022-07): Options as CLI-flags currently don&#x27;t have completions
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
====== 74 failed, 657 passed, 14 skipped, 3 xfailed, 4 warnings in 14.83s ======
stderr:
unshare: cannot change root filesystem propagation: Permission denied

Ok:                113
Fail:              1
Skipped:           10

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
============ 28 failed, 497 passed, 6 skipped, 3 xfailed in 16.11s =============

Ok:                123
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 34 packages failed to build:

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
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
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
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)

  :white_check_mark: 4 packages built:

- python313Packages.pycapnp
- python313Packages.pycapnp.dist
- python314Packages.pycapnp
- python314Packages.pycapnp.dist

---

Error logs: `x86_64-darwin`

lixPackageSets.git.lix
<pre>../tests/functional2/cli/test_completions.py::test_completions_valid
[gw2] [ 38%] PASSED ../tests/functional2/testlib/fixtures/test_snapshot.py::test_snapshot_marks_skip_after_update[files0-pytest_command0]
../tests/functional2/testlib/fixtures/test_snapshot.py::test_snapshot_updates_multiple[files0-pytest_command0]
[gw0] [ 38%] PASSED ../tests/functional2/cli/test_completions.py::test_completions_valid
../tests/functional2/cli/test_completions.py::test_completions_invalid_envar
[gw0] [ 38%] PASSED ../tests/functional2/cli/test_completions.py::test_completions_invalid_envar
../tests/functional2/cli/test_completions.py::test_completions_invalid_position[0]
[gw2] [ 38%] PASSED ../tests/functional2/testlib/fixtures/test_snapshot.py::test_snapshot_updates_multiple[files0-pytest_command0]
../tests/functional2/testlib/fixtures/test_snapshot.py::test_snapshot_updates_no_location_when_symlink[files0-pytest_command0]
[gw0] [ 39%] PASSED ../tests/functional2/cli/test_completions.py::test_completions_invalid_position[0]
../tests/functional2/cli/test_completions.py::test_completions_invalid_position[4]

Ok:                100
Fail:              1
Skipped:           9
Timeout:           14

Full log written to /nix/build/nix-6424-3196891972/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>[gw2] [ 57%] PASSED ../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromTOML-key]
../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromJSON-key]
[gw2] [ 57%] PASSED ../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromJSON-key]
../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromJSON-value]
[gw2] [ 57%] PASSED ../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromJSON-value]
../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromTOML-value]
[gw2] [ 57%] PASSED ../tests/functional2/lang/test_lang.py::test_eval[nul_bytes_parsers:eval-allow-depr-fromTOML-value]
../tests/functional2/lang/test_lang.py::test_eval[builtins.intersectAttrs:eval-okay]
[gw2] [ 58%] PASSED ../tests/functional2/lang/test_lang.py::test_eval[builtins.intersectAttrs:eval-okay]
../tests/functional2/lang/test_lang.py::test_eval[scope:eval-okay-3]
[gw2] [ 58%] PASSED ../tests/functional2/lang/test_lang.py::test_eval[scope:eval-okay-3]

Ok:                111
Fail:              0
Skipped:           14
Timeout:           14

Full log written to /nix/build/nix-6424-3196891971/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 17 packages failed to build:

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
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist

  :white_check_mark: 21 packages built:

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
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- python313Packages.pycapnp
- python313Packages.pycapnp.dist
- python314Packages.pycapnp
- python314Packages.pycapnp.dist

---

Error logs: `aarch64-darwin`

lixPackageSets.git.lix
<pre>FAILED ../tests/functional2/commands/test_build/test_reference_checks.py::test_regression_partial_build[files0]
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:17: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/commands/test_store_delete/test_unlink.py:46: installables from symlinks to darwin-fake-redirected store paths are broken
SKIPPED [1] ../tests/functional2/build/test_fixed.py:107: TODO(Commentator2.0, 2025-10): Doesn&#x27;t work for some reason, f1 test is kept for now
SKIPPED [6] ../tests/functional2/testlib/fixtures/nix.py:291: darwin does not support full sandboxing
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
SKIPPED [1] ../tests/functional2/cli/test_completions.py:145: SKIP(Hufschmitt 2022-07): Options as CLI-flags currently don&#x27;t have completions
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
= 2 failed, 728 passed, 15 skipped, 3 xfailed, 3 warnings in 164.99s (0:02:44) =

Ok:                114
Fail:              1
Skipped:           9

Full log written to /nix/build/nix-3276-2393928114/source/build/meson-logs/testlog.txt</pre>
