From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycapnp: fix failing tests
Date: Wed, 21 Jan 2026 16:56:53 +0000
Message-ID: <482314.c3779668512@nixpkgs.nixlore.dev>
In-Reply-To: <482314@nixpkgs.nixlore.dev>
References: <482314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482314#issuecomment-3779668512
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482314](https://github.com/NixOS/nixpkgs/pull/482314)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482314`
Commit: [`ee73638c1b6b1652089f715d0b170f05977c6e93`](https://github.com/NixOS/nixpkgs/commit/ee73638c1b6b1652089f715d0b170f05977c6e93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee73638c1b6b1652089f715d0b170f05977c6e93..pull/482314/head))
Merge: [`9f5ecdaa658ed7ea3ca87573cdd80d5bfbbbc888`](https://github.com/NixOS/nixpkgs/commit/9f5ecdaa658ed7ea3ca87573cdd80d5bfbbbc888)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/21215177253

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
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
====== 74 failed, 657 passed, 14 skipped, 3 xfailed, 4 warnings in 20.43s ======
stderr:
unshare: cannot change root filesystem propagation: Permission denied

Ok:                113
Fail:              1
Skipped:           10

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
============ 28 failed, 497 passed, 6 skipped, 3 xfailed in 25.34s =============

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
====== 74 failed, 657 passed, 14 skipped, 3 xfailed, 4 warnings in 12.98s ======
stderr:
unshare: cannot change root filesystem propagation: Permission denied

Ok:                113
Fail:              1
Skipped:           10

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>FAILED ../tests/functional2/commands/test_why_depends.py::test_command_doesnt_crash[files0]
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
============ 28 failed, 497 passed, 6 skipped, 3 xfailed in 15.85s =============

Ok:                123
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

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
= 2 failed, 728 passed, 15 skipped, 3 xfailed, 3 warnings in 157.64s (0:02:37) =

Ok:                114
Fail:              1
Skipped:           9

Full log written to /nix/build/nix-5962-2394650039/source/build/meson-logs/testlog.txt</pre>
