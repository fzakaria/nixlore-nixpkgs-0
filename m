From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: 2.19.2 -> 2.20.0
Date: Wed, 01 Apr 2026 00:09:10 +0000
Message-ID: <504914.c4166500235@nixpkgs.nixlore.dev>
In-Reply-To: <504914@nixpkgs.nixlore.dev>
References: <504914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504914#issuecomment-4166500235
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┃        Output paths:
┃          /nix/store/0xxybi98a3vgrazgl1j0547yg36ivil7-python3.13-pytest-xdist-3.8.0-dist
┃          /nix/store/asrjgw2c44v7afghzzyscx9n0f8dp23w-python3.13-pytest-xdist-3.8.0
┃        Last 25 log lines:
┃        > ================== xdist: maximum crashed workers reached: 3 ===================
┃        > =========================== short test summary info ============================
┃        > FAILED test_max_worker_restart_tests_queued.py::test[0] - worker 'gw0' crashe...
┃        > FAILED test_max_worker_restart_tests_queued.py::test[2] - worker 'gw1' crashe...
┃        > FAILED test_max_worker_restart_tests_queued.py::test[4] - worker 'gw2' crashe...
┃        > FAILED test_max_worker_restart_tests_queued.py::test[8] - worker 'gw3' crashe...
┃        > FAILED test_max_worker_restart_tests_queued.py::test[1] - worker 'gw4' crashe...
┃        > ============================== 5 failed in 1.15s ===============================
┃        > =========================== short test summary info ============================
┃        > SKIPPED [1] testing/acceptance_test.py:805: pytest 9.0.2 does not have the pytest_warning_captured hook.
┃        > SKIPPED [3] ../../nix/store/8fmvbhcgv1s8zy9nbaxvbmc2iyk4brll-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/pytester.py:…
┃        > SKIPPED [1] testing/test_plugin.py:116: could not import 'psutil': No module named 'psutil'
┃        > SKIPPED [1] testing/test_workermanage.py:357: no 'gspecs' option found
┃        > XFAIL testing/acceptance_test.py::test_terminate_on_hangingnode
┃        > XFAIL testing/acceptance_test.py::test_session_hooks - [NOTRUN] works if run outside test suite
┃        > XFAIL testing/acceptance_test.py::TestDistEach::test_simple_diffoutput - [NOTRUN] other python versions might not have pytest installed
┃        > XFAIL testing/acceptance_test.py::TestNodeFailure::test_each_multiple - #20: xdist race condition on node restart
┃        > XFAIL testing/test_dsession.py::TestDistReporter::test_rsync_printing
┃        > XFAIL testing/test_dsession.py::test_pytest_issue419 - duplicate test ids not supported yet
┃        > XFAIL testing/test_looponfail.py::TestLooponFailing::test_looponfail_removed_test - broken by pytest 3.1+
┃        > XFAIL testing/test_remote.py::TestWorkerInteractor::test_happy_run_events_converted - implement a simple test for event production
┃        > XFAIL testing/test_workermanage.py::TestNodeManager::test_rsync_roots_no_roots - [NOTRUN]
┃        > XFAIL testing/test_workermanage.py::test_unserialize_warning_msg[Nested] - Nested warning classes are not supported.
┃        > FAILED testing/acceptance_test.py::TestNodeFailure::test_max_worker_restart_tests_queued - Failed: nomatch: 'replacing crashed worker*'
┃        > ============ 1 failed, 184 passed, 6 skipped, 10 xfailed in 24.25s =============
```
while building `passthru.tests.check` :eyes:
