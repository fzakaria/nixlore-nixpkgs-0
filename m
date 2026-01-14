From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.characteristic: drop
Date: Wed, 14 Jan 2026 12:45:16 +0000
Message-ID: <479867.c3749405584@nixpkgs.nixlore.dev>
In-Reply-To: <479867@nixpkgs.nixlore.dev>
References: <479867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479867#issuecomment-3749405584
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479867`
Commit: `556c7186a29bd65fec8f396882434fc2dee40ffe`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- nox
- nox.dist
- python314Packages.klein
- python314Packages.klein.dist

  :white_check_mark: 16 packages built:

- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-plugins.badges (buildbotPackages.buildbot-plugins.badges)
- buildbot-plugins.badges.dist (buildbotPackages.buildbot-plugins.badges.dist)
- python313Packages.klein
- python313Packages.klein.dist
- python313Packages.tubes
- python313Packages.tubes.dist
- python314Packages.tubes
- python314Packages.tubes.dist
- sylkserver
- sylkserver.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- nox
- nox.dist
- python314Packages.klein
- python314Packages.klein.dist

  :white_check_mark: 9 packages built:

- buildbot-full (buildbotPackages.buildbot-full)
- buildbot-plugins.badges (buildbotPackages.buildbot-plugins.badges)
- buildbot-plugins.badges.dist (buildbotPackages.buildbot-plugins.badges.dist)
- python313Packages.klein
- python313Packages.klein.dist
- python313Packages.tubes
- python313Packages.tubes.dist
- python314Packages.tubes
- python314Packages.tubes.dist

---

Error logs: `aarch64-linux`

nox
<pre>platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/nix-nox-0.0.6
plugins: typeguard-4.4.4
collected 0 items / 1 error

==================================== ERRORS ====================================
__________________ ERROR collecting nox/tests/test_review.py ___________________
ImportError while importing test module '/build/nix-nox-0.0.6/nox/tests/test_review.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nox/tests/test_review.py:3: in <module>
    from .. import review
E   ImportError: attempted relative import beyond top-level package
=========================== short test summary info ============================
ERROR nox/tests/test_review.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.07s ===============================</pre>

python314Packages.klein
<pre>    self.assertProvides(IHTTPResponse, response)
  File "/nix/store/l24vfdmpsqzayldhdmrxsfwgw26ji15a-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/_trial.py", line 34, in assertProvides
    self.fail(f"{obj} does not provide {interface}")
twisted.trial.unittest.FailTest: FrozenHTTPResponse(status=200, headers=FrozenHTTPHeaders(rawHeaders=()), _body=b'', _state=MessageState(cachedBody=None, fountExhausted=False)) does not provide klein._imessage.IHTTPResponse

klein.test.test_response.FrozenHTTPResponseTests.test_interface
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/nix/store/l24vfdmpsqzayldhdmrxsfwgw26ji15a-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/test_message.py", line 48, in test_interface_message
    cast(TestCase, self).assertProvides(IHTTPMessage, message)
  File "/nix/store/l24vfdmpsqzayldhdmrxsfwgw26ji15a-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/_trial.py", line 34, in assertProvides
    self.fail(f"{obj} does not provide {interface}")
twisted.trial.unittest.FailTest: FrozenHTTPResponse(status=200, headers=FrozenHTTPHeaders(rawHeaders=()), _body=b'', _state=MessageState(cachedBody=None, fountExhausted=False)) does not provide klein._imessage.IHTTPMessage

klein.test.test_response.FrozenHTTPResponseTests.test_interface_message
-------------------------------------------------------------------------------
Ran 246 tests in 0.151s

FAILED (failures=9, successes=237)</pre>

---

Error logs: `aarch64-darwin`

nox
<pre>rootdir: /nix/var/nix/builds/nix-build-nox-0.0.6.drv-0/nix-nox-0.0.6
plugins: typeguard-4.4.4
collecting ...
collected 0 items / 1 error

==================================== ERRORS ====================================
__________________ ERROR collecting nox/tests/test_review.py ___________________
ImportError while importing test module '/nix/var/nix/builds/nix-build-nox-0.0.6.drv-0/nix-nox-0.0.6/nox/tests/test_review.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
nox/tests/test_review.py:3: in <module>
    from .. import review
E   ImportError: attempted relative import beyond top-level package
=========================== short test summary info ============================
ERROR nox/tests/test_review.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.07s ===============================</pre>

python314Packages.klein
<pre>    self.assertProvides(IHTTPResponse, response)
  File "/nix/store/xf1x2jykb3wpwvz5n73hdn10mxz5l4yk-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/_trial.py", line 34, in assertProvides
    self.fail(f"{obj} does not provide {interface}")
twisted.trial.unittest.FailTest: FrozenHTTPResponse(status=200, headers=FrozenHTTPHeaders(rawHeaders=()), _body=b'', _state=MessageState(cachedBody=None, fountExhausted=False)) does not provide klein._imessage.IHTTPResponse

klein.test.test_response.FrozenHTTPResponseTests.test_interface
===============================================================================
[FAIL]
Traceback (most recent call last):
  File "/nix/store/xf1x2jykb3wpwvz5n73hdn10mxz5l4yk-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/test_message.py", line 48, in test_interface_message
    cast(TestCase, self).assertProvides(IHTTPMessage, message)
  File "/nix/store/xf1x2jykb3wpwvz5n73hdn10mxz5l4yk-python3.14-klein-24.8.0/lib/python3.14/site-packages/klein/test/_trial.py", line 34, in assertProvides
    self.fail(f"{obj} does not provide {interface}")
twisted.trial.unittest.FailTest: FrozenHTTPResponse(status=200, headers=FrozenHTTPHeaders(rawHeaders=()), _body=b'', _state=MessageState(cachedBody=None, fountExhausted=False)) does not provide klein._imessage.IHTTPMessage

klein.test.test_response.FrozenHTTPResponseTests.test_interface_message
-------------------------------------------------------------------------------
Ran 246 tests in 0.132s

FAILED (failures=9, successes=237)</pre>
