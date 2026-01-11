From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daemontools: fix build with gcc15
Date: Sun, 11 Jan 2026 14:21:20 +0000
Message-ID: <478921.c3734629487@nixpkgs.nixlore.dev>
In-Reply-To: <478921@nixpkgs.nixlore.dev>
References: <478921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478921#issuecomment-3734629487
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478921 --checkout commit`
Commit: `47b7700d5587fdf925130936cc24527f99f3ed5d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.eliot
- python314Packages.eliot.dist

  :white_check_mark: 12 packages built:

- daemontools
- daemontools.man
- eliot-tree
- eliot-tree.dist
- nixpkgs-manual
- python313Packages.eliot
- python313Packages.eliot.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---

Error logs: `x86_64-linux`

python314Packages.eliot
<pre>    add_destination(messages.append)

eliot/tests/test_validation.py::EndToEndValidationTests::test_correctFromMessageType
  /build/source/eliot/tests/test_validation.py:888: DeprecationWarning: MessageType.__call__() is deprecated since 1.11.0, use MessageType.log() instead.
    msg = self.MESSAGE().bind(key=123)

eliot/tests/test_validation.py::EndToEndValidationTests::test_incorrectFromMessageType
  /build/source/eliot/tests/test_validation.py:898: DeprecationWarning: MessageType.__call__() is deprecated since 1.11.0, use MessageType.log() instead.
    msg = self.MESSAGE().bind(key=&quot;123&quot;)

eliot/tests/test_validation.py::EndToEndValidationTests::test_omitLoggerFromActionType
  /build/source/eliot/tests/test_validation.py:917: DeprecationWarning: add_destination is deprecated since 1.1.0. Use add_destinations instead.
    add_destination(messages.append)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED eliot/tests/test_coroutines.py::CoroutineTests::test_await_inherits_coroutine_contexts - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED eliot/tests/test_coroutines.py::CoroutineTests::test_interleaved_coroutines - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED eliot/tests/test_coroutines.py::CoroutineTests::test_multiple_coroutines_contexts - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
========== 3 failed, 473 passed, 26 skipped, 4776 warnings in 41.60s ===========</pre>
