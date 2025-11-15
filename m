From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiortc: init at 1.14.0
Date: Sat, 15 Nov 2025 08:59:42 +0000
Message-ID: <460388.c3536226879@nixpkgs.nixlore.dev>
In-Reply-To: <460388@nixpkgs.nixlore.dev>
References: <460388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460388#issuecomment-3536226879
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460388`
Commit: [`4b4efea6e0e9c247b85616a2c642f0329051bcc0`](https://github.com/NixOS/nixpkgs/commit/4b4efea6e0e9c247b85616a2c642f0329051bcc0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b4efea6e0e9c247b85616a2c642f0329051bcc0..pull/460388/head))
Merge: [`7355120b88238a935829b76479fb9a2d17d4405b`](https://github.com/NixOS/nixpkgs/commit/7355120b88238a935829b76479fb9a2d17d4405b)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19387360202

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.aiortc
- python312Packages.aiortc.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist

  :white_check_mark: 4 packages built:

- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---

Error logs: `x86_64-linux`

python312Packages.aioice
<pre>  File &quot;/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/asyncio/runners.py&quot;, line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/lib/python3.12/asyncio/base_events.py&quot;, line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.100s

FAILED (failures=9, errors=29)</pre>

python313Packages.aioice
<pre>           ~~~~~~~~~~^^^^^^
  File &quot;/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.125s

FAILED (failures=9, errors=29)</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.aiortc
- python312Packages.aiortc.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist

  :white_check_mark: 4 packages built:

- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---

Error logs: `aarch64-linux`

python312Packages.aioice
<pre>  File &quot;/nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/lib/python3.12/asyncio/runners.py&quot;, line 195, in run
    return runner.run(main)
           ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/lib/python3.12/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/lib/python3.12/asyncio/base_events.py&quot;, line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.071s

FAILED (failures=9, errors=29)</pre>

python313Packages.aioice
<pre>           ~~~~~~~~~~^^^^^^
  File &quot;/nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9/lib/python3.13/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/build/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.069s

FAILED (failures=9, errors=29)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.aiortc
- python312Packages.aiortc.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist

  :white_check_mark: 4 packages built:

- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---

Error logs: `x86_64-darwin`

python312Packages.aioice
<pre>  File &quot;/nix/store/y8z1v4rppi8z436xr3jlpyv8izba0yp5-python3-3.12.12/lib/python3.12/asyncio/base_events.py&quot;, line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-7043-3970851811/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
  File &quot;/nix/build/nix-7043-3970851811/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.898s

FAILED (failures=9, errors=29)
Task exception was never retrieved
future: &lt;Task finished name=&#x27;Task-52&#x27; coro=&lt;Connection.connect() done, defined at /nix/store/sclrri4qzlygkmkdc1w9wji44yp2n8n6-python3.12-aioice-0.10.1/lib/python3.12/site-packages/aioice/ice.py:561&gt; exception=ConnectionError(&#x27;ICE negotiation failed&#x27;)&gt;
Traceback (most recent call last):
  File &quot;/nix/store/sclrri4qzlygkmkdc1w9wji44yp2n8n6-python3.12-aioice-0.10.1/lib/python3.12/site-packages/aioice/ice.py&quot;, line 610, in connect
    raise ConnectionError(&quot;ICE negotiation failed&quot;)
ConnectionError: ICE negotiation failed</pre>

python313Packages.aioice
<pre>           ~~~~~~~~~~^^^^^^
  File &quot;/nix/store/a8qf8fapk2k3b5v26fic1h5h6h88vjhq-python3-3.13.9/lib/python3.13/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/a8qf8fapk2k3b5v26fic1h5h6h88vjhq-python3-3.13.9/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/build/nix-7043-3970851813/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-7043-3970851813/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.891s

FAILED (failures=9, errors=29)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python312Packages.aioice
- python312Packages.aioice.dist
- python312Packages.aiortc
- python312Packages.aiortc.dist
- python313Packages.aioice
- python313Packages.aioice.dist
- python313Packages.aiortc
- python313Packages.aiortc.dist

  :white_check_mark: 4 packages built:

- python312Packages.pylibsrtp
- python312Packages.pylibsrtp.dist
- python313Packages.pylibsrtp
- python313Packages.pylibsrtp.dist

---

Error logs: `aarch64-darwin`

python312Packages.aioice
<pre>  File &quot;/nix/store/9m8pfvyz8v5nxck085b1mix0rcpnrm4s-python3-3.12.12/lib/python3.12/asyncio/base_events.py&quot;, line 691, in run_until_complete
    return future.result()
           ^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-12514-2234948363/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
  File &quot;/nix/build/nix-12514-2234948363/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.222s

FAILED (failures=9, errors=29)
Task exception was never retrieved
future: &lt;Task finished name=&#x27;Task-52&#x27; coro=&lt;Connection.connect() done, defined at /nix/store/y8zqp4rrhn2wgylawyk1dq0annkiykm8-python3.12-aioice-0.10.1/lib/python3.12/site-packages/aioice/ice.py:561&gt; exception=ConnectionError(&#x27;ICE negotiation failed&#x27;)&gt;
Traceback (most recent call last):
  File &quot;/nix/store/y8zqp4rrhn2wgylawyk1dq0annkiykm8-python3.12-aioice-0.10.1/lib/python3.12/site-packages/aioice/ice.py&quot;, line 610, in connect
    raise ConnectionError(&quot;ICE negotiation failed&quot;)
ConnectionError: ICE negotiation failed</pre>

python313Packages.aioice
<pre>           ~~~~~~~~~~^^^^^^
  File &quot;/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/lib/python3.13/asyncio/runners.py&quot;, line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/hv7qldswrqvg1sjys1lmgjg875hkffng-python3-3.13.9/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/build/nix-12514-2234948365/source/tests/test_ice_trickle.py&quot;, line 30, in test_connect
    self.assertCandidateTypes(conn_a, set([&quot;host&quot;]))
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/build/nix-12514-2234948365/source/tests/test_ice_trickle.py&quot;, line 12, in assertCandidateTypes
    self.assertEqual(types, expected)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
AssertionError: Items in the second set but not the first:
&#x27;host&#x27;

----------------------------------------------------------------------
Ran 104 tests in 1.208s

FAILED (failures=9, errors=29)</pre>
