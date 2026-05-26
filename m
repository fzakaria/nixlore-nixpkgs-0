From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq: 2.0.1 -> 2.1.0
Date: Tue, 26 May 2026 01:19:32 +0000
Message-ID: <524033.c4538768804@nixpkgs.nixlore.dev>
In-Reply-To: <524033@nixpkgs.nixlore.dev>
References: <524033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524033#issuecomment-4538768804
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524033`
Commit: [`242c98b4f59f6c7489ef8839210f878c3a2d1ee0`](https://github.com/NixOS/nixpkgs/commit/242c98b4f59f6c7489ef8839210f878c3a2d1ee0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/242c98b4f59f6c7489ef8839210f878c3a2d1ee0..pull/524033/head))
Merge: [`f736d5294a8a9ae16351a54340c28fa49c1ade73`](https://github.com/NixOS/nixpkgs/commit/f736d5294a8a9ae16351a54340c28fa49c1ade73)

Logs: https://github.com/LisaScheers/nixpkgs-review-gha/actions/runs/26426426635

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- fittrackee
- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

  :white_check_mark: 10 packages built:

- authentik
- canaille
- python313Packages.dramatiq
- python313Packages.dramatiq-eager-broker
- python313Packages.flask-dramatiq
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-eager-broker
- python314Packages.flask-dramatiq
- python314Packages.periodiq

---

python313Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/2y5j23wkd5h15c2zk25frgnankj8i0pj-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/2y5j23wkd5h15c2zk25frgnankj8i0pj-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;5fa6a0f0-76e6-4fb0-a035-22dfd0fc3665&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 01:09:41,062] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 01:09:41,226] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
=================== 1 failed, 23 passed, 11 skipped in 8.60s ===================</pre>

python314Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/gw4bcrq8kd95gyh8yb8yy36q18vj9wmk-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/gw4bcrq8kd95gyh8yb8yy36q18vj9wmk-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;39389b51-70b4-4436-bd81-7dd747227632&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 01:13:46,559] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 01:13:46,727] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
=================== 1 failed, 23 passed, 11 skipped in 9.05s ===================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- authentik
- fittrackee
- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

  :white_check_mark: 9 packages built:

- canaille
- python313Packages.dramatiq
- python313Packages.dramatiq-eager-broker
- python313Packages.flask-dramatiq
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-eager-broker
- python314Packages.flask-dramatiq
- python314Packages.periodiq

---

python313Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/cw0l3cq95hq22jjdymh42awzs57pwv38-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/cw0l3cq95hq22jjdymh42awzs57pwv38-python3.13-dramatiq-2.1.0/lib/python3.13/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;ee2591d2-90d0-4bb5-b577-af041cf0d051&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 01:09:22,591] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 01:09:22,777] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
=================== 1 failed, 23 passed, 11 skipped in 8.38s ===================</pre>

python314Packages.dramatiq-abort
<pre>Traceback (most recent call last):
  File &quot;/nix/store/ixxl465vbbvrkxxx7bgyz93794k0p5lz-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/worker.py&quot;, line 540, in process_message
    res = actor(*message.args, **message.kwargs)
  File &quot;/nix/store/ixxl465vbbvrkxxx7bgyz93794k0p5lz-python3.14-dramatiq-2.1.0/lib/python3.14/site-packages/dramatiq/actor.py&quot;, line 194, in __call__
    return self.fn(*args, **kwargs)
           ~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_abortable.py&quot;, line 292, in abort_with_delay
    time.sleep(0.1)
    ~~~~~~~~~~^^^^^
dramatiq_abort.abort_manager.Abort
WARNING  dramatiq.middleware.retries.Retries:retries.py:123 Retries exceeded for message &#x27;e3cd829c-f8bc-483a-b9e4-41221bb3c409&#x27;.
--------------------------- Captured stderr teardown ---------------------------
[2026-05-26 01:11:58,590] [MainThread] [dramatiq.worker.Worker] [INFO] Shutting down...
[2026-05-26 01:11:58,725] [MainThread] [dramatiq.worker.Worker] [INFO] Worker has been shut down.
---------------------------- Captured log teardown -----------------------------
INFO     dramatiq.worker.Worker:worker.py:149 Shutting down...
INFO     dramatiq.worker.Worker:worker.py:187 Worker has been shut down.
=========================== short test summary info ============================
FAILED tests/test_abortable.py::test_abort_polling - dramatiq_abort.abort_manager.Abort
=================== 1 failed, 23 passed, 11 skipped in 8.70s ===================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.dramatiq
- python313Packages.dramatiq-abort
- python313Packages.dramatiq-eager-broker
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-eager-broker
- python314Packages.periodiq

---

python313Packages.dramatiq
<pre>                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/blocking_connection.py:435: in _create_connection
    ioloop = select_connection.IOLoop()
             ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:374: in __init__
    self._poller = self._get_poller(self._get_remaining_interval,
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:421: in _get_poller
    poller = KQueuePoller(**kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:1030: in __init__
    super(KQueuePoller, self).__init__(get_wait_seconds, process_timeouts)
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:626: in __init__
    self._r_interrupt, self._w_interrupt = self._get_interrupt_pair()
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:916: in _get_interrupt_pair
    return pika.compat._nonblocking_socketpair()  # pylint: disable=W0212
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/v7mj9r0zzpbbbakxdnj4pqyl0rc69m2h-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/compat.py:242: in _nonblocking_socketpair
    lsock.bind((host, 0))
E   PermissionError: [Errno 1] Operation not permitted</pre>

python314Packages.dramatiq
<pre>                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/blocking_connection.py:435: in _create_connection
    ioloop = select_connection.IOLoop()
             ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:374: in __init__
    self._poller = self._get_poller(self._get_remaining_interval,
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:421: in _get_poller
    poller = KQueuePoller(**kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:1030: in __init__
    super(KQueuePoller, self).__init__(get_wait_seconds, process_timeouts)
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:626: in __init__
    self._r_interrupt, self._w_interrupt = self._get_interrupt_pair()
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:916: in _get_interrupt_pair
    return pika.compat._nonblocking_socketpair()  # pylint: disable=W0212
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4kw0gymny7zfpwyxkj3cz4smkihd5g33-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/compat.py:242: in _nonblocking_socketpair
    lsock.bind((host, 0))
E   PermissionError: [Errno 1] Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.dramatiq
- python313Packages.dramatiq-abort
- python313Packages.dramatiq-eager-broker
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-eager-broker
- python314Packages.periodiq

---

python313Packages.dramatiq
<pre>                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/blocking_connection.py:435: in _create_connection
    ioloop = select_connection.IOLoop()
             ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:374: in __init__
    self._poller = self._get_poller(self._get_remaining_interval,
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:421: in _get_poller
    poller = KQueuePoller(**kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:1030: in __init__
    super(KQueuePoller, self).__init__(get_wait_seconds, process_timeouts)
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:626: in __init__
    self._r_interrupt, self._w_interrupt = self._get_interrupt_pair()
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/adapters/select_connection.py:916: in _get_interrupt_pair
    return pika.compat._nonblocking_socketpair()  # pylint: disable=W0212
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/mby3nzwpq41mf4jq4r7y73zqvzjx97mn-python3.13-pika-1.3.2/lib/python3.13/site-packages/pika/compat.py:242: in _nonblocking_socketpair
    lsock.bind((host, 0))
E   PermissionError: [Errno 1] Operation not permitted</pre>

python314Packages.dramatiq
<pre>                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/blocking_connection.py:435: in _create_connection
    ioloop = select_connection.IOLoop()
             ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:374: in __init__
    self._poller = self._get_poller(self._get_remaining_interval,
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:421: in _get_poller
    poller = KQueuePoller(**kwargs)
             ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:1030: in __init__
    super(KQueuePoller, self).__init__(get_wait_seconds, process_timeouts)
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:626: in __init__
    self._r_interrupt, self._w_interrupt = self._get_interrupt_pair()
                                           ^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/adapters/select_connection.py:916: in _get_interrupt_pair
    return pika.compat._nonblocking_socketpair()  # pylint: disable=W0212
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/rz32rb6kdfj87n6ihcy2s06j4dlx3afw-python3.14-pika-1.3.2/lib/python3.14/site-packages/pika/compat.py:242: in _nonblocking_socketpair
    lsock.bind((host, 0))
E   PermissionError: [Errno 1] Operation not permitted</pre>
