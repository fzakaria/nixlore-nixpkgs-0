From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: add logDir to derivation input parameters
Date: Fri, 01 May 2026 17:02:24 +0000
Message-ID: <515380.c4360533950@nixpkgs.nixlore.dev>
In-Reply-To: <515380@nixpkgs.nixlore.dev>
References: <515380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515380#issuecomment-4360533950
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the [nixpkgs-review-gha workflow](https://github.com/StarryReverie/nixpkgs-review-gha/actions/runs/25212372248) but it failed unexpectedly. Some generated reports are pasted here:

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- lix (lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.debug (lixPackageSets.lix_2_94.lix.debug, lixPackageSets.stable.lix.debug)
- lix.dev (lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.stable.nix-du (lixPackageSets.lix_2_94.nix-du)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.stable.nix-serve-ng (lixPackageSets.lix_2_94.nix-serve-ng)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_94.nixos-rebuild-ng)
- lixPackageSets.stable.nixos-rebuild-ng.dist (lixPackageSets.lix_2_94.nixos-rebuild-ng.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- lixPackageSets.stable.nurl (lixPackageSets.lix_2_94.nurl)

  :white_check_mark: 50 packages built:

- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.debug
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixos-rebuild-ng.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_95.lix)
- lixPackageSets.latest.lix.debug (lixPackageSets.lix_2_95.lix.debug)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_95.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_95.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_95.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_95.lix.man)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_95.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng)
- lixPackageSets.latest.nixos-rebuild-ng.dist (lixPackageSets.lix_2_95.nixos-rebuild-ng.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl)
- lixStatic
- lixStatic.dev

---

Error logs: `x86_64-linux`

lix
<pre>FAILED ../tests/functional2/commands/test_why_depends.py::test_fast_depends[files0]
FAILED ../tests/functional2/commands/test_build/test_timeout.py::test_timeout_nix3_silent[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_precise_depends[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_self_ref[files0]
FAILED ../tests/functional2/commands/test_why_depends.py::test_all[files0] - ...
SKIPPED [1] ../tests/functional2/store/test_evil_nars.py:139: filesystem does not use unicode normalization
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:117: TODO(raito): we do not support auto completion for custom sub commands for now
SKIPPED [1] ../tests/functional2/commands/test_custom_sub_commands.py:123: TODO(raito): we do not test flag handling for custom sub commands for now
SKIPPED [1] ../tests/functional2/eval/test_nix_path.py:30: FIXME(Commentator2.0): for some reason the channel cannot be resolved on the builders
SKIPPED [1] ../tests/functional2/testlib/fixtures/test_snapshot.py:113: not this test case
SKIPPED [1] ../tests/functional2/lang/test_lang.py: got empty parameter set for (name, reasons)
============ 28 failed, 498 passed, 6 skipped, 3 xfailed in 37.14s =============

Ok:                123
Fail:              14
Skipped:           2

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 71 packages failed to build:

- lix (lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.dev (lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixos-rebuild-ng.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_95.lix)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_95.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_95.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_95.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_95.lix.man)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_95.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng)
- lixPackageSets.latest.nixos-rebuild-ng.dist (lixPackageSets.lix_2_95.nixos-rebuild-ng.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl)
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.stable.nix-du (lixPackageSets.lix_2_94.nix-du)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.stable.nix-serve-ng (lixPackageSets.lix_2_94.nix-serve-ng)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_94.nixos-rebuild-ng)
- lixPackageSets.stable.nixos-rebuild-ng.dist (lixPackageSets.lix_2_94.nixos-rebuild-ng.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- lixPackageSets.stable.nurl (lixPackageSets.lix_2_94.nurl)
- lixStatic
- lixStatic.dev

---

Error logs: `x86_64-darwin`

lix
<pre>../tests/functional2/commands/test_hash.py::test_hash[True---base16-a-sha256]
[gw2] [ 71%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16-a-sha256]
../tests/functional2/commands/test_hash.py::test_hash[True---base16-a-sha512]
[gw2] [ 71%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16-a-sha512]
../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-md5]
[gw2] [ 71%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-md5]
../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-sha1]
[gw2] [ 71%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-sha1]
../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-sha256]
[gw2] [ 71%] PASSED ../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-sha256]
../tests/functional2/commands/test_hash.py::test_hash[True---base16-abc-sha512]

Ok:                112
Fail:              0
Skipped:           14
Timeout:           13

Full log written to /nix/build/nix-19040-1347163741/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.git.lix
<pre>[79/79] 🌒 installcheck - lix:functional2                                                       290/300s   350 subtests passed
[79/79] 🌓 installcheck - lix:functional2                                                       291/300s   350 subtests passed
[79/79] 🌔 installcheck - lix:functional2                                                       292/300s   350 subtests passed
[79/79] 🌕 installcheck - lix:functional2                                                       293/300s   351 subtests passed
[79/79] 🌖 installcheck - lix:functional2                                                       294/300s   351 subtests passed
[79/79] 🌗 installcheck - lix:functional2                                                       295/300s   351 subtests passed
[79/79] 🌘 installcheck - lix:functional2                                                       296/300s   352 subtests passed
[79/79] 🌑 installcheck - lix:functional2                                                       297/300s   352 subtests passed
[79/79] 🌒 installcheck - lix:functional2                                                       298/300s   352 subtests passed
[79/79] 🌓 installcheck - lix:functional2                                                       299/300s   352 subtests passed
79/79 installcheck - lix:functional2                                             TIMEOUT        300.05s   killed by signal 15 SIGTERM
&gt;&gt;&gt; MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 NIX_BIN_DIR=/nix/store/2bijgjb5sahq7bwrbjn4nab9kbd909ba-lix-2.96.0-pre-20260408_bc9fb560ac2d/bin MALLOC_PERTURB_=85 BUILD_TEST_ENV=/nix/store/02nbg04qs56dm11wjn519byd1zbl139b-file_cmds-457.140.3/bin:/nix/store/g57r0g3v0wl7l7msivf12dfjwspyvbs6-shell_cmds-326/bin:/nix/store/jwmd9rrr6cwqj2grrdxrhc1z64whzri7-text_cmds-195/bin DYLD_LIBRARY_PATH=/nix/build/nix-19040-1347163743/source/build/lix MESON_TEST_ITERATION=1 LD_LIBRARY_PATH=/nix/build/nix-19040-1347163743/source/build/lix ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 system=x86_64-darwin UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 BUILD_TEST_SHELL=/nix/store/7i5gfqa19rj4sydhl2rbb6spcisis1c9-bash-interactive-5.3p9/bin /nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/bash /nix/build/nix-19040-1347163743/source/build/../tests/functional2/meson-tap-wrap.sh /nix/store/rwcx189vqr6nw6mmb405njc00icqwd2h-python3-3.13.12-env/bin/python3 -m pytest --tap -n auto --maxprocesses=12 --dist=worksteal /nix/build/nix-19040-1347163743/source/tests/functional2

Ok:                61
Fail:              0
Skipped:           8
Timeout:           10

Full log written to /nix/build/nix-19040-1347163743/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.latest.lix
<pre>[80/80] 🌘 installcheck - lix:functional2                                                       290/300s   297 subtests passed
[80/80] 🌑 installcheck - lix:functional2                                                       291/300s   297 subtests passed
[80/80] 🌒 installcheck - lix:functional2                                                       292/300s   297 subtests passed
[80/80] 🌓 installcheck - lix:functional2                                                       293/300s   297 subtests passed
[80/80] 🌔 installcheck - lix:functional2                                                       294/300s   297 subtests passed
[80/80] 🌕 installcheck - lix:functional2                                                       295/300s   297 subtests passed
[80/80] 🌖 installcheck - lix:functional2                                                       296/300s   297 subtests passed
[80/80] 🌗 installcheck - lix:functional2                                                       297/300s   297 subtests passed
[80/80] 🌘 installcheck - lix:functional2                                                       298/300s   297 subtests passed
[80/80] 🌑 installcheck - lix:functional2                                                       299/300s   297 subtests passed
80/80 installcheck - lix:functional2                                             TIMEOUT        300.07s   killed by signal 15 SIGTERM
&gt;&gt;&gt; MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 BUILD_TEST_ENV=/nix/store/02nbg04qs56dm11wjn519byd1zbl139b-file_cmds-457.140.3/bin:/nix/store/g57r0g3v0wl7l7msivf12dfjwspyvbs6-shell_cmds-326/bin:/nix/store/jwmd9rrr6cwqj2grrdxrhc1z64whzri7-text_cmds-195/bin LD_LIBRARY_PATH=/nix/build/nix-19040-1347163742/source/build/lix MALLOC_PERTURB_=17 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 system=x86_64-darwin BUILD_TEST_SHELL=/nix/store/7i5gfqa19rj4sydhl2rbb6spcisis1c9-bash-interactive-5.3p9/bin NIX_BIN_DIR=/nix/store/0j533v190fjcvb470lnhnhbm4vw4y1k6-lix-2.95.1/bin UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 DYLD_LIBRARY_PATH=/nix/build/nix-19040-1347163742/source/build/lix /nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/bash /nix/build/nix-19040-1347163742/source/build/../tests/functional2/meson-tap-wrap.sh /nix/store/rwcx189vqr6nw6mmb405njc00icqwd2h-python3-3.13.12-env/bin/python3 -m pytest --tap -n auto --maxprocesses=12 --dist=worksteal /nix/build/nix-19040-1347163742/source/tests/functional2

Ok:                61
Fail:              0
Skipped:           8
Timeout:           11

Full log written to /nix/build/nix-19040-1347163742/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 30 packages failed to build:

- lixPackageSets.git.nix-serve-ng
- lixPackageSets.git.nix-serve-ng.doc
- lixPackageSets.latest.colmena (lixPackageSets.lix_2_95.colmena)
- lixPackageSets.latest.lix (lixPackageSets.lix_2_95.lix)
- lixPackageSets.latest.lix.dev (lixPackageSets.lix_2_95.lix.dev)
- lixPackageSets.latest.lix.devdoc (lixPackageSets.lix_2_95.lix.devdoc)
- lixPackageSets.latest.lix.doc (lixPackageSets.lix_2_95.lix.doc)
- lixPackageSets.latest.lix.man (lixPackageSets.lix_2_95.lix.man)
- lixPackageSets.latest.nil (lixPackageSets.lix_2_95.nil)
- lixPackageSets.latest.nix-direnv (lixPackageSets.lix_2_95.nix-direnv)
- lixPackageSets.latest.nix-du (lixPackageSets.lix_2_95.nix-du)
- lixPackageSets.latest.nix-eval-jobs (lixPackageSets.lix_2_95.nix-eval-jobs)
- lixPackageSets.latest.nix-fast-build (lixPackageSets.lix_2_95.nix-fast-build)
- lixPackageSets.latest.nix-fast-build.dist (lixPackageSets.lix_2_95.nix-fast-build.dist)
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.latest.nix-serve-ng (lixPackageSets.lix_2_95.nix-serve-ng)
- lixPackageSets.latest.nix-serve-ng.doc (lixPackageSets.lix_2_95.nix-serve-ng.doc)
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_95.nix-update.dist)
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng)
- lixPackageSets.latest.nixos-rebuild-ng.dist (lixPackageSets.lix_2_95.nixos-rebuild-ng.dist)
- lixPackageSets.latest.nixpkgs-review (lixPackageSets.lix_2_95.nixpkgs-review)
- lixPackageSets.latest.nixpkgs-review.dist (lixPackageSets.lix_2_95.nixpkgs-review.dist)
- lixPackageSets.latest.nixpkgs-reviewFull (lixPackageSets.lix_2_95.nixpkgs-reviewFull)
- lixPackageSets.latest.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_95.nixpkgs-reviewFull.dist)
- lixPackageSets.latest.nurl (lixPackageSets.lix_2_95.nurl)
- lixPackageSets.stable.nix-serve-ng (lixPackageSets.lix_2_94.nix-serve-ng)
- lixPackageSets.stable.nix-serve-ng.doc (lixPackageSets.lix_2_94.nix-serve-ng.doc)
- lixStatic
- lixStatic.dev

  :white_check_mark: 44 packages built:

- lix (lixPackageSets.lix_2_94.lix, lixPackageSets.stable.lix)
- lix.dev (lixPackageSets.lix_2_94.lix.dev, lixPackageSets.stable.lix.dev)
- lix.devdoc (lixPackageSets.lix_2_94.lix.devdoc, lixPackageSets.stable.lix.devdoc)
- lix.doc (lixPackageSets.lix_2_94.lix.doc, lixPackageSets.stable.lix.doc)
- lix.man (lixPackageSets.lix_2_94.lix.man, lixPackageSets.stable.lix.man)
- lixPackageSets.git.colmena
- lixPackageSets.git.lix
- lixPackageSets.git.lix.dev
- lixPackageSets.git.lix.devdoc
- lixPackageSets.git.lix.doc
- lixPackageSets.git.lix.man
- lixPackageSets.git.nil
- lixPackageSets.git.nix-direnv
- lixPackageSets.git.nix-du
- lixPackageSets.git.nix-eval-jobs
- lixPackageSets.git.nix-fast-build
- lixPackageSets.git.nix-fast-build.dist
- lixPackageSets.git.nix-init
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.git.nixos-rebuild-ng.dist
- lixPackageSets.git.nixpkgs-review
- lixPackageSets.git.nixpkgs-review.dist
- lixPackageSets.git.nixpkgs-reviewFull
- lixPackageSets.git.nixpkgs-reviewFull.dist
- lixPackageSets.git.nurl
- lixPackageSets.stable.colmena (lixPackageSets.lix_2_94.colmena)
- lixPackageSets.stable.nil (lixPackageSets.lix_2_94.nil)
- lixPackageSets.stable.nix-direnv (lixPackageSets.lix_2_94.nix-direnv)
- lixPackageSets.stable.nix-du (lixPackageSets.lix_2_94.nix-du)
- lixPackageSets.stable.nix-eval-jobs (lixPackageSets.lix_2_94.nix-eval-jobs)
- lixPackageSets.stable.nix-fast-build (lixPackageSets.lix_2_94.nix-fast-build)
- lixPackageSets.stable.nix-fast-build.dist (lixPackageSets.lix_2_94.nix-fast-build.dist)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_94.nixos-rebuild-ng)
- lixPackageSets.stable.nixos-rebuild-ng.dist (lixPackageSets.lix_2_94.nixos-rebuild-ng.dist)
- lixPackageSets.stable.nixpkgs-review (lixPackageSets.lix_2_94.nixpkgs-review)
- lixPackageSets.stable.nixpkgs-review.dist (lixPackageSets.lix_2_94.nixpkgs-review.dist)
- lixPackageSets.stable.nixpkgs-reviewFull (lixPackageSets.lix_2_94.nixpkgs-reviewFull)
- lixPackageSets.stable.nixpkgs-reviewFull.dist (lixPackageSets.lix_2_94.nixpkgs-reviewFull.dist)
- lixPackageSets.stable.nurl (lixPackageSets.lix_2_94.nurl)

---

Error logs: `aarch64-darwin`

lixPackageSets.git.nix-serve-ng
<pre>[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/build/nix-11068-1205940190/tmp.ZW0VDHGkQI/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/iyxjbfs6kkd9al29jkpd4gs7hs7ggpwp-nix-serve-ng-1.1.0-unstable-2026-03-26 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/9r4vh6iggkxc8lmg2xw8qlgnqfnynq3x-nix-serve-ng-1.1.0-unstable-2026-03-26-doc/share/doc/nix-serve-ng-1.1.0-unstable-2026-03-26 --with-gcc=clang --package-db=/nix/build/nix-11068-1205940190/tmp.ZW0VDHGkQI/package.conf.d --ghc-option=-j3 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping -flix --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/x23jq8vm649pchhxdsdhyrwiqpa9q2ig-libffi-40/lib --extra-lib-dirs=/nix/store/hk9kjbpqsddc5b1iidjf8rlb196jhcvm-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/k4wwcnx04jppw5zc64s88h9b6f84pkwx-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3ph0blg14d19bwrkwv0m39msv18fd4kq-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/g90nicsjrj08j95xr2hbgy2khqbr5b9w-boost-1.89.0-dev/include --extra-lib-dirs=/nix/store/g90nicsjrj08j95xr2hbgy2khqbr5b9w-boost-1.89.0-dev/lib --extra-lib-dirs=/nix/store/pjir3zlpmclmqzmpyqp4kzalppw13yc5-boost-1.89.0/lib --extra-include-dirs=/nix/store/zjdn1gg80k0kqyin9is439ldd8zqib6x-lix-2.96.0-pre-20260408_bc9fb560ac2d-dev/include --extra-lib-dirs=/nix/store/zjdn1gg80k0kqyin9is439ldd8zqib6x-lix-2.96.0-pre-20260408_bc9fb560ac2d-dev/lib --extra-include-dirs=/nix/store/pvz9hvl6r5j47548vgzvgh4hs99ja1h6-boehm-gc-8.2.12-dev/include --extra-lib-dirs=/nix/store/pvz9hvl6r5j47548vgzvgh4hs99ja1h6-boehm-gc-8.2.12-dev/lib --extra-lib-dirs=/nix/store/wbzxg90qf63asxm3jdiz89qfm3n91x9d-boehm-gc-8.2.12/lib --extra-include-dirs=/nix/store/xi7m5jy6y79s5c9nlqz89lvg4gcdvja7-nlohmann_json-3.12.0/include --extra-lib-dirs=/nix/store/hzickc1s6nasvg2j8ljw2a0jrlapv7m1-lix-2.96.0-pre-20260408_bc9fb560ac2d/lib --extra-include-dirs=/nix/store/70mlrvqbsfkh41y2vwdqz6z5y357g2as-zlib-1.3.2-dev/include --extra-lib-dirs=/nix/store/5xsgmqydvmfj1cafcv32pyf2mvm0ix89-zlib-1.3.2/lib --extra-include-dirs=/nix/store/wdzrm4lbnwib21xai3m4x57b9mghimwz-bzip2-1.0.8-dev/include --extra-lib-dirs=/nix/store/wdzrm4lbnwib21xai3m4x57b9mghimwz-bzip2-1.0.8-dev/lib --extra-lib-dirs=/nix/store/fs3gyn653jb6b6bsyj50vg20m2a6gbr2-bzip2-1.0.8/lib --extra-include-dirs=/nix/store/3bg9vly81n5485kk4fax49qrjglnl87n-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/wyxql7maladsv5hhizxj5smkapnsnhk2-zstd-1.5.7-dev/include --extra-lib-dirs=/nix/store/wyxql7maladsv5hhizxj5smkapnsnhk2-zstd-1.5.7-dev/lib --extra-lib-dirs=/nix/store/ff0aj2pp85sl42xvb2w59ynbk1330ygp-zstd-1.5.7/lib --extra-include-dirs=/nix/store/mblxmqpdkk3ppar5qciss5kv8z51c1sx-xz-5.8.3-dev/include --extra-lib-dirs=/nix/store/mblxmqpdkk3ppar5qciss5kv8z51c1sx-xz-5.8.3-dev/lib --extra-lib-dirs=/nix/store/w4pi5ia5drldsbg2m4f1clnali91j82n-xz-5.8.3/lib --extra-include-dirs=/nix/store/w556nwah845yxg9k43ir930h9psxkp1s-icu4c-76.1-dev/include --extra-lib-dirs=/nix/store/w556nwah845yxg9k43ir930h9psxkp1s-icu4c-76.1-dev/lib --extra-lib-dirs=/nix/store/kpwwrk0mfs3m8xmsk22qgnn8p9yfh88y-icu4c-76.1/lib --extra-include-dirs=/nix/store/3iqwdhl9i5kda00bs1jy44c3pn0gb819-brotli-1.2.0-dev/include --extra-lib-dirs=/nix/store/3iqwdhl9i5kda00bs1jy44c3pn0gb819-brotli-1.2.0-dev/lib --extra-lib-dirs=/nix/store/72n4crp92493ly5mls0dy1bcd3y36wpz-brotli-1.2.0-lib/lib --extra-include-dirs=/nix/store/drdsd796645bwphipiq7vdjw4qd3spgm-curl-8.19.0-dev/include --extra-lib-dirs=/nix/store/drdsd796645bwphipiq7vdjw4qd3spgm-curl-8.19.0-dev/lib --extra-include-dirs=/nix/store/78f2zppgspvg7vzihhdwbw54zjry2bbq-krb5-1.22.1-dev/include --extra-lib-dirs=/nix/store/78f2zppgspvg7vzihhdwbw54zjry2bbq-krb5-1.22.1-dev/lib --extra-lib-dirs=/nix/store/bks8zx564grh5j52pvbphsasn7y08p47-krb5-1.22.1-lib/lib --extra-include-dirs=/nix/store/vllc5c4wrm65gbw73hgxspf9w2jzcqc8-nghttp2-1.68.1-dev/include --extra-lib-dirs=/nix/store/vllc5c4wrm65gbw73hgxspf9w2jzcqc8-nghttp2-1.68.1-dev/lib --extra-lib-dirs=/nix/store/v2f86ni7ydk13bmrba7km43gs49crbf3-nghttp2-1.68.1-lib/lib --extra-include-dirs=/nix/store/cy3bnqbihbmxhdzzhsd4kj948lmd67lw-nghttp3-1.15.0-dev/include --extra-lib-dirs=/nix/store/cy3bnqbihbmxhdzzhsd4kj948lmd67lw-nghttp3-1.15.0-dev/lib --extra-lib-dirs=/nix/store/07wq5fj5ikj43il3dmghj4a39698i7cm-nghttp3-1.15.0/lib --extra-include-dirs=/nix/store/xy0rdnrwvip9wsaigwrczkc13jwzn3vq-ngtcp2-1.22.0-dev/include --extra-lib-dirs=/nix/store/xy0rdnrwvip9wsaigwrczkc13jwzn3vq-ngtcp2-1.22.0-dev/lib --extra-lib-dirs=/nix/store/ii7qn8f9jm7iqiv196nss9z1a0zml74z-ngtcp2-1.22.0/lib --extra-include-dirs=/nix/store/2bcv9bh2c2hc1c00pmk87pwwpj5qgvgl-libidn2-2.3.8-dev/include --extra-lib-dirs=/nix/store/2bcv9bh2c2hc1c00pmk87pwwpj5qgvgl-libidn2-2.3.8-dev/lib --extra-lib-dirs=/nix/store/gm13r2bn3x5cacqpv077bq971krlahcx-libidn2-2.3.8/lib --extra-include-dirs=/nix/store/w2zd8g8k3nqp1lg5niwdxnj06p9sdbi9-openssl-3.6.1-dev/include --extra-lib-dirs=/nix/store/w2zd8g8k3nqp1lg5niwdxnj06p9sdbi9-openssl-3.6.1-dev/lib --extra-lib-dirs=/nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib --extra-include-dirs=/nix/store/4i9n9wxmb64c95cj3jlwb702hhpal3ix-libpsl-0.21.5-dev/include --extra-lib-dirs=/nix/store/4i9n9wxmb64c95cj3jlwb702hhpal3ix-libpsl-0.21.5-dev/lib --extra-lib-dirs=/nix/store/lz5jn5k2syqalnq3k9zvp8ssvz1141c0-libpsl-0.21.5/lib --extra-include-dirs=/nix/store/zybcxajlhg9adyl0i9ydmcr045azzk5y-libssh2-1.11.1-dev/include --extra-lib-dirs=/nix/store/zybcxajlhg9adyl0i9ydmcr045azzk5y-libssh2-1.11.1-dev/lib --extra-lib-dirs=/nix/store/zlawg1sj6k91fyl4rwbg6brb8lz9shdh-libssh2-1.11.1/lib --extra-lib-dirs=/nix/store/12mp5fb651ivly10ka3xiz0098fzfp4c-curl-8.19.0/lib --extra-include-dirs=/nix/store/j1mwnhsfhmrdyw8akcx53yxgnjm4d2zi-capnproto-1.4.0/include --extra-lib-dirs=/nix/store/j1mwnhsfhmrdyw8akcx53yxgnjm4d2zi-capnproto-1.4.0/lib --extra-include-dirs=/nix/store/9bq1qgzmxxrq0pakf1zica88753nq4k9-editline-1.17.1-unstable-2025-05-24-dev/include --extra-lib-dirs=/nix/store/9bq1qgzmxxrq0pakf1zica88753nq4k9-editline-1.17.1-unstable-2025-05-24-dev/lib --extra-include-dirs=/nix/store/3zvdi4qy608m82538zp565f57z3lgp0c-ncurses-6.6-dev/include --extra-lib-dirs=/nix/store/3zvdi4qy608m82538zp565f57z3lgp0c-ncurses-6.6-dev/lib --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/hvm3m82n33dfh8yd4fvayapw0klx454k-editline-1.17.1-unstable-2025-05-24/lib --extra-include-dirs=/nix/store/qq40rzigdlnxxznlhpwcjvsh94kaj88p-sqlite-3.51.2-dev/include --extra-lib-dirs=/nix/store/qq40rzigdlnxxznlhpwcjvsh94kaj88p-sqlite-3.51.2-dev/lib --extra-lib-dirs=/nix/store/pd3zpzir56yy600l1iy500y7lw03pcjw-sqlite-3.51.2/lib --extra-include-dirs=/nix/store/fi5bbb8a9sgz79c1kl0zkfpccfyvp44j-gtest-1.17.0-dev/include --extra-lib-dirs=/nix/store/fi5bbb8a9sgz79c1kl0zkfpccfyvp44j-gtest-1.17.0-dev/lib --extra-lib-dirs=/nix/store/gq4a890dyg965f1x6b61h92fdvpbi5db-gtest-1.17.0/lib --extra-include-dirs=/nix/store/1qdwlmjs5chd65yb1gkp07v7s6pz8jlz-libarchive-3.8.6-dev/include --extra-lib-dirs=/nix/store/1qdwlmjs5chd65yb1gkp07v7s6pz8jlz-libarchive-3.8.6-dev/lib --extra-lib-dirs=/nix/store/h8rds72px66vdprl0wf5xcaablhb3n36-libarchive-3.8.6-lib/lib --extra-include-dirs=/nix/store/zix47ygjbyid3d3j2kpakcybrvvlh781-lowdown-3.0.1-dev/include --extra-lib-dirs=/nix/store/zix47ygjbyid3d3j2kpakcybrvvlh781-lowdown-3.0.1-dev/lib --extra-lib-dirs=/nix/store/qjl9kvkkqzik7chxawxncfnpvfldgw8i-lowdown-3.0.1-lib/lib --extra-include-dirs=/nix/store/mrkczrzk806gyk5z28xdp7ky8q02ahqq-rapidcheck-0-unstable-2023-12-14-dev/include --extra-lib-dirs=/nix/store/mrkczrzk806gyk5z28xdp7ky8q02ahqq-rapidcheck-0-unstable-2023-12-14-dev/lib --extra-lib-dirs=/nix/store/l8kpka51bj0zqsmlphwg223vyf90z331-rapidcheck-0-unstable-2023-12-14/lib --extra-include-dirs=/nix/store/b7fzpc5v9ykm6kcl5bsm1jf26264b6ir-toml11-4.4.0/include --extra-lib-dirs=/nix/store/b7fzpc5v9ykm6kcl5bsm1jf26264b6ir-toml11-4.4.0/lib --extra-include-dirs=/nix/store/p515x0i398yww7qaf1s42cyhskgxyr7v-pegtl-3.2.8/include --extra-include-dirs=/nix/store/k0rsygjzcr569j4kffvr4v4i4ad2issq-aws-sdk-cpp-1.11.647-dev/include --extra-lib-dirs=/nix/store/k0rsygjzcr569j4kffvr4v4i4ad2issq-aws-sdk-cpp-1.11.647-dev/lib --extra-include-dirs=/nix/store/n5w9cvb62l6wj6zp4hz5qd7249p9ywh1-aws-crt-cpp-0.34.3-dev/include --extra-lib-dirs=/nix/store/n5w9cvb62l6wj6zp4hz5qd7249p9ywh1-aws-crt-cpp-0.34.3-dev/lib --extra-include-dirs=/nix/store/4kiyp7qf36s4p56h5bn7bbjrk3jnv1qi-aws-c-auth-0.9.1/include --extra-lib-dirs=/nix/store/4kiyp7qf36s4p56h5bn7bbjrk3jnv1qi-aws-c-auth-0.9.1/lib --extra-include-dirs=/nix/store/ls5pga0lfrh9jqgz36kv65r2rcx090qz-aws-c-sdkutils-0.2.4/include --extra-lib-dirs=/nix/store/ls5pga0lfrh9jqgz36kv65r2rcx090qz-aws-c-sdkutils-0.2.4/lib --extra-include-dirs=/nix/store/5rrr74asmyjn6xm9659l90aazcj1s2xx-aws-c-cal-0.9.2/include --extra-lib-dirs=/nix/store/5rrr74asmyjn6xm9659l90aazcj1s2xx-aws-c-cal-0.9.2/lib --extra-include-dirs=/nix/store/kqx57xplc83imvfg1d5j3pz47q51lrdk-aws-c-common-0.12.4/include --extra-lib-dirs=/nix/store/kqx57xplc83imvfg1d5j3pz47q51lrdk-aws-c-common-0.12.4/lib --extra-include-dirs=/nix/store/n4fr9c1798i3zvp2ihwhhig4r76gyyd5-aws-c-compression-0.3.1/include --extra-lib-dirs=/nix/store/n4fr9c1798i3zvp2ihwhhig4r76gyyd5-aws-c-compression-0.3.1/lib --extra-include-dirs=/nix/store/iqms1adh11x21pli81kzvc1bk8yn3ghc-aws-c-event-stream-0.5.7/include --extra-lib-dirs=/nix/store/iqms1adh11x21pli81kzvc1bk8yn3ghc-aws-c-event-stream-0.5.7/lib --extra-include-dirs=/nix/store/wbh27wga6a7f036zdx3vfqa2a46zlany-aws-c-http-0.10.4/include --extra-lib-dirs=/nix/store/wbh27wga6a7f036zdx3vfqa2a46zlany-aws-c-http-0.10.4/lib --extra-include-dirs=/nix/store/0xbcjgmyq1mg6swb1j31gjqm4h5rglhb-aws-c-io-0.22.0/include --extra-lib-dirs=/nix/store/0xbcjgmyq1mg6swb1j31gjqm4h5rglhb-aws-c-io-0.22.0/lib --extra-include-dirs=/nix/store/2bw8ark4q69xiynn72bf5lmp77p9iak6-aws-c-mqtt-0.13.3/include --extra-lib-dirs=/nix/store/2bw8ark4q69xiynn72bf5lmp77p9iak6-aws-c-mqtt-0.13.3/lib --extra-include-dirs=/nix/store/wqyy9yxy2nk4gr3ngxh9qkc9nq6l38xa-aws-c-s3-0.8.7/include --extra-lib-dirs=/nix/store/wqyy9yxy2nk4gr3ngxh9qkc9nq6l38xa-aws-c-s3-0.8.7/lib --extra-include-dirs=/nix/store/yvmnzcp1sl5icfgkap6yb5cynddhp4rw-aws-checksums-0.2.7/include --extra-lib-dirs=/nix/store/yvmnzcp1sl5icfgkap6yb5cynddhp4rw-aws-checksums-0.2.7/lib --extra-include-dirs=/nix/store/28ysqkcqzadifvm69li45pj7ww1dzbsi-s2n-tls-1.7.2-dev/include --extra-lib-dirs=/nix/store/hi7z722f8k86gfc2wv6jlq3svgx7hzhi-s2n-tls-1.7.2/lib --extra-lib-dirs=/nix/store/vf4lzjvsbkk6x5idi8z8l9jlrxhg88jg-aws-crt-cpp-0.34.3/lib --extra-include-dirs=/nix/store/69vjpiwxsvh5xiawywzzyg26d911l0sg-aws-sdk-cpp-1.11.647/include --extra-lib-dirs=/nix/store/69vjpiwxsvh5xiawywzzyg26d911l0sg-aws-sdk-cpp-1.11.647/lib --extra-include-dirs=/nix/store/xrqfzxs1j33s1k2wyj549z46zapqqvf3-atf-0.23/include --extra-lib-dirs=/nix/store/xrqfzxs1j33s1k2wyj549z46zapqqvf3-atf-0.23/lib --extra-include-dirs=/nix/store/j6dfryaids2hhq2vb2i02bij3j2rjbsz-bash-5.3p9-dev/include --extra-lib-dirs=/nix/store/j6dfryaids2hhq2vb2i02bij3j2rjbsz-bash-5.3p9-dev/lib --extra-lib-dirs=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/lib --extra-include-dirs=/nix/store/ppc43dbc6kbp0b7awzswhymkmmklyxm1-lzo-2.10-dev/include --extra-lib-dirs=/nix/store/ppc43dbc6kbp0b7awzswhymkmmklyxm1-lzo-2.10-dev/lib --extra-lib-dirs=/nix/store/5vsifkipas9zs3xk2ijzzn8iq1s4knav-lzo-2.10/lib --extra-include-dirs=/nix/store/dpfzwkn47cs3n8jdf8flk6nqbzmfbngq-libxml2-2.15.1-dev/include --extra-lib-dirs=/nix/store/dpfzwkn47cs3n8jdf8flk6nqbzmfbngq-libxml2-2.15.1-dev/lib --extra-lib-dirs=/nix/store/1ij1f33zqwsbhrkpag7d0yz04p64m2fl-libxml2-2.15.1/lib --extra-include-dirs=/nix/store/jdnh91w8sb8vznwvdf7l094a1zplanbf-doctest-2.5.0/include --extra-lib-dirs=/nix/store/jdnh91w8sb8vznwvdf7l094a1zplanbf-doctest-2.5.0/lib --extra-include-dirs=/nix/store/ass1fi933dri0fc7az3xaxsvjknxnflc-libedit-20251016-3.1-dev/include --extra-lib-dirs=/nix/store/ass1fi933dri0fc7az3xaxsvjknxnflc-libedit-20251016-3.1-dev/lib --extra-lib-dirs=/nix/store/qlvvbwi53chw9gczhvbv3xhlbh5f3h49-libedit-20251016-3.1/lib --extra-include-dirs=/nix/store/p4s52hff711006zp0f8wb9qhx99fp42d-c-ares-1.34.6-dev/include --extra-lib-dirs=/nix/store/p4s52hff711006zp0f8wb9qhx99fp42d-c-ares-1.34.6-dev/lib --extra-lib-dirs=/nix/store/fh0y5ay9yc3hcd075fxl37f9w7gjncb5-c-ares-1.34.6/lib --extra-include-dirs=/nix/store/nzqbvsaqd7zgxd26xl7nvabjn1d5ks9k-libev-4.33/include --extra-lib-dirs=/nix/store/nzqbvsaqd7zgxd26xl7nvabjn1d5ks9k-libev-4.33/lib --extra-include-dirs=/nix/store/2fpaw0f6q4ci82nfg94crmm1k5ij84c9-libunistring-1.4.2-dev/include --extra-include-dirs=/nix/store/rs5sgg28z623sxazizh9jjwmzq3zy2pi-libiconv-1.18/include --extra-lib-dirs=/nix/store/rs5sgg28z623sxazizh9jjwmzq3zy2pi-libiconv-1.18/lib --extra-lib-dirs=/nix/store/qnhq8277jmvppcgkdpwbmlgq642w451y-libunistring-1.4.2/lib --extra-include-dirs=/nix/store/cjbjf9wqpn0r69vv6frl6hibpdz9ifih-libxslt-1.1.45-dev/include --extra-lib-dirs=/nix/store/cjbjf9wqpn0r69vv6frl6hibpdz9ifih-libxslt-1.1.45-dev/lib --extra-lib-dirs=/nix/store/28aw5q2ih6jzr271qbhci4wb2y1h9194-libxslt-1.1.45/lib --extra-include-dirs=/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/include --extra-lib-dirs=/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/lib --extra-include-dirs=/nix/store/7nw1h3riz3zp54kl68wixdz5h1npshr3-libresolv-91-dev/include --extra-lib-dirs=/nix/store/saq1lz2nzryx8p9hvl72yws5hb137wwh-libresolv-91/lib --extra-include-dirs=/nix/store/p1gy09nkzy2jmzh2rbpm0nnmzgsnf613-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/2ynaxndxff0xj75iq38f5fibbkr2z4jf-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/m6sa2abyrx4alvwdvi1plc3kdhnv2g1x-libutil-72/lib
Using Parsec parser
Configuring nix-serve-ng-1.1.0...
Flags chosen: lix=True
Dependency lix-main: using version 2.96.0-dev
Dependency lix-store: using version 2.96.0-dev
Error: Setup:
&#x27;/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin/pkg-config&#x27;
exited with an error:
Package libcpuid was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcpuid.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;libcpuid&#x27;, required by &#x27;lix&#x27;, not found
</pre>

lixPackageSets.latest.lix
<pre>[80/80] 🌕 installcheck - lix:functional2                                                       290/300s   1024 subtests passed
[80/80] 🌖 installcheck - lix:functional2                                                       291/300s   1025 subtests passed
[80/80] 🌗 installcheck - lix:functional2                                                       292/300s   1025 subtests passed
[80/80] 🌘 installcheck - lix:functional2                                                       293/300s   1026 subtests passed
[80/80] 🌑 installcheck - lix:functional2                                                       294/300s   1027 subtests passed
[80/80] 🌒 installcheck - lix:functional2                                                       295/300s   1027 subtests passed
[80/80] 🌓 installcheck - lix:functional2                                                       296/300s   1028 subtests passed
[80/80] 🌔 installcheck - lix:functional2                                                       297/300s   1030 subtests passed
[80/80] 🌕 installcheck - lix:functional2                                                       298/300s   1034 subtests passed
[80/80] 🌖 installcheck - lix:functional2                                                       299/300s   1041 subtests passed
80/80 installcheck - lix:functional2                                             TIMEOUT        300.02s   killed by signal 15 SIGTERM
&gt;&gt;&gt; MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 DYLD_LIBRARY_PATH=/nix/build/nix-11068-1205940169/source/build/lix MESON_TEST_ITERATION=1 LD_LIBRARY_PATH=/nix/build/nix-11068-1205940169/source/build/lix BUILD_TEST_ENV=/nix/store/wnqj0pjgxcwbaj4d1gl37gjc5f1xcvpd-file_cmds-457.140.3/bin:/nix/store/y2val29krd265mc637rnz6hbx2sfd986-shell_cmds-326/bin:/nix/store/i14gv41bab2dqlih58v1fmx721jr1kr2-text_cmds-195/bin UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MALLOC_PERTURB_=92 BUILD_TEST_SHELL=/nix/store/in4yc03diyvs2n2wgf3nva4hbvml8v1j-bash-interactive-5.3p9/bin ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 NIX_BIN_DIR=/nix/store/sgcr145gw8wjb2lv4r7wikxw470wgcsh-lix-2.95.1/bin system=aarch64-darwin /nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash /nix/build/nix-11068-1205940169/source/build/../tests/functional2/meson-tap-wrap.sh /nix/store/lylbfzh4czhwpdaf2mm2nyz48nx7j71v-python3-3.13.12-env/bin/python3 -m pytest --tap -n auto --maxprocesses=12 --dist=worksteal /nix/build/nix-11068-1205940169/source/tests/functional2

Ok:                71
Fail:              0
Skipped:           8
Timeout:           1

Full log written to /nix/build/nix-11068-1205940169/source/build/meson-logs/testlog.txt</pre>

lixPackageSets.stable.nix-serve-ng
<pre>[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/build/nix-11068-1205940174/tmp.YhnnsNWS2P/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/w37709r9zbk587qycy5wl0dlm9vb6mdc-nix-serve-ng-1.1.0-unstable-2026-03-26 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/mjk5yka72781l707xgklq1f6ajm3028d-nix-serve-ng-1.1.0-unstable-2026-03-26-doc/share/doc/nix-serve-ng-1.1.0-unstable-2026-03-26 --with-gcc=clang --package-db=/nix/build/nix-11068-1205940174/tmp.YhnnsNWS2P/package.conf.d --ghc-option=-j3 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping -flix --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/x23jq8vm649pchhxdsdhyrwiqpa9q2ig-libffi-40/lib --extra-lib-dirs=/nix/store/hk9kjbpqsddc5b1iidjf8rlb196jhcvm-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/k4wwcnx04jppw5zc64s88h9b6f84pkwx-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3ph0blg14d19bwrkwv0m39msv18fd4kq-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/g90nicsjrj08j95xr2hbgy2khqbr5b9w-boost-1.89.0-dev/include --extra-lib-dirs=/nix/store/g90nicsjrj08j95xr2hbgy2khqbr5b9w-boost-1.89.0-dev/lib --extra-lib-dirs=/nix/store/pjir3zlpmclmqzmpyqp4kzalppw13yc5-boost-1.89.0/lib --extra-include-dirs=/nix/store/srnssx2rwz0a7cmc5k066ama21p38c5p-lix-2.94.1-dev/include --extra-lib-dirs=/nix/store/srnssx2rwz0a7cmc5k066ama21p38c5p-lix-2.94.1-dev/lib --extra-include-dirs=/nix/store/pvz9hvl6r5j47548vgzvgh4hs99ja1h6-boehm-gc-8.2.12-dev/include --extra-lib-dirs=/nix/store/pvz9hvl6r5j47548vgzvgh4hs99ja1h6-boehm-gc-8.2.12-dev/lib --extra-lib-dirs=/nix/store/wbzxg90qf63asxm3jdiz89qfm3n91x9d-boehm-gc-8.2.12/lib --extra-include-dirs=/nix/store/xi7m5jy6y79s5c9nlqz89lvg4gcdvja7-nlohmann_json-3.12.0/include --extra-lib-dirs=/nix/store/39g4ar6bz8fhraiv507zh3w7723bzb95-lix-2.94.1/lib --extra-include-dirs=/nix/store/70mlrvqbsfkh41y2vwdqz6z5y357g2as-zlib-1.3.2-dev/include --extra-lib-dirs=/nix/store/5xsgmqydvmfj1cafcv32pyf2mvm0ix89-zlib-1.3.2/lib --extra-include-dirs=/nix/store/wdzrm4lbnwib21xai3m4x57b9mghimwz-bzip2-1.0.8-dev/include --extra-lib-dirs=/nix/store/wdzrm4lbnwib21xai3m4x57b9mghimwz-bzip2-1.0.8-dev/lib --extra-lib-dirs=/nix/store/fs3gyn653jb6b6bsyj50vg20m2a6gbr2-bzip2-1.0.8/lib --extra-include-dirs=/nix/store/3bg9vly81n5485kk4fax49qrjglnl87n-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/wyxql7maladsv5hhizxj5smkapnsnhk2-zstd-1.5.7-dev/include --extra-lib-dirs=/nix/store/wyxql7maladsv5hhizxj5smkapnsnhk2-zstd-1.5.7-dev/lib --extra-lib-dirs=/nix/store/ff0aj2pp85sl42xvb2w59ynbk1330ygp-zstd-1.5.7/lib --extra-include-dirs=/nix/store/mblxmqpdkk3ppar5qciss5kv8z51c1sx-xz-5.8.3-dev/include --extra-lib-dirs=/nix/store/mblxmqpdkk3ppar5qciss5kv8z51c1sx-xz-5.8.3-dev/lib --extra-lib-dirs=/nix/store/w4pi5ia5drldsbg2m4f1clnali91j82n-xz-5.8.3/lib --extra-include-dirs=/nix/store/w556nwah845yxg9k43ir930h9psxkp1s-icu4c-76.1-dev/include --extra-lib-dirs=/nix/store/w556nwah845yxg9k43ir930h9psxkp1s-icu4c-76.1-dev/lib --extra-lib-dirs=/nix/store/kpwwrk0mfs3m8xmsk22qgnn8p9yfh88y-icu4c-76.1/lib --extra-include-dirs=/nix/store/3iqwdhl9i5kda00bs1jy44c3pn0gb819-brotli-1.2.0-dev/include --extra-lib-dirs=/nix/store/3iqwdhl9i5kda00bs1jy44c3pn0gb819-brotli-1.2.0-dev/lib --extra-lib-dirs=/nix/store/72n4crp92493ly5mls0dy1bcd3y36wpz-brotli-1.2.0-lib/lib --extra-include-dirs=/nix/store/drdsd796645bwphipiq7vdjw4qd3spgm-curl-8.19.0-dev/include --extra-lib-dirs=/nix/store/drdsd796645bwphipiq7vdjw4qd3spgm-curl-8.19.0-dev/lib --extra-include-dirs=/nix/store/78f2zppgspvg7vzihhdwbw54zjry2bbq-krb5-1.22.1-dev/include --extra-lib-dirs=/nix/store/78f2zppgspvg7vzihhdwbw54zjry2bbq-krb5-1.22.1-dev/lib --extra-lib-dirs=/nix/store/bks8zx564grh5j52pvbphsasn7y08p47-krb5-1.22.1-lib/lib --extra-include-dirs=/nix/store/vllc5c4wrm65gbw73hgxspf9w2jzcqc8-nghttp2-1.68.1-dev/include --extra-lib-dirs=/nix/store/vllc5c4wrm65gbw73hgxspf9w2jzcqc8-nghttp2-1.68.1-dev/lib --extra-lib-dirs=/nix/store/v2f86ni7ydk13bmrba7km43gs49crbf3-nghttp2-1.68.1-lib/lib --extra-include-dirs=/nix/store/cy3bnqbihbmxhdzzhsd4kj948lmd67lw-nghttp3-1.15.0-dev/include --extra-lib-dirs=/nix/store/cy3bnqbihbmxhdzzhsd4kj948lmd67lw-nghttp3-1.15.0-dev/lib --extra-lib-dirs=/nix/store/07wq5fj5ikj43il3dmghj4a39698i7cm-nghttp3-1.15.0/lib --extra-include-dirs=/nix/store/xy0rdnrwvip9wsaigwrczkc13jwzn3vq-ngtcp2-1.22.0-dev/include --extra-lib-dirs=/nix/store/xy0rdnrwvip9wsaigwrczkc13jwzn3vq-ngtcp2-1.22.0-dev/lib --extra-lib-dirs=/nix/store/ii7qn8f9jm7iqiv196nss9z1a0zml74z-ngtcp2-1.22.0/lib --extra-include-dirs=/nix/store/2bcv9bh2c2hc1c00pmk87pwwpj5qgvgl-libidn2-2.3.8-dev/include --extra-lib-dirs=/nix/store/2bcv9bh2c2hc1c00pmk87pwwpj5qgvgl-libidn2-2.3.8-dev/lib --extra-lib-dirs=/nix/store/gm13r2bn3x5cacqpv077bq971krlahcx-libidn2-2.3.8/lib --extra-include-dirs=/nix/store/w2zd8g8k3nqp1lg5niwdxnj06p9sdbi9-openssl-3.6.1-dev/include --extra-lib-dirs=/nix/store/w2zd8g8k3nqp1lg5niwdxnj06p9sdbi9-openssl-3.6.1-dev/lib --extra-lib-dirs=/nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib --extra-include-dirs=/nix/store/4i9n9wxmb64c95cj3jlwb702hhpal3ix-libpsl-0.21.5-dev/include --extra-lib-dirs=/nix/store/4i9n9wxmb64c95cj3jlwb702hhpal3ix-libpsl-0.21.5-dev/lib --extra-lib-dirs=/nix/store/lz5jn5k2syqalnq3k9zvp8ssvz1141c0-libpsl-0.21.5/lib --extra-include-dirs=/nix/store/zybcxajlhg9adyl0i9ydmcr045azzk5y-libssh2-1.11.1-dev/include --extra-lib-dirs=/nix/store/zybcxajlhg9adyl0i9ydmcr045azzk5y-libssh2-1.11.1-dev/lib --extra-lib-dirs=/nix/store/zlawg1sj6k91fyl4rwbg6brb8lz9shdh-libssh2-1.11.1/lib --extra-lib-dirs=/nix/store/12mp5fb651ivly10ka3xiz0098fzfp4c-curl-8.19.0/lib --extra-include-dirs=/nix/store/j1mwnhsfhmrdyw8akcx53yxgnjm4d2zi-capnproto-1.4.0/include --extra-lib-dirs=/nix/store/j1mwnhsfhmrdyw8akcx53yxgnjm4d2zi-capnproto-1.4.0/lib --extra-include-dirs=/nix/store/9bq1qgzmxxrq0pakf1zica88753nq4k9-editline-1.17.1-unstable-2025-05-24-dev/include --extra-lib-dirs=/nix/store/9bq1qgzmxxrq0pakf1zica88753nq4k9-editline-1.17.1-unstable-2025-05-24-dev/lib --extra-include-dirs=/nix/store/3zvdi4qy608m82538zp565f57z3lgp0c-ncurses-6.6-dev/include --extra-lib-dirs=/nix/store/3zvdi4qy608m82538zp565f57z3lgp0c-ncurses-6.6-dev/lib --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/hvm3m82n33dfh8yd4fvayapw0klx454k-editline-1.17.1-unstable-2025-05-24/lib --extra-include-dirs=/nix/store/qq40rzigdlnxxznlhpwcjvsh94kaj88p-sqlite-3.51.2-dev/include --extra-lib-dirs=/nix/store/qq40rzigdlnxxznlhpwcjvsh94kaj88p-sqlite-3.51.2-dev/lib --extra-lib-dirs=/nix/store/pd3zpzir56yy600l1iy500y7lw03pcjw-sqlite-3.51.2/lib --extra-include-dirs=/nix/store/fi5bbb8a9sgz79c1kl0zkfpccfyvp44j-gtest-1.17.0-dev/include --extra-lib-dirs=/nix/store/fi5bbb8a9sgz79c1kl0zkfpccfyvp44j-gtest-1.17.0-dev/lib --extra-lib-dirs=/nix/store/gq4a890dyg965f1x6b61h92fdvpbi5db-gtest-1.17.0/lib --extra-include-dirs=/nix/store/1qdwlmjs5chd65yb1gkp07v7s6pz8jlz-libarchive-3.8.6-dev/include --extra-lib-dirs=/nix/store/1qdwlmjs5chd65yb1gkp07v7s6pz8jlz-libarchive-3.8.6-dev/lib --extra-lib-dirs=/nix/store/h8rds72px66vdprl0wf5xcaablhb3n36-libarchive-3.8.6-lib/lib --extra-include-dirs=/nix/store/zix47ygjbyid3d3j2kpakcybrvvlh781-lowdown-3.0.1-dev/include --extra-lib-dirs=/nix/store/zix47ygjbyid3d3j2kpakcybrvvlh781-lowdown-3.0.1-dev/lib --extra-lib-dirs=/nix/store/qjl9kvkkqzik7chxawxncfnpvfldgw8i-lowdown-3.0.1-lib/lib --extra-include-dirs=/nix/store/mrkczrzk806gyk5z28xdp7ky8q02ahqq-rapidcheck-0-unstable-2023-12-14-dev/include --extra-lib-dirs=/nix/store/mrkczrzk806gyk5z28xdp7ky8q02ahqq-rapidcheck-0-unstable-2023-12-14-dev/lib --extra-lib-dirs=/nix/store/l8kpka51bj0zqsmlphwg223vyf90z331-rapidcheck-0-unstable-2023-12-14/lib --extra-include-dirs=/nix/store/b7fzpc5v9ykm6kcl5bsm1jf26264b6ir-toml11-4.4.0/include --extra-lib-dirs=/nix/store/b7fzpc5v9ykm6kcl5bsm1jf26264b6ir-toml11-4.4.0/lib --extra-include-dirs=/nix/store/p515x0i398yww7qaf1s42cyhskgxyr7v-pegtl-3.2.8/include --extra-include-dirs=/nix/store/k0rsygjzcr569j4kffvr4v4i4ad2issq-aws-sdk-cpp-1.11.647-dev/include --extra-lib-dirs=/nix/store/k0rsygjzcr569j4kffvr4v4i4ad2issq-aws-sdk-cpp-1.11.647-dev/lib --extra-include-dirs=/nix/store/n5w9cvb62l6wj6zp4hz5qd7249p9ywh1-aws-crt-cpp-0.34.3-dev/include --extra-lib-dirs=/nix/store/n5w9cvb62l6wj6zp4hz5qd7249p9ywh1-aws-crt-cpp-0.34.3-dev/lib --extra-include-dirs=/nix/store/4kiyp7qf36s4p56h5bn7bbjrk3jnv1qi-aws-c-auth-0.9.1/include --extra-lib-dirs=/nix/store/4kiyp7qf36s4p56h5bn7bbjrk3jnv1qi-aws-c-auth-0.9.1/lib --extra-include-dirs=/nix/store/ls5pga0lfrh9jqgz36kv65r2rcx090qz-aws-c-sdkutils-0.2.4/include --extra-lib-dirs=/nix/store/ls5pga0lfrh9jqgz36kv65r2rcx090qz-aws-c-sdkutils-0.2.4/lib --extra-include-dirs=/nix/store/5rrr74asmyjn6xm9659l90aazcj1s2xx-aws-c-cal-0.9.2/include --extra-lib-dirs=/nix/store/5rrr74asmyjn6xm9659l90aazcj1s2xx-aws-c-cal-0.9.2/lib --extra-include-dirs=/nix/store/kqx57xplc83imvfg1d5j3pz47q51lrdk-aws-c-common-0.12.4/include --extra-lib-dirs=/nix/store/kqx57xplc83imvfg1d5j3pz47q51lrdk-aws-c-common-0.12.4/lib --extra-include-dirs=/nix/store/n4fr9c1798i3zvp2ihwhhig4r76gyyd5-aws-c-compression-0.3.1/include --extra-lib-dirs=/nix/store/n4fr9c1798i3zvp2ihwhhig4r76gyyd5-aws-c-compression-0.3.1/lib --extra-include-dirs=/nix/store/iqms1adh11x21pli81kzvc1bk8yn3ghc-aws-c-event-stream-0.5.7/include --extra-lib-dirs=/nix/store/iqms1adh11x21pli81kzvc1bk8yn3ghc-aws-c-event-stream-0.5.7/lib --extra-include-dirs=/nix/store/wbh27wga6a7f036zdx3vfqa2a46zlany-aws-c-http-0.10.4/include --extra-lib-dirs=/nix/store/wbh27wga6a7f036zdx3vfqa2a46zlany-aws-c-http-0.10.4/lib --extra-include-dirs=/nix/store/0xbcjgmyq1mg6swb1j31gjqm4h5rglhb-aws-c-io-0.22.0/include --extra-lib-dirs=/nix/store/0xbcjgmyq1mg6swb1j31gjqm4h5rglhb-aws-c-io-0.22.0/lib --extra-include-dirs=/nix/store/2bw8ark4q69xiynn72bf5lmp77p9iak6-aws-c-mqtt-0.13.3/include --extra-lib-dirs=/nix/store/2bw8ark4q69xiynn72bf5lmp77p9iak6-aws-c-mqtt-0.13.3/lib --extra-include-dirs=/nix/store/wqyy9yxy2nk4gr3ngxh9qkc9nq6l38xa-aws-c-s3-0.8.7/include --extra-lib-dirs=/nix/store/wqyy9yxy2nk4gr3ngxh9qkc9nq6l38xa-aws-c-s3-0.8.7/lib --extra-include-dirs=/nix/store/yvmnzcp1sl5icfgkap6yb5cynddhp4rw-aws-checksums-0.2.7/include --extra-lib-dirs=/nix/store/yvmnzcp1sl5icfgkap6yb5cynddhp4rw-aws-checksums-0.2.7/lib --extra-include-dirs=/nix/store/28ysqkcqzadifvm69li45pj7ww1dzbsi-s2n-tls-1.7.2-dev/include --extra-lib-dirs=/nix/store/hi7z722f8k86gfc2wv6jlq3svgx7hzhi-s2n-tls-1.7.2/lib --extra-lib-dirs=/nix/store/vf4lzjvsbkk6x5idi8z8l9jlrxhg88jg-aws-crt-cpp-0.34.3/lib --extra-include-dirs=/nix/store/69vjpiwxsvh5xiawywzzyg26d911l0sg-aws-sdk-cpp-1.11.647/include --extra-lib-dirs=/nix/store/69vjpiwxsvh5xiawywzzyg26d911l0sg-aws-sdk-cpp-1.11.647/lib --extra-include-dirs=/nix/store/xrqfzxs1j33s1k2wyj549z46zapqqvf3-atf-0.23/include --extra-lib-dirs=/nix/store/xrqfzxs1j33s1k2wyj549z46zapqqvf3-atf-0.23/lib --extra-include-dirs=/nix/store/j6dfryaids2hhq2vb2i02bij3j2rjbsz-bash-5.3p9-dev/include --extra-lib-dirs=/nix/store/j6dfryaids2hhq2vb2i02bij3j2rjbsz-bash-5.3p9-dev/lib --extra-lib-dirs=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/lib --extra-include-dirs=/nix/store/ppc43dbc6kbp0b7awzswhymkmmklyxm1-lzo-2.10-dev/include --extra-lib-dirs=/nix/store/ppc43dbc6kbp0b7awzswhymkmmklyxm1-lzo-2.10-dev/lib --extra-lib-dirs=/nix/store/5vsifkipas9zs3xk2ijzzn8iq1s4knav-lzo-2.10/lib --extra-include-dirs=/nix/store/dpfzwkn47cs3n8jdf8flk6nqbzmfbngq-libxml2-2.15.1-dev/include --extra-lib-dirs=/nix/store/dpfzwkn47cs3n8jdf8flk6nqbzmfbngq-libxml2-2.15.1-dev/lib --extra-lib-dirs=/nix/store/1ij1f33zqwsbhrkpag7d0yz04p64m2fl-libxml2-2.15.1/lib --extra-include-dirs=/nix/store/jdnh91w8sb8vznwvdf7l094a1zplanbf-doctest-2.5.0/include --extra-lib-dirs=/nix/store/jdnh91w8sb8vznwvdf7l094a1zplanbf-doctest-2.5.0/lib --extra-include-dirs=/nix/store/ass1fi933dri0fc7az3xaxsvjknxnflc-libedit-20251016-3.1-dev/include --extra-lib-dirs=/nix/store/ass1fi933dri0fc7az3xaxsvjknxnflc-libedit-20251016-3.1-dev/lib --extra-lib-dirs=/nix/store/qlvvbwi53chw9gczhvbv3xhlbh5f3h49-libedit-20251016-3.1/lib --extra-include-dirs=/nix/store/p4s52hff711006zp0f8wb9qhx99fp42d-c-ares-1.34.6-dev/include --extra-lib-dirs=/nix/store/p4s52hff711006zp0f8wb9qhx99fp42d-c-ares-1.34.6-dev/lib --extra-lib-dirs=/nix/store/fh0y5ay9yc3hcd075fxl37f9w7gjncb5-c-ares-1.34.6/lib --extra-include-dirs=/nix/store/nzqbvsaqd7zgxd26xl7nvabjn1d5ks9k-libev-4.33/include --extra-lib-dirs=/nix/store/nzqbvsaqd7zgxd26xl7nvabjn1d5ks9k-libev-4.33/lib --extra-include-dirs=/nix/store/2fpaw0f6q4ci82nfg94crmm1k5ij84c9-libunistring-1.4.2-dev/include --extra-include-dirs=/nix/store/rs5sgg28z623sxazizh9jjwmzq3zy2pi-libiconv-1.18/include --extra-lib-dirs=/nix/store/rs5sgg28z623sxazizh9jjwmzq3zy2pi-libiconv-1.18/lib --extra-lib-dirs=/nix/store/qnhq8277jmvppcgkdpwbmlgq642w451y-libunistring-1.4.2/lib --extra-include-dirs=/nix/store/cjbjf9wqpn0r69vv6frl6hibpdz9ifih-libxslt-1.1.45-dev/include --extra-lib-dirs=/nix/store/cjbjf9wqpn0r69vv6frl6hibpdz9ifih-libxslt-1.1.45-dev/lib --extra-lib-dirs=/nix/store/28aw5q2ih6jzr271qbhci4wb2y1h9194-libxslt-1.1.45/lib --extra-include-dirs=/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/include --extra-lib-dirs=/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/lib --extra-include-dirs=/nix/store/7nw1h3riz3zp54kl68wixdz5h1npshr3-libresolv-91-dev/include --extra-lib-dirs=/nix/store/saq1lz2nzryx8p9hvl72yws5hb137wwh-libresolv-91/lib --extra-include-dirs=/nix/store/p1gy09nkzy2jmzh2rbpm0nnmzgsnf613-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/2ynaxndxff0xj75iq38f5fibbkr2z4jf-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/m6sa2abyrx4alvwdvi1plc3kdhnv2g1x-libutil-72/lib
Using Parsec parser
Configuring nix-serve-ng-1.1.0...
Flags chosen: lix=True
Dependency lix-main: using version 2.94.1
Dependency lix-store: using version 2.94.1
Error: Setup:
&#x27;/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin/pkg-config&#x27;
exited with an error:
Package libcpuid was not found in the pkg-config search path.
Perhaps you should add the directory containing `libcpuid.pc&#x27;
to the PKG_CONFIG_PATH environment variable
Package &#x27;libcpuid&#x27;, required by &#x27;lix-util&#x27;, not found
</pre>

It was weird that I couldn't reproduce the issues with some packages on my machine (I tested with `pkgs.lix` on my `x86_64-linux` NixOS and the build succeeded). I have no idea why the build would fail even if I only added a single parameter that could hardly result in those errors.
