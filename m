From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wassima: 2.1.0 -> 2.1.1
Date: Tue, 09 Jun 2026 06:29:41 +0000
Message-ID: <529750.c4656772254@nixpkgs.nixlore.dev>
In-Reply-To: <529750@nixpkgs.nixlore.dev>
References: <529750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529750#issuecomment-4656772254
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529750`
Commit: [`874f15227e41fd82a50819b05f53934c92470d85`](https://github.com/NixOS/nixpkgs/commit/874f15227e41fd82a50819b05f53934c92470d85) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/874f15227e41fd82a50819b05f53934c92470d85..pull/529750/head))
Merge: [`9327ea00409f39ce0396b89df6b0376774c61d42`](https://github.com/NixOS/nixpkgs/commit/9327ea00409f39ce0396b89df6b0376774c61d42)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27186934599

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529750-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ssngdd4cjsm99xsnjp6bpm97jk2jbijw-calendar-cli-1.0.2 \
  /nix/store/dnpsxg8xpac89d2fm1r42phmlz7vr5ka-calendar-cli-1.0.2-dist \
  /nix/store/prrbdk7r0abqhh8s170vbb2rcsr0bq93-errands-46.2.10 \
  /nix/store/nkr7jbzc14bknwdkp6bkq5akna299ycj-gtg-0.6 \
  /nix/store/xqci94mbcbvri744avqjdvckv9w2s7y0-open-web-calendar-1.51 \
  /nix/store/svd3mmaz4ngr1l11bdjgf9yi76vm7zi2-open-web-calendar-1.51-dist \
  /nix/store/pppjj99l4jnxbg5ci7sf66ks48pjyk3y-python3.13-caldav-3.2.1 \
  /nix/store/sdhfys76h8xp954r10pflba2narrrskr-python3.13-caldav-3.2.1-dist \
  /nix/store/ahwvl3riwylf60f7j4dq4aai8pd2r3rx-python3.13-caldav-2.2.6 \
  /nix/store/5z9cd9c69msm5rn47zlisxzs66b1rl1v-python3.13-caldav-2.2.6-dist \
  /nix/store/i2z1b5zb1c0g80jniwzljxq405vxxlqn-python3.13-niquests-3.19.0 \
  /nix/store/wrajrkp3lnlf06mg68z9rsw2ss11idhf-python3.13-niquests-3.19.0-dist \
  /nix/store/456l7425bkb28qnp1k6pzq7gfkqhr55p-python3.13-wassima-2.1.1 \
  /nix/store/j1xg48vmbsgq0p7xp7iby1y7p2lrdi61-python3.13-wassima-2.1.1-dist \
  /nix/store/vbi3x0ff84kbi6r21q5qwmg28868wz54-python3.14-caldav-3.2.1 \
  /nix/store/y6pxwgc4ljpic8pifhamjlraq18wrfbw-python3.14-caldav-3.2.1-dist \
  /nix/store/2g6hiik50h3dkc31a7mv94j0clyrvn30-python3.14-caldav-2.2.6 \
  /nix/store/b91p4x9fig6x1aq0nbci80y6nwwd3b9c-python3.14-caldav-2.2.6-dist \
  /nix/store/81c1kals3599wxp7vs6bkplmyrmnh73a-python3.14-niquests-3.19.0 \
  /nix/store/1lik6p6nwcxgnr118j0bh7gcx317ymhj-python3.14-niquests-3.19.0-dist \
  /nix/store/y1y8rs4ivnv6v4ca8z6hh9hgya6vzn47-python3.14-wassima-2.1.1 \
  /nix/store/8isjddg3ry2jics0fk53map73yibz3z5-python3.14-wassima-2.1.1-dist \
  /nix/store/zq0apxpmfp7l561wcqdv72aaa122fqm4-homeassistant-test-caldav-2026.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529750-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7s7r3140ipa4gpzpfaijrix0aabrlhh6-calendar-cli-1.0.2 \
  /nix/store/ndwzim6sfl1xsayaph5ydbqv7gg4g0jp-calendar-cli-1.0.2-dist \
  /nix/store/pgabd6r2aj9a8wy04jia8hn2r0qg6xy5-errands-46.2.10 \
  /nix/store/8ijqazlnl7ivgb5gxfr9y085pzinrw84-gtg-0.6 \
  /nix/store/b6i347agr50h49pzlysg17x3w876jh1i-open-web-calendar-1.51 \
  /nix/store/9ynjamyg54d2za67kizdapzzkvcmf4yn-open-web-calendar-1.51-dist \
  /nix/store/xq75932bgns2bz010frkkkwzh4zzd1bz-python3.13-caldav-3.2.1 \
  /nix/store/0snlmdhv1pxx2w6vrhdnjr2vxjbc8wn1-python3.13-caldav-3.2.1-dist \
  /nix/store/2pfb7n63q77lmb81fx52qrmw3zmxa26v-python3.13-caldav-2.2.6 \
  /nix/store/p5ddjixr6pq5qqjlw9wa1zpanh9jkz2y-python3.13-caldav-2.2.6-dist \
  /nix/store/nzx03qsbm3v215kx33sz4bbyj37hvsbm-python3.13-niquests-3.19.0 \
  /nix/store/gpczgjcxljdqg994cqgcqp3mari7jn20-python3.13-niquests-3.19.0-dist \
  /nix/store/kv584bxhfhgsc0q8mbfbikgs9hslr3hb-python3.13-wassima-2.1.1 \
  /nix/store/1jnn80jsigx3xdykkzh6x1sjvkizpc3w-python3.13-wassima-2.1.1-dist \
  /nix/store/l2fjm5ivk0nddjn4d8snq76wq582z0wm-python3.14-caldav-3.2.1 \
  /nix/store/vk5v0nfsjbxxlxvxn5dnr3japbzmjw8r-python3.14-caldav-3.2.1-dist \
  /nix/store/n022mizc8kljfmb0bvnxdy7zicq5aq20-python3.14-caldav-2.2.6 \
  /nix/store/m0x5wql5d5z4p5703sdd2sbhm6hmx1vg-python3.14-caldav-2.2.6-dist \
  /nix/store/jg8gqmg9gd2jahyx2f54j6i3kcxgrpqk-python3.14-niquests-3.19.0 \
  /nix/store/zjq8bcgsm9c54gck4d4fd6sal93xi1qs-python3.14-niquests-3.19.0-dist \
  /nix/store/cvakgq84an88z9gash3b3y1fibkh7ky1-python3.14-wassima-2.1.1 \
  /nix/store/bvcii2grjlxa9jbdbq9r7636zha7iabr-python3.14-wassima-2.1.1-dist \
  /nix/store/hk7yfv42lwgkf34b8kxpr7r050dalv2w-homeassistant-test-caldav-2026.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529750-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/s80s7157fzq9qxihkbgjli7zlanw2kiw-python3.13-niquests-3.19.0 \
  /nix/store/n49krl4yixw1wkap4drzv1azcfxgvfd5-python3.13-niquests-3.19.0-dist \
  /nix/store/y93vq73nn26r17bymz6xd92skkkq1i04-python3.13-wassima-2.1.1 \
  /nix/store/zg19gxl4chjg86vdzzwkx3y2z0rswiv6-python3.13-wassima-2.1.1-dist \
  /nix/store/nyzv0j4dkflhq1ynx5k83jwnzj5zj3g6-python3.14-niquests-3.19.0 \
  /nix/store/qgywn3ajbbjsrcgbxnff3rdi520sk49i-python3.14-niquests-3.19.0-dist \
  /nix/store/ilg0cg5akrs610w2764qhji8m99piv85-python3.14-wassima-2.1.1 \
  /nix/store/mz6gi5cn0rxpqvv6pqnhk7x2zniw09hg-python3.14-wassima-2.1.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529750-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/32ll87b7qcraksk5f9c7cnv2b9j4incx-python3.13-niquests-3.19.0 \
  /nix/store/ff6qh4ricd72vz7ly4hyvwhbn626nl7w-python3.13-niquests-3.19.0-dist \
  /nix/store/rib4b4ycm239s4ph4kcj3qcfw3cx6dyw-python3.13-wassima-2.1.1 \
  /nix/store/j7pcsszq2hhy2p2h5h3dqg2s3kq4hvww-python3.13-wassima-2.1.1-dist \
  /nix/store/b6a507dgmmjkzhllvxk4sf3h6xhpc3r9-python3.14-niquests-3.19.0 \
  /nix/store/8lf2sf70r0dafm7wcw49si1ghggwyq9s-python3.14-niquests-3.19.0-dist \
  /nix/store/6b5y0pq803ycflrqyfn3mmawj26j1w9s-python3.14-wassima-2.1.1 \
  /nix/store/x14k898rqhc3gj6va8m1whn4jpj0k8p2-python3.14-wassima-2.1.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- calendar-cli
- errands
- gtg
- open-web-calendar
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.niquests
- python313Packages.wassima
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.niquests
- python314Packages.wassima
- tests.home-assistant-components.caldav

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- calendar-cli
- errands
- gtg
- open-web-calendar
- python313Packages.caldav
- python313Packages.caldav_2
- python313Packages.niquests
- python313Packages.wassima
- python314Packages.caldav
- python314Packages.caldav_2
- python314Packages.niquests
- python314Packages.wassima
- tests.home-assistant-components.caldav

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- calendar-cli
- python313Packages.caldav
- python313Packages.caldav_2
- python314Packages.caldav
- python314Packages.caldav_2

  :white_check_mark: 4 packages built:

- python313Packages.niquests
- python313Packages.wassima
- python314Packages.niquests
- python314Packages.wassima

---

Error logs: `x86_64-darwin`

python313Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerXandikos::testTodos - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testSearchCompType - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoDatesearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testSearchWithoutCompType - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoCompletion - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoRecurringCompleteSafe - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testTodoRecurringCompleteThisandfuture - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testUtf8Event - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testUnicodeEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testSetCalendarProperties - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testLookupEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testCreateOverwriteDeleteEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testDateSearchAndFreeBusy - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testRecurringDateSearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testRecurringDateWithExceptionSearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testEditSingleRecurrence - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testOffsetURL - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerXandikos::testObjects - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_examples.py::TestExamples::test_rfc8764_test_conf - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-37...
= 24 failed, 719 passed, 52 skipped, 1 xpassed, 75 errors in 372.37s (0:06:12) =</pre>

python313Packages.caldav_2
<pre>    File &quot;/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/threading.py&quot;, line 1044, in _bootstrap_inner
      self.run()
      ~~~~~~~~^^
    File &quot;/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/threading.py&quot;, line 995, in run
      self._target(*self._args, **self._kwargs)
      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/yf2jsy5n9wh7kmvg73s1qwcxgpj2a0ih-radicale-3.7.4/lib/python3.13/site-packages/radicale/server.py&quot;, line 334, in serve
      raise RuntimeError(&quot;No servers started&quot;)
  RuntimeError: No servers started

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testOffsetURL - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_docs.py::DocTests::test_tutorial - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_examples.py::TestExamples::test_collation - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
= 3 failed, 166 passed, 9 skipped, 2 deselected, 1 xfailed, 33 warnings in 142.92s (0:02:22) =</pre>

python314Packages.caldav
<pre>FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_todos - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForXandikos::test_issue_397 - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_principal_make_calendar - assert None is not None
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_load_event - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_multi_get - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_sync - assert 10 == 5
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_search_sort_todo - niquests.exceptions.ConnectionError: Remote end closed connection without r...
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_todos - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_todo_recurring_complete_thisandfuture - niquests.exceptions.ConnectionError: Remote end closed connection without r...
FAILED tests/test_async_integration.py::TestAsyncForRadicale::test_edit_single_recurrence - assert 0 == 1
FAILED tests/test_caldav.py::TestGetDAVClient::testAutoEmbeddedServer - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-13...
FAILED tests/test_caldav.py::test_get_davclient_returns_none_without_env_or_config - IsADirectoryError: [Errno 21] Is a directory: &#x27;//.config//caldav/calendar.c...
FAILED tests/test_caldav.py::TestGetCalendarsConfig::test_calendar_name_from_config_filters - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-14...
FAILED tests/test_caldav.py::TestGetCalendarsConfig::test_multi_server_meta_section - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-14...
FAILED tests/test_caldav.py::TestProxy::testNoProxyRaisesError - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
FAILED tests/test_caldav.py::TestProxy::testWithProxyParams - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-10...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_object_by_uid - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_copy_event - niquests.exceptions.ConnectionError: Remote end closed connection without r...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_object_by_sync_token - niquests.exceptions.ConnectionError: Remote end closed connection without r...
= 23 failed, 773 passed, 70 skipped, 1 xpassed, 3 errors in 1158.89s (0:19:18) =</pre>

python314Packages.caldav_2
<pre>    File &quot;/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/threading.py&quot;, line 1024, in run
      self._target(*self._args, **self._kwargs)
      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/nix/store/kppwqzrali3li38w1rb7s2pl3ahzjs2v-radicale-3.7.4/lib/python3.14/site-packages/radicale/server.py&quot;, line 334, in serve
      raise RuntimeError(&quot;No servers started&quot;)
  RuntimeError: No servers started

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_caldav.py::TestGetDAVClient::testEnvironment - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testFindCalendarOwner - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_docs.py::DocTests::test_tutorial - OSError: [Errno 66] Directory not empty: &#x27;/nix/build/nix-4949-1838866022/tm...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testSchedulingInfo - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testGetCalendar - AssertionError
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testCalendarByFullURL - AssertionError
= 3 failed, 164 passed, 8 skipped, 2 deselected, 1 xfailed, 43 warnings, 3 errors in 154.91s (0:02:34) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- calendar-cli
- python313Packages.caldav
- python313Packages.caldav_2
- python314Packages.caldav
- python314Packages.caldav_2

  :white_check_mark: 4 packages built:

- python313Packages.niquests
- python313Packages.wassima
- python314Packages.niquests
- python314Packages.wassima

---

Error logs: `aarch64-darwin`

python313Packages.caldav
<pre>ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_todo_recurring_complete_safe - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_todo_recurring_complete_thisandfuture - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_todo_datesearch - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_journal_list_and_journal_entry - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_get_calendar - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_calendar_by_full_url - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_find_calendar_owner - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_issue_397 - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_add_organizer_full - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_change_attendee_status_with_email_given - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_add_orphaned_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_edit_single_recurrence - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_child_parent - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_offset_url - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_calendar_and_event_from_vobject - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_event_from_ical - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_set_due - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_async_integration.py::TestAsyncForRadicale::test_create_task_list_and_todo - niquests.exceptions.ConnectionError: AsyncHTTPConnectionPool(host=&#x27;localhos...
ERROR tests/test_caldav.py::TestGetCalendarsConfig::test_multi_server_meta_section - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-15...
= 25 failed, 738 passed, 60 skipped, 1 xpassed, 47 errors in 889.01s (0:14:49) =</pre>

python313Packages.caldav_2
<pre>FAILED tests/test_caldav.py::TestForServerLocalRadicale::testSearchTodos - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateChildParent - assert 0 == 1
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testSetDue - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateJournalListAndJournalEntry - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateTaskListAndTodo - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testTodoCompletion - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testTodoRecurringCompleteSafe - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testTodoRecurringCompleteThisandfuture - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testUtf8Event - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateOverwriteDeleteEvent - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testEditSingleRecurrence - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testOffsetURL - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testCreateJournalListAndJournalEntry - OSError: [Errno 66] Directory not empty: &#x27;/nix/build/nix-30689-2853186346/t...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testTodoCompletion - OSError: [Errno 66] Directory not empty: &#x27;/nix/build/nix-30689-2853186346/t...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testTodoRecurringCompleteSafe - OSError: [Errno 66] Directory not empty: &#x27;/nix/build/nix-30689-2853186346/t...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testTodoRecurringCompleteThisandfuture - OSError: [Errno 66] Directory not empty: &#x27;/nix/build/nix-30689-2853186346/t...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testSetCalendarProperties - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testRecurringDateSearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testObjects - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
= 22 failed, 144 passed, 9 skipped, 2 deselected, 1 xfailed, 41 warnings, 7 errors in 126.60s (0:02:06) =</pre>

python314Packages.caldav
<pre>ERROR tests/test_caldav.py::TestForServerRadicale::testCreateTaskListAndTodo - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testTodos - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testSearchCompType - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testTodoDatesearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testSearchWithoutCompType - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testTodoCompletion - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testTodoRecurringCompleteSafe - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testTodoRecurringCompleteThisandfuture - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testUtf8Event - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testUnicodeEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testSetCalendarProperties - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testLookupEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testCreateOverwriteDeleteEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testDateSearchAndFreeBusy - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testRecurringDateSearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testRecurringDateWithExceptionSearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testEditSingleRecurrence - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testOffsetURL - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerRadicale::testObjects - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
= 19 failed, 662 passed, 42 skipped, 1 xpassed, 148 errors in 1167.41s (0:19:27) =</pre>

python314Packages.caldav_2
<pre>FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateCalendarAndEventFromVobject - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testGetSupportedComponents - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testSearchTodos - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateChildParent - niquests.exceptions.ConnectionError: Remote end closed connection without r...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testSetDue - niquests.exceptions.ConnectionError: Remote end closed connection without r...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testCreateTaskListAndTodo - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testTodos - niquests.exceptions.ConnectionError: Remote end closed connection without r...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testTodoDatesearch - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testTodoCompletion - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testUtf8Event - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testLookupEvent - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testDateSearchAndFreeBusy - caldav.lib.error.PutError: PutError at &#x27;409 Conflict
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testEditSingleRecurrence - niquests.exceptions.ConnectionError: Remote end closed connection without r...
FAILED tests/test_caldav.py::TestForServerLocalRadicale::testOffsetURL - caldav.lib.error.NotFoundError: NotFoundError at &#x27;404 Not Found
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testSearchShouldYieldData - AssertionError
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testPrincipal - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testSearchSortTodo - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testCreateOverwriteDeleteEvent - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
ERROR tests/test_caldav.py::TestForServerLocalRadicale::testRecurringDateSearch - niquests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
= 25 failed, 139 passed, 9 skipped, 2 deselected, 1 xfailed, 33 warnings, 5 errors in 123.41s (0:02:03) =</pre>
