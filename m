From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysignalclirestapi: 0.3.24 -> 0.3.25
Date: Sat, 02 May 2026 22:14:26 +0000
Message-ID: <502270.c4364835134@nixpkgs.nixlore.dev>
In-Reply-To: <502270@nixpkgs.nixlore.dev>
References: <502270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502270#issuecomment-4364835134
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502270`
Commit: `e16bb4773a4bda15f5139fb3ad84273c53344ce3`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.signal_messenger

  :white_check_mark: 4 packages built:

- python313Packages.pysignalclirestapi
- python313Packages.pysignalclirestapi.dist
- python314Packages.pysignalclirestapi
- python314Packages.pysignalclirestapi.dist

---

Error logs: `x86_64-linux`

tests.home-assistant-components.signal_messenger
<pre>ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_large_attachment_no_header - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_none_data - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_none_data - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_attachments_data - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_attachments_data - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_multiple_attachments_data - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_multiple_attachments_data - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_non_list_returns_none - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_filenames_with_non_list_returns_none - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_non_list_returns_none - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_non_list_returns_none - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_unset - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_unset - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_set_true - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_set_true - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_set_false - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_set_false - AssertionError: the test opens sockets
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_set_garbage - tests.conftest.HASocketBlockedError: A test tried to use socket.socket.
ERROR tests/components/signal_messenger/test_notify.py::test_get_attachments_with_verify_set_garbage - AssertionError: the test opens sockets
=================== 1 failed, 2 warnings, 47 errors in 4.44s ===================</pre>
