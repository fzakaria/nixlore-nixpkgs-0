From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: patch tests for Python 3.14
Date: Tue, 20 Jan 2026 08:34:01 +0000
Message-ID: <480424.c3771660090@nixpkgs.nixlore.dev>
In-Reply-To: <480424@nixpkgs.nixlore.dev>
References: <480424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480424#issuecomment-3771660090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 480424`
Commit: `bd4ca9ef1a216c565359295d75e1ab810702aa12`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.aioimaplib
- python313Packages.aioimaplib.dist
- python314Packages.aioimaplib
- python314Packages.aioimaplib.dist
- tests.home-assistant-component-tests.imap

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.aioimaplib
- python313Packages.aioimaplib.dist
- python314Packages.aioimaplib
- python314Packages.aioimaplib.dist
- tests.home-assistant-component-tests.imap

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python313Packages.aioimaplib
- python313Packages.aioimaplib.dist
- python314Packages.aioimaplib
- python314Packages.aioimaplib.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python313Packages.aioimaplib
- python313Packages.aioimaplib.dist
- python314Packages.aioimaplib
- python314Packages.aioimaplib.dist

---

Error logs: `x86_64-darwin`

python313Packages.aioimaplib
<pre>    @pytest.mark.asyncio()

tests/test_aioimaplib_clocked.py:72
  tests/test_aioimaplib_clocked.py:72: PytestDeprecationWarning: test_command_append_to_resp_resets_timer is asynchronous and explicitly requests the &quot;event_loop&quot; fixture. Asynchronous fixtures and test functions should use &quot;asyncio.get_running_loop()&quot; instead.
    @pytest.mark.asyncio()

tests/test_aioimaplib_clocked.py:86
  tests/test_aioimaplib_clocked.py:86: PytestDeprecationWarning: test_command_timeout_while_receiving_data is asynchronous and explicitly requests the &quot;event_loop&quot; fixture. Asynchronous fixtures and test functions should use &quot;asyncio.get_running_loop()&quot; instead.
    @pytest.mark.asyncio()

tests/test_aioimaplib_clocked.py:98
  tests/test_aioimaplib_clocked.py:98: PytestDeprecationWarning: test_when_async_commands_timeout__they_should_be_removed_from_protocol_state is asynchronous and explicitly requests the &quot;event_loop&quot; fixture. Asynchronous fixtures and test functions should use &quot;asyncio.get_running_loop()&quot; instead.
    @pytest.mark.asyncio()

tests/test_aioimaplib_clocked.py:117
  tests/test_aioimaplib_clocked.py:117: PytestDeprecationWarning: test_when_sync_commands_timeout__they_should_be_removed_from_protocol_state is asynchronous and explicitly requests the &quot;event_loop&quot; fixture. Asynchronous fixtures and test functions should use &quot;asyncio.get_running_loop()&quot; instead.
    @pytest.mark.asyncio()

tests/test_aioimaplib_clocked.py:136
  tests/test_aioimaplib_clocked.py:136: PytestDeprecationWarning: test_idle_start__exits_queue_get_without_timeout_err</pre>

python314Packages.aioimaplib
<pre>/nix/store/qdxdjp8dv0h81fs70zvi20z0pn9frv80-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while closing generator &lt;coroutine object main_test at 0x111d89540&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/qdxdjp8dv0h81fs70zvi20z0pn9frv80-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 33, in gc_collect_harder
    gc.collect()
    ~~~~~~~~~~^^
RuntimeError: coroutine ignored GeneratorExit

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
/nix/store/qdxdjp8dv0h81fs70zvi20z0pn9frv80-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while closing generator &lt;coroutine object main_test at 0x11200e540&gt;: None

Traceback (most recent call last):
  File &quot;/nix/store/qdxdjp8dv0h81fs70zvi20z0pn9frv80-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/unraisableexception.py&quot;, line 33, in gc_collect_harder
    gc.collect()
    ~~~~~~~~~~^^
RuntimeError: coroutine ignored GeneratorExit

  warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))</pre>

---

Error logs: `aarch64-darwin`

python313Packages.aioimaplib
<pre>
tests/test_imapserver_imaplib2.py::test_idle
tests/test_imapserver_imaplib2.py::test_login_twice
  /nix/store/9qd8b874wci30ks2v5vz9pqv7ycpmvk6-python3.13-imaplib2-3.6/lib/python3.13/site-packages/imaplib2/imaplib2.py:389: DeprecationWarning: setDaemon() is deprecated, set the daemon attribute instead
    self.inth.setDaemon(True)

tests/test_imapserver_imaplib2.py::test_idle
tests/test_imapserver_imaplib2.py::test_login_twice
  /nix/store/9qd8b874wci30ks2v5vz9pqv7ycpmvk6-python3.13-imaplib2-3.6/lib/python3.13/site-packages/imaplib2/imaplib2.py:1747: DeprecationWarning: currentThread() is deprecated, use current_thread() instead
    threading.currentThread().setName(self.identifier + &#x27;handler&#x27;)

tests/test_imapserver_imaplib2.py::test_idle
tests/test_imapserver_imaplib2.py::test_login_twice
  /nix/store/9qd8b874wci30ks2v5vz9pqv7ycpmvk6-python3.13-imaplib2-3.6/lib/python3.13/site-packages/imaplib2/imaplib2.py:1747: DeprecationWarning: setName() is deprecated, set the name attribute instead
    threading.currentThread().setName(self.identifier + &#x27;handler&#x27;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_imapserver_imaplib2.py::test_idle - TimeoutError
===== 1 failed, 150 passed, 1 skipped, 2 deselected, 58 warnings in 7.62s ======</pre>

python314Packages.aioimaplib
<pre>FAILED tests/test_imapserver_imaplib.py::test_store_and_search_by_keyword - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_search_by_uid_range - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_expunge_messages - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_noop - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_check - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_status - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_subscribe_unsubscribe_lsub - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_close - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_copy_messages - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_create_delete_mailbox - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_rename_mailbox - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_list - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_append - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_logout - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_rfc5032_within - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_getquotaroot - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib.py::test_client_can_connect_to_server_over_ssl - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib2.py::test_idle - ConnectionRefusedError: [Errno 61] Connection refused
FAILED tests/test_imapserver_imaplib2.py::test_login_twice - ConnectionRefusedError: [Errno 61] Connection refused
==== 76 failed, 75 passed, 1 skipped, 2 deselected, 966 warnings in 21.75s =====</pre>
