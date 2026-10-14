From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 5.4.0 -> 5.5.0
Date: Wed, 14 Oct 2026 22:33:41 +0000
Message-ID: <573394.c6180009128@nixpkgs.nixlore.dev>
In-Reply-To: <573394@nixpkgs.nixlore.dev>
References: <573394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573394#issuecomment-6180009128
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573394`
Commit: `43a11ef31e20b295ff8d53ae787e408bf0c8dd85`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- esphome-device-builder

  ✅ 17 packages built:

- esptool
- nomadnet
- lxmf
- python313Packages.lxmf
- python314Packages.lxmf
- python313Packages.lxst
- python314Packages.lxst
- python314Packages.rns
- python313Packages.nomadnet
- rnmon
- python314Packages.nomadnet
- rnsapi
- reticulated
- python313Packages.rns
- rns
- esphome
- sideband

---

esphome-device-builder
<pre>      raise BlockingError(func_name)
  blockbuster.blockbuster.BlockingError: Blocking call to os.path.samestat

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

tests/helpers/test_orphan_reaper.py::test_excluded_zombie_is_never_reaped
tests/helpers/test_orphan_reaper.py::test_reaper_loop_work_carries_pending
  /build/source/tests/helpers/test_orphan_reaper.py:20: DeprecationWarning: This process (pid=4513) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/helpers/test_orphan_reaper.py::test_reaps_zombie_on_second_scan
  /build/source/tests/helpers/test_orphan_reaper.py:20: DeprecationWarning: This process (pid=4501) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/helpers/test_standalone_import.py::test_helpers_import_standalone - Failed: Timeout (&gt;30.0s) from pytest-timeout.
FAILED tests/test_ping_loop_pause.py::test_ping_loop_survives_a_raising_ping_sweep - Failed: timed out waiting for two sweeps
====== 2 failed, 8652 passed, 19 skipped, 4 warnings in 336.29s (0:05:36) ======</pre>
