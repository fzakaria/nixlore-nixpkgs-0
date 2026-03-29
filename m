From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3-future: 2.17.903 -> 2.18.901
Date: Sun, 29 Mar 2026 03:06:31 +0000
Message-ID: <504199.c4149308049@nixpkgs.nixlore.dev>
In-Reply-To: <504199@nixpkgs.nixlore.dev>
References: <504199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504199#issuecomment-4149308049
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504199`
Commit: [`04bd440dbe2a5be7301c161a38f6ded29f45c5c6`](https://github.com/NixOS/nixpkgs/commit/04bd440dbe2a5be7301c161a38f6ded29f45c5c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04bd440dbe2a5be7301c161a38f6ded29f45c5c6..pull/504199/head))
Merge: [`c334159b9435c37b3d80c1836fc557e9ad7dd05e`](https://github.com/NixOS/nixpkgs/commit/c334159b9435c37b3d80c1836fc557e9ad7dd05e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699450316

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504199-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xb796cwmry5nvvn5xlfzjgms2yp5i829-calendar-cli-1.0.2 \
  /nix/store/pfvsas2qsl834id97b48mw8q5akdv9g7-calendar-cli-1.0.2-dist \
  /nix/store/d0464qkaph44l2dimi7cz08adb7g8qra-errands-46.2.10 \
  /nix/store/mj3achjm61wp7gpg5l2pk4xql8qhf3c3-gtg-0.6 \
  /nix/store/555wbfn3g9hq6zpwdrj4l0mx8fzrd3si-open-web-calendar-1.49 \
  /nix/store/xr4nfvs235nz7sl1iav2ci36cwf8y0a5-open-web-calendar-1.49-dist \
  /nix/store/6qaz8sih38s85i1cj980b66zkyyidi73-python3.13-caldav-2.2.6 \
  /nix/store/kgckmwsr5x4bphhhja0vk59w2rw69r7n-python3.13-caldav-2.2.6-dist \
  /nix/store/b4n00xgnk14jsms35xas6qns73p4l3dq-python3.13-niquests-3.18.2 \
  /nix/store/xyk3rx7mw97h8h9jcq65ra65mam0qfhx-python3.13-niquests-3.18.2-dist \
  /nix/store/jk9ib301xqjhzv9x2aa35arcmlh07qd1-python3.13-urllib3-future-2.18.901 \
  /nix/store/3gzvrlr9yz0ynna3din5ixqh2jpxqxlr-python3.13-urllib3-future-2.18.901-dist \
  /nix/store/c6dg1d71rni2i0xbpajhl08rrq9g9b8y-python3.14-caldav-2.2.6 \
  /nix/store/kw4f9jj18xw242z18l27vf4rka99frjz-python3.14-caldav-2.2.6-dist \
  /nix/store/mlbq84b5c45jazn1wpcbax3x36d53fj2-python3.14-niquests-3.18.2 \
  /nix/store/hx9bx66qycrkiq6k87gh71cqd9vhja1b-python3.14-niquests-3.18.2-dist \
  /nix/store/20z9g6aisli74wwk8qy352snkbkkwndk-python3.14-urllib3-future-2.18.901 \
  /nix/store/2rrrifa4hrq9wg95pmp068fd5x96qmy2-python3.14-urllib3-future-2.18.901-dist \
  /nix/store/kx31ajfjhibsdrdxmbpzl640r0ppny03-homeassistant-test-caldav-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504199-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lsmg6q9d317rcrpm43nai09pybd5w5d0-calendar-cli-1.0.2 \
  /nix/store/zv3w735bsl7d2idzpc00nb46v4grds5q-calendar-cli-1.0.2-dist \
  /nix/store/gggb3nrya12pwya6adlm01agj16f84ly-errands-46.2.10 \
  /nix/store/bl6l2pyk8mhz43knhjr7c0z78zmm12h0-gtg-0.6 \
  /nix/store/f9p8dw20fsisdqhh0qjffr7cpk1qaphz-open-web-calendar-1.49 \
  /nix/store/3d61pi67bbzkmsph1x7z0pvza8y8y970-open-web-calendar-1.49-dist \
  /nix/store/alndhdf8402njrkpxck03f0kzi37f0d7-python3.13-caldav-2.2.6 \
  /nix/store/hb84zm4im7si5fxpjvbfzzaz8l03swsn-python3.13-caldav-2.2.6-dist \
  /nix/store/2iqx91ai2240kvkghcyw6413ry6vkcbx-python3.13-niquests-3.18.2 \
  /nix/store/hjagl4500400kfjiwgjkbsbg8jfngff1-python3.13-niquests-3.18.2-dist \
  /nix/store/2yf4w4if5mgsjllg771xwsj6cxjb0vrz-python3.13-urllib3-future-2.18.901 \
  /nix/store/spr87c6nkby2r5qqg1mcjal4akx8r2cf-python3.13-urllib3-future-2.18.901-dist \
  /nix/store/9m2nr74r7pmnwg092c34gs532rfz251g-python3.14-caldav-2.2.6 \
  /nix/store/9wshp10wbh7kx34jh5l6zw6dvay6fh9l-python3.14-caldav-2.2.6-dist \
  /nix/store/w42iml12ij07i6s7ghjhqi4qgb9czns7-python3.14-niquests-3.18.2 \
  /nix/store/2hzmwj8qaj9wlfpp85k6is98b5hpyyq8-python3.14-niquests-3.18.2-dist \
  /nix/store/z0z8xxbzss18cpxg69dds8jpli4009q5-python3.14-urllib3-future-2.18.901 \
  /nix/store/n55rhas6542xspd1v2154x6yyl8ckw6f-python3.14-urllib3-future-2.18.901-dist \
  /nix/store/xvkd8h84fhf6bnqc03qlplk93yc5379h-homeassistant-test-caldav-2026.3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504199-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jjvq3psbm8lfzsysmigy6yr11n5nrlzm-python3.13-niquests-3.18.2 \
  /nix/store/hwq9bwmp38ini2yqbq9nkwdxq1kq4n1b-python3.13-niquests-3.18.2-dist \
  /nix/store/biv59fjizmng5qi6b7i9s3xq0nmnp162-python3.13-urllib3-future-2.18.901 \
  /nix/store/qs2hm17d3hjdh6xkhabr5lrak2m1pxpx-python3.13-urllib3-future-2.18.901-dist \
  /nix/store/6qiiv7h1h8qf3p5nlwscmzzgmbkmyl97-python3.14-niquests-3.18.2 \
  /nix/store/k1hprwmqhr393359jadzl4flsdypivyd-python3.14-niquests-3.18.2-dist \
  /nix/store/1dj8bcpndi246v6bs5wzrxvrdkg3dkjy-python3.14-urllib3-future-2.18.901 \
  /nix/store/0q4gf3lqxmimf3kx75gw5cpjh2i1zggk-python3.14-urllib3-future-2.18.901-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504199-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yi5095zpy1c2d1zq0jgrx3c29k8df0r8-python3.13-niquests-3.18.2 \
  /nix/store/vnbglvz4fp3c9wfba8avpiqi0fagpncw-python3.13-niquests-3.18.2-dist \
  /nix/store/jy5x4f6bwzvmiz8197libha5pfj20a7m-python3.13-urllib3-future-2.18.901 \
  /nix/store/ihvs8qzwyz68mr09fq97l0j570qc4iwx-python3.13-urllib3-future-2.18.901-dist \
  /nix/store/66g8h2cx23cm0h5ssnrgn3i0r01md1g7-python3.14-niquests-3.18.2 \
  /nix/store/6awxdpj02si594rarla07j21x0b909dl-python3.14-niquests-3.18.2-dist \
  /nix/store/42rwz7yh9n98yd7llljyx596j2bn4azl-python3.14-urllib3-future-2.18.901 \
  /nix/store/q2vps086yfz3nkw6d6b210crxi7jdswg-python3.14-urllib3-future-2.18.901-dist
```
---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- calendar-cli
- calendar-cli.dist
- errands
- gtg
- open-web-calendar
- open-web-calendar.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python314Packages.caldav
- python314Packages.caldav.dist
- python314Packages.niquests
- python314Packages.niquests.dist
- python314Packages.urllib3-future
- python314Packages.urllib3-future.dist
- tests.home-assistant-component-tests.caldav

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- calendar-cli
- calendar-cli.dist
- errands
- gtg
- open-web-calendar
- open-web-calendar.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python314Packages.caldav
- python314Packages.caldav.dist
- python314Packages.niquests
- python314Packages.niquests.dist
- python314Packages.urllib3-future
- python314Packages.urllib3-future.dist
- tests.home-assistant-component-tests.caldav

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- calendar-cli
- calendar-cli.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python314Packages.caldav
- python314Packages.caldav.dist

  :white_check_mark: 8 packages built:

- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python314Packages.niquests
- python314Packages.niquests.dist
- python314Packages.urllib3-future
- python314Packages.urllib3-future.dist

---

Error logs: `x86_64-darwin`

python313Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchCompType - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchWithoutCompType - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
= 7 failed, 112 passed, 2 skipped, 1 deselected, 1 xfailed, 70 warnings, 113 errors in 826.28s (0:13:46) =</pre>

python314Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchCompType - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchWithoutCompType - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
= 7 failed, 112 passed, 2 skipped, 1 deselected, 1 xfailed, 70 warnings, 113 errors in 821.55s (0:13:41) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- calendar-cli
- calendar-cli.dist
- python313Packages.caldav
- python313Packages.caldav.dist
- python314Packages.caldav
- python314Packages.caldav.dist

  :white_check_mark: 8 packages built:

- python313Packages.niquests
- python313Packages.niquests.dist
- python313Packages.urllib3-future
- python313Packages.urllib3-future.dist
- python314Packages.niquests
- python314Packages.niquests.dist
- python314Packages.urllib3-future
- python314Packages.urllib3-future.dist

---

Error logs: `aarch64-darwin`

python313Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchCompType - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchWithoutCompType - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - PermissionError: [Errno 1] error while attempting to bind on address (&#x27;::1&#x27;...
= 7 failed, 112 passed, 2 skipped, 1 deselected, 1 xfailed, 70 warnings, 113 errors in 785.86s (0:13:05) =</pre>

python314Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateTaskListAndTodo - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodos - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchCompType - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoDatesearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSearchWithoutCompType - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoCompletion - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteSafe - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testTodoRecurringCompleteThisandfuture - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUtf8Event - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testUnicodeEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testSetCalendarProperties - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testLookupEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testCreateOverwriteDeleteEvent - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testDateSearchAndFreeBusy - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testRecurringDateWithExceptionSearch - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testEditSingleRecurrence - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testOffsetURL - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/test_caldav.py::TestForServerLocalXandikos::testObjects - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
= 7 failed, 112 passed, 2 skipped, 1 deselected, 1 xfailed, 70 warnings, 113 errors in 790.65s (0:13:10) =</pre>
