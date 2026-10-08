From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bryanhonof/azure cli extensions ml
Date: Thu, 08 Oct 2026 14:49:47 +0000
Message-ID: <571719.c6062501957@nixpkgs.nixlore.dev>
In-Reply-To: <571719@nixpkgs.nixlore.dev>
References: <571719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571719#issuecomment-6062501957
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571719`
Commit: `449d4a5aa636c68552746cfdf8d2ce96ad704d80`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- esphome-device-builder

  :white_check_mark: 9 packages built:

- azure-cli-extensions.ml
- esphome
- meshtasticd
- platformio (platformio-chrootenv)
- platformio-core
- python313Packages.azure-mgmt-resourcegraph
- python313Packages.marshmallow_3
- python314Packages.azure-mgmt-resourcegraph
- python314Packages.marshmallow_3

---
### `aarch64-linux`

  :x: 1 package failed to build:

- esphome-device-builder

  :white_check_mark: 9 packages built:

- azure-cli-extensions.ml
- esphome
- meshtasticd
- platformio (platformio-chrootenv)
- platformio-core
- python313Packages.azure-mgmt-resourcegraph
- python313Packages.marshmallow_3
- python314Packages.azure-mgmt-resourcegraph
- python314Packages.marshmallow_3

---

esphome-device-builder
<pre>tests/helpers/test_orphan_reaper.py:33: AssertionError
=============================== warnings summary ===============================
tests/helpers/test_orphan_reaper.py::test_reaps_zombie_on_second_scan
tests/helpers/test_orphan_reaper.py::test_excluded_zombie_is_never_reaped
  /build/source/tests/helpers/test_orphan_reaper.py:20: DeprecationWarning: This process (pid=4502) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/helpers/test_orphan_reaper.py::test_reaper_loop_work_carries_pending
  /build/source/tests/helpers/test_orphan_reaper.py:20: DeprecationWarning: This process (pid=4499) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/helpers/test_orphan_reaper.py::test_prepare_probes_children_listing - assert False is True
FAILED tests/helpers/test_orphan_reaper.py::test_reaps_zombie_on_second_scan - AssertionError: child never became a zombie
FAILED tests/helpers/test_orphan_reaper.py::test_reaper_loop_work_carries_pending - AssertionError: child never became a zombie
FAILED tests/helpers/test_orphan_reaper.py::test_excluded_zombie_is_never_reaped - AssertionError: child never became a zombie
====== 4 failed, 8650 passed, 19 skipped, 3 warnings in 127.35s (0:02:07) ======
[nixbuild.net] Build 12391876 finished in 4 minutes with status &#x27;build_failed&#x27;. Max memory usage was 2.5 of 7.0 GB. Average CPU utilization was 61% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/12391876?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYg49vM4gYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMSr9AUSJAgAEiCklfq53KTflzbrv5SMOJMBuO-hyjCo30rpArk5Mx8YmhpAwCDKRkTE2DEJzQyGTxmlWFHrdR2eekhYm9Z97T9ihGkcT3JjsVutLRul59gszWnpdrjWuRWUjmmTG2YZAhvLACIiCiBIXE7e2gnWTY_VCw3AdVoGMND32QxZF2mY1iHcuuI_UA==
[nixbuild.net] Omitted 161 live build log lines (27451 bytes) because the client could not keep up; stored build logs were not truncated.</pre>

---

esphome-device-builder
<pre>tests/helpers/test_orphan_reaper.py:33: AssertionError
=============================== warnings summary ===============================
tests/helpers/test_orphan_reaper.py::test_reaps_zombie_on_second_scan
tests/helpers/test_orphan_reaper.py::test_reaper_loop_work_carries_pending
  /build/source/tests/helpers/test_orphan_reaper.py:20: DeprecationWarning: This process (pid=4499) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/helpers/test_orphan_reaper.py::test_excluded_zombie_is_never_reaped
  /build/source/tests/helpers/test_orphan_reaper.py:20: DeprecationWarning: This process (pid=4502) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/helpers/test_orphan_reaper.py::test_reaps_zombie_on_second_scan - AssertionError: child never became a zombie
FAILED tests/helpers/test_orphan_reaper.py::test_prepare_probes_children_listing - assert False is True
FAILED tests/helpers/test_orphan_reaper.py::test_excluded_zombie_is_never_reaped - AssertionError: child never became a zombie
FAILED tests/helpers/test_orphan_reaper.py::test_reaper_loop_work_carries_pending - AssertionError: child never became a zombie
====== 4 failed, 8650 passed, 19 skipped, 3 warnings in 173.42s (0:02:53) ======
[nixbuild.net] Build 12391882 finished in 4 minutes with status &#x27;build_failed&#x27;. Max memory usage was 2.5 of 7.0 GB. Average CPU utilization was 76% of 2 CPUs. See this link for more details and logs: https://nixbuild.net/builds/12391882?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxDaBiINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgm93M4gYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEMqr9AUSJAgAEiDeMuEizzZH2g0jb_sPpQTX56Dg8Fz0B-03S_KkxpIrOxpANJDoDVzfrilyLZXwtisVySCLxOtQ08U7divfOYkaKr-CTQ_LhOPv9sS23g3qvmjrb_arCrsoKDFIJrD_1nX4DCIiCiBcbtLlSO6XHIKmbwh0U0BOLVlQy6WSYxz-bKTOvbGZSQ==
[nixbuild.net] Omitted 670 live build log lines (107404 bytes) because the client could not keep up; stored build logs were not truncated.</pre>
