From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.salmon-mail: fix test_main exit code on click 8.2+
Date: Sat, 23 May 2026 14:53:51 +0000
Message-ID: <523372.c4525727266@nixpkgs.nixlore.dev>
In-Reply-To: <523372@nixpkgs.nixlore.dev>
References: <523372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523372#issuecomment-4525727266
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523372`
Commit: [`ba7dfb678aea2a6e37360d1297f5fd5e2fdc2007`](https://github.com/NixOS/nixpkgs/commit/ba7dfb678aea2a6e37360d1297f5fd5e2fdc2007) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba7dfb678aea2a6e37360d1297f5fd5e2fdc2007..pull/523372/head))
Merge: [`7a6be15402a56fe6d8d3cbe32ec5f0a8e06ab3b6`](https://github.com/NixOS/nixpkgs/commit/7a6be15402a56fe6d8d3cbe32ec5f0a8e06ab3b6)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26335694856

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.salmon-mail
- python313Packages.salmon-mail.dist
- python314Packages.salmon-mail
- python314Packages.salmon-mail.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.salmon-mail
- python313Packages.salmon-mail.dist
- python314Packages.salmon-mail
- python314Packages.salmon-mail.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.salmon-mail
- python313Packages.salmon-mail.dist
- python314Packages.salmon-mail
- python314Packages.salmon-mail.dist

---

Error logs: `x86_64-darwin`

python313Packages.salmon-mail
<pre>    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
AssertionError: 2 != 1

======================================================================
FAIL: test_we_get_message (tests.test_integration.IntegrationTestCase.test_we_get_message)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-7758-1515423987/source/tests/test_integration.py&quot;, line 58, in test_we_get_message
    self.assertEqual(len(inbox), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
AssertionError: 2 != 1

----------------------------------------------------------------------
Ran 160 tests in 57.208s

FAILED (failures=3)
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=4, family=30, type=1, proto=0, laddr=(&#x27;::1&#x27;, 49191, 0, 0)&gt;
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=12, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 49194)&gt;
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=13, family=30, type=1, proto=0, laddr=(&#x27;::1&#x27;, 49195, 0, 0)&gt;
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=16, family=30, type=1, proto=0, laddr=(&#x27;::1&#x27;, 8800, 0, 0)&gt;</pre>

python314Packages.salmon-mail
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-7758-1515423988/source/tests/test_integration.py&quot;, line 67, in test_we_dont_get_message
    self.assertEqual(len(undelivered), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_we_get_message (tests.test_integration.IntegrationTestCase.test_we_get_message)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-7758-1515423988/source/tests/test_integration.py&quot;, line 58, in test_we_get_message
    self.assertEqual(len(inbox), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 160 tests in 52.361s

FAILED (failures=3)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.salmon-mail
- python313Packages.salmon-mail.dist
- python314Packages.salmon-mail
- python314Packages.salmon-mail.dist

---

Error logs: `aarch64-darwin`

python313Packages.salmon-mail
<pre>    ^^
AssertionError: &#x27;Error: [Errno 1] Operation not permitted\n&#x27; not found in [&#x27;Error: [Errno 111] Connection refused\n&#x27;, &#x27;Error: [Errno 60] Operation timed out\n&#x27;]

======================================================================
FAIL: test_we_get_message (tests.test_integration.IntegrationTestCase.test_we_get_message)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-4977-3528299542/source/tests/test_integration.py&quot;, line 55, in test_we_get_message
    self.assertEqual(len(undelivered), 0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
AssertionError: 1 != 0

----------------------------------------------------------------------
Ran 160 tests in 51.721s

FAILED (failures=2)
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=4, family=30, type=1, proto=0, laddr=(&#x27;::1&#x27;, 49195, 0, 0)&gt;
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=12, family=2, type=1, proto=0, laddr=(&#x27;127.0.0.1&#x27;, 49197)&gt;
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=13, family=30, type=1, proto=0, laddr=(&#x27;::1&#x27;, 49198, 0, 0)&gt;
&lt;sys&gt;:0: ResourceWarning: unclosed &lt;socket.socket fd=16, family=30, type=1, proto=0, laddr=(&#x27;::1&#x27;, 8800, 0, 0)&gt;</pre>

python314Packages.salmon-mail
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        &quot;Error: [Errno 60] Operation timed out\n&quot;,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ])
    ^^
AssertionError: &#x27;Error: [Errno 1] Operation not permitted\n&#x27; not found in [&#x27;Error: [Errno 111] Connection refused\n&#x27;, &#x27;Error: [Errno 60] Operation timed out\n&#x27;]

======================================================================
FAIL: test_we_dont_get_message (tests.test_integration.IntegrationTestCase.test_we_dont_get_message)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/build/nix-4977-3528299543/source/tests/test_integration.py&quot;, line 67, in test_we_dont_get_message
    self.assertEqual(len(undelivered), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 160 tests in 56.727s

FAILED (failures=2, errors=1)</pre>
