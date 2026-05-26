From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq: 2.0.1 -> 2.1.0
Date: Tue, 26 May 2026 16:02:34 +0000
Message-ID: <524033.c4545941747@nixpkgs.nixlore.dev>
In-Reply-To: <524033@nixpkgs.nixlore.dev>
References: <524033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524033#issuecomment-4545941747
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524033`
Commit: [`242c98b4f59f6c7489ef8839210f878c3a2d1ee0`](https://github.com/NixOS/nixpkgs/commit/242c98b4f59f6c7489ef8839210f878c3a2d1ee0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/242c98b4f59f6c7489ef8839210f878c3a2d1ee0..pull/524033/head))
Merge: [`be4c2072a557de9f5d6f53f6de384efe4986df2f`](https://github.com/NixOS/nixpkgs/commit/be4c2072a557de9f5d6f53f6de384efe4986df2f)

Logs: https://github.com/LisaScheers/nixpkgs-review-gha/actions/runs/26459261895

---
### `x86_64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

  :white_check_mark: 6 packages built:

- python313Packages.dramatiq
- python313Packages.dramatiq-eager-broker
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-eager-broker
- python314Packages.periodiq

---

python313Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/667qy0z8lziwxgrkni4iryky3jh4gr0f-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/667qy0z8lziwxgrkni4iryky3jh4gr0f-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-13018-4112668599/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;0b9f680d-0b00-4075-82f1-d6152d3ca7d8&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 16:01:51,442] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 16:01:51,756] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
================== 1 failed, 23 passed, 11 skipped in 11.34s ===================</pre>

python314Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/9isldhkdf1l54hjid9zgkb1nk13pmjh9-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/9isldhkdf1l54hjid9zgkb1nk13pmjh9-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-13018-4112668602/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;3c0fcf0d-3bf7-4fce-b69f-5ed1ef04f45b&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 16:01:59,805] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 16:02:00,247] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
================== 1 failed, 23 passed, 11 skipped in 11.41s ===================</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

  :white_check_mark: 6 packages built:

- python313Packages.dramatiq
- python313Packages.dramatiq-eager-broker
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-eager-broker
- python314Packages.periodiq

---

python313Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/zck3xkh1lf4lc260b2pr3pmdypwsc1ix-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/zck3xkh1lf4lc260b2pr3pmdypwsc1ix-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-5160-120604302/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;f59a4a07-dd35-4395-98ff-dcb382e2a96e&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 15:59:51,635] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 15:59:51,964] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
================== 1 failed, 23 passed, 11 skipped in 11.58s ===================</pre>

python314Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/g2z9jakwdfy91fha384kiqwzs1vrj1xr-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/g2z9jakwdfy91fha384kiqwzs1vrj1xr-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-5160-120604305/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;75882299-7ec1-4cb6-b2f1-20f7e4844f5b&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 15:59:54,531] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 15:59:54,878] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
================== 1 failed, 23 passed, 11 skipped in 11.07s ===================</pre>
