From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caringcaribou: init at 0.6
Date: Fri, 20 Feb 2026 13:01:01 +0000
Message-ID: <492450.c3934312212@nixpkgs.nixlore.dev>
In-Reply-To: <492450@nixpkgs.nixlore.dev>
References: <492450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492450#issuecomment-3934312212
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#492450](https://github.com/NixOS/nixpkgs/pull/492450)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492450`
Commit: [`59a18e4f1b49d5918e2d34671c830f18c7fc968c`](https://github.com/NixOS/nixpkgs/commit/59a18e4f1b49d5918e2d34671c830f18c7fc968c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59a18e4f1b49d5918e2d34671c830f18c7fc968c..pull/492450/head))
Merge: [`870dd9e1c974f5b15202a2dc31421e074e8b846d`](https://github.com/NixOS/nixpkgs/commit/870dd9e1c974f5b15202a2dc31421e074e8b846d)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22224925682

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- caringcaribou
- caringcaribou.dist
- python313Packages.doipclient
- python313Packages.doipclient.dist
- python313Packages.udsoncan
- python313Packages.udsoncan.dist
- python314Packages.doipclient
- python314Packages.doipclient.dist
- python314Packages.udsoncan
- python314Packages.udsoncan.dist

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- caringcaribou
- caringcaribou.dist
- python313Packages.doipclient
- python313Packages.doipclient.dist
- python313Packages.udsoncan
- python313Packages.udsoncan.dist
- python314Packages.doipclient
- python314Packages.doipclient.dist
- python314Packages.udsoncan
- python314Packages.udsoncan.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- caringcaribou
- caringcaribou.dist
- python313Packages.doipclient
- python313Packages.doipclient.dist
- python313Packages.udsoncan
- python313Packages.udsoncan.dist
- python314Packages.doipclient
- python314Packages.doipclient.dist
- python314Packages.udsoncan
- python314Packages.udsoncan.dist

---

Error logs: `x86_64-darwin`

python313Packages.udsoncan
<pre>self = &lt;test.test_connection.TestSocketConnectionBlocking testMethod=test_open_close_no_block&gt;

    def setUp(self):
        self.started_event = threading.Event()
        self.server_sock_thread = threading.Thread(target=self.server_sock_thread_task)

        self.server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self.server_sock.setblocking(True)
        self.sock1 = None
        self.sock2 = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

&gt;       self.server_sock.bind((&#x27;127.0.0.1&#x27;, 0))
E       PermissionError: [Errno 1] Operation not permitted

test/test_connection.py:144: PermissionError
=========================== short test summary info ============================
FAILED test/test_connection.py::TestSocketConnection::test_open - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnection::test_transmit - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnectionBlocking::test_open_close_no_block - PermissionError: [Errno 1] Operation not permitted
=================== 3 failed, 82 passed, 8 skipped in 0.86s ====================</pre>

python314Packages.udsoncan
<pre>self = &lt;test.test_connection.TestSocketConnectionBlocking testMethod=test_open_close_no_block&gt;

    def setUp(self):
        self.started_event = threading.Event()
        self.server_sock_thread = threading.Thread(target=self.server_sock_thread_task)

        self.server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self.server_sock.setblocking(True)
        self.sock1 = None
        self.sock2 = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

&gt;       self.server_sock.bind((&#x27;127.0.0.1&#x27;, 0))
E       PermissionError: [Errno 1] Operation not permitted

test/test_connection.py:144: PermissionError
=========================== short test summary info ============================
FAILED test/test_connection.py::TestSocketConnection::test_open - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnection::test_transmit - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnectionBlocking::test_open_close_no_block - PermissionError: [Errno 1] Operation not permitted
=================== 3 failed, 82 passed, 8 skipped in 0.79s ====================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- caringcaribou
- caringcaribou.dist
- python313Packages.doipclient
- python313Packages.doipclient.dist
- python313Packages.udsoncan
- python313Packages.udsoncan.dist
- python314Packages.doipclient
- python314Packages.doipclient.dist
- python314Packages.udsoncan
- python314Packages.udsoncan.dist

---

Error logs: `aarch64-darwin`

python313Packages.udsoncan
<pre>self = &lt;test.test_connection.TestSocketConnectionBlocking testMethod=test_open_close_no_block&gt;

    def setUp(self):
        self.started_event = threading.Event()
        self.server_sock_thread = threading.Thread(target=self.server_sock_thread_task)

        self.server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self.server_sock.setblocking(True)
        self.sock1 = None
        self.sock2 = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

&gt;       self.server_sock.bind((&#x27;127.0.0.1&#x27;, 0))
E       PermissionError: [Errno 1] Operation not permitted

test/test_connection.py:144: PermissionError
=========================== short test summary info ============================
FAILED test/test_connection.py::TestSocketConnection::test_open - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnection::test_transmit - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnectionBlocking::test_open_close_no_block - PermissionError: [Errno 1] Operation not permitted
=================== 3 failed, 82 passed, 8 skipped in 0.37s ====================</pre>

python314Packages.udsoncan
<pre>self = &lt;test.test_connection.TestSocketConnectionBlocking testMethod=test_open_close_no_block&gt;

    def setUp(self):
        self.started_event = threading.Event()
        self.server_sock_thread = threading.Thread(target=self.server_sock_thread_task)

        self.server_sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        self.server_sock.setblocking(True)
        self.sock1 = None
        self.sock2 = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

&gt;       self.server_sock.bind((&#x27;127.0.0.1&#x27;, 0))
E       PermissionError: [Errno 1] Operation not permitted

test/test_connection.py:144: PermissionError
=========================== short test summary info ============================
FAILED test/test_connection.py::TestSocketConnection::test_open - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnection::test_transmit - PermissionError: [Errno 1] Operation not permitted
FAILED test/test_connection.py::TestSocketConnectionBlocking::test_open_close_no_block - PermissionError: [Errno 1] Operation not permitted
=================== 3 failed, 82 passed, 8 skipped in 0.44s ====================</pre>
