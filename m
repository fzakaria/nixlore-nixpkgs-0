From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.magic-wormhole-mailbox-server: 0.5.1 -> 0.6.0
Date: Mon, 02 Mar 2026 20:15:52 +0000
Message-ID: <493049.r3878475847@nixpkgs.nixlore.dev>
In-Reply-To: <493049@nixpkgs.nixlore.dev>
References: <493049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493049#pullrequestreview-3878475847
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493049](https://github.com/NixOS/nixpkgs/pull/493049)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493049`
Commit: [`1b952c14f655e39781cf3cb7ce5ac92c51c20cfd`](https://github.com/NixOS/nixpkgs/commit/1b952c14f655e39781cf3cb7ce5ac92c51c20cfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b952c14f655e39781cf3cb7ce5ac92c51c20cfd..pull/493049/head))
Merge: [`276c30b27be130956f2bf7bc373d0718656e0005`](https://github.com/NixOS/nixpkgs/commit/276c30b27be130956f2bf7bc373d0718656e0005)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/22593071124

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- gnome-keysign
- gnome-keysign.dist
- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole.dist
- tahoe-lafs
- tahoe-lafs.dist
- tahoe-lafs.doc
- tahoe-lafs.info
- tahoe-lafs.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole.dist

  :white_check_mark: 4 packages built:

- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.magic-wormhole-mailbox-server.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- magic-wormhole (python313Packages.magic-wormhole)
- magic-wormhole.dist (python313Packages.magic-wormhole.dist)
- python313Packages.magic-wormhole-mailbox-server
- python313Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole
- python314Packages.magic-wormhole-mailbox-server
- python314Packages.magic-wormhole-mailbox-server.dist
- python314Packages.magic-wormhole.dist

---

Error is not related to your update.
```
python3.14-treq> Ran 242 tests in 7.705s
python3.14-treq> 
python3.14-treq> FAILED (errors=46, successes=198)
python3.14-txtorcon> test/test_router.py ...................                                  [ 41%]
python3.14-pytest-twisted> testing/test_basic.py::test_async_yield_fixture_function_scope PASSED    [ 48%]
python3.14-txtorcon> test/test_socks.py ......................................                [ 47%]
error: Cannot build '/nix/store/pwkfhi4hk1b7crslvsrjq01ninnq4h2s-python3.14-treq-25.5.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gp9dxyas54l30g76hs7s3w78hbx4ywzw-python3.14-treq-25.5.0-dist
         /nix/store/lafnwrdsmidbms0z4dsb2al3h6lfnib0-python3.14-treq-25.5.0
       Last 25 log lines:
       >   File "/nix/store/8zzp0qnw69m5hnpdfqd3rxcvsi1ldpip-python3.14-twisted-25.5.0/lib/python3.14/site-packages/twisted/trial/_asynctest.py", line 158, in _deferSetUpAndRun
       >     await self._run(self.setUp, "setUp", result)
       >   File "/nix/store/8zzp0qnw69m5hnpdfqd3rxcvsi1ldpip-python3.14-twisted-25.5.0/lib/python3.14/site-packages/twisted/internet/defer.py", line 1187, in __iter__
       >     yield self
       >   File "/nix/store/8zzp0qnw69m5hnpdfqd3rxcvsi1ldpip-python3.14-twisted-25.5.0/lib/python3.14/site-packages/twisted/internet/defer.py", line 1853, in _inlineCallbacks
       >     result = context.run(
       >   File "/nix/store/8zzp0qnw69m5hnpdfqd3rxcvsi1ldpip-python3.14-twisted-25.5.0/lib/python3.14/site-packages/twisted/python/failure.py", line 467, in throwExceptionIntoGenerator
       >     return g.throw(self.value.with_traceback(self.tb))
       >   File "/nix/store/lafnwrdsmidbms0z4dsb2al3h6lfnib0-python3.14-treq-25.5.0/lib/python3.14/site-packages/treq/test/test_treq_integration.py", line 61, in setUp
       >     description = yield self._httpbin_process.server_description(
       > twisted.internet.error.ProcessTerminated: A process has ended with a probable error condition: process ended with exit code 1.
       >
       > treq.test.test_treq_integration.TreqIntegrationTests.test_basic_auth
       > ===============================================================================
Error: > [ERROR]
       > Traceback (most recent call last):
       > Failure: twisted.trial.util.DirtyReactorAggregateError: Reactor was unclean.
       > Selectables:
       > <twisted.internet.process.ProcessReader object at 0x10eef8c30>
       >
       > treq.test.test_treq_integration.TreqIntegrationTests.test_cookie
       > -------------------------------------------------------------------------------
       > Ran 242 tests in 7.705s
       >
       > FAILED (errors=46, successes=198)
       For full logs, run:
         nix log /nix/store/pwkfhi4hk1b7crslvsrjq01ninnq4h2s-python3.14-treq-25.5.0.drv
building '/nix/store/fqw4svhnfhdlh7850r4qasblfn6h0aqj-python3.13-magic-wormhole-0.22.0.drv'...
error: Cannot build '/nix/store/vh9cpdss2bk1cmy0lbrj9jcpj2600vxh-python3.14-magic-wormhole-mailbox-server-0.6.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nv7hc6sjafa1i5c3bc9102qr2h3bcz31-python3.14-magic-wormhole-mailbox-server-0.6.0-dist
         /nix/store/zjjnb2a3pxn4i41hg8xbwgy7gbl4zbgh-python3.14-magic-wormhole-mailbox-server-0.6.0
error: Build failed due to failed dependency
```
