From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.attrs-strict: fix tests
Date: Sat, 11 Apr 2026 22:24:03 +0000
Message-ID: <508956.c4230285773@nixpkgs.nixlore.dev>
In-Reply-To: <508956@nixpkgs.nixlore.dev>
References: <508956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508956#issuecomment-4230285773
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure the failures are unrelated.

## `nixpkgs-review` result for [#508956](https://github.com/NixOS/nixpkgs/pull/508956)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508956`
Commit: [`6ad9793d5449c9482f645569cae55e5fbd98bcce`](https://github.com/NixOS/nixpkgs/commit/6ad9793d5449c9482f645569cae55e5fbd98bcce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ad9793d5449c9482f645569cae55e5fbd98bcce..pull/508956/head))
Merge: [`beffb606e3a65de9ef40d3f8510cfa0ee8514873`](https://github.com/NixOS/nixpkgs/commit/beffb606e3a65de9ef40d3f8510cfa0ee8514873)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/24292608392

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist

  :white_check_mark: 27 packages built:

- python313Packages.attrs-strict
- python313Packages.attrs-strict.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.attrs-strict
- python314Packages.attrs-strict.dist
- python314Packages.swh-model
- python314Packages.swh-model.dist
- swh

---

Error logs: `x86_64-linux`

python314Packages.swh-core
<pre>  /build/source/swh/core/api/tests/test_rpc_server_asynchronous.py:15: DeprecationWarning: Inheritance class MyRPCServerApp from web.Application is discouraged
    class MyRPCServerApp(RPCServerApp):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR swh/core/tests/test_cli_nar.py - shutil.RegistryError: .tar.zst is already registered for &quot;zstdtar&quot;
ERROR swh/core/tests/test_nar.py - shutil.RegistryError: .tar.zst is already registered for &quot;zstdtar&quot;
ERROR swh/core/tests/test_tarball.py - shutil.RegistryError: .tar.zst is already registered for &quot;zstdtar&quot;
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 5 warnings, 3 errors in 1.65s =========================
stopping postgresql
waiting for server to shut down....2026-04-11 22:06:31.728 UTC [530] LOG:  received fast shutdown request
2026-04-11 22:06:31.730 UTC [530] LOG:  aborting any active transactions
2026-04-11 22:06:31.731 UTC [530] LOG:  background worker &quot;logical replication launcher&quot; (PID 536) exited with exit code 1
2026-04-11 22:06:31.733 UTC [531] LOG:  shutting down
2026-04-11 22:06:31.734 UTC [531] LOG:  checkpoint starting: shutdown immediate
2026-04-11 22:06:31.939 UTC [531] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.061 s, sync=0.121 s, total=0.206 s; sync files=308, longest=0.003 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915758, redo lsn=0/1915758
2026-04-11 22:06:31.952 UTC [530] LOG:  database system is shut down
 done
server stopped</pre>

---
### `aarch64-linux`

  :x: 27 packages failed to build:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- swh

  :white_check_mark: 18 packages built:

- python313Packages.attrs-strict
- python313Packages.attrs-strict.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.attrs-strict
- python314Packages.attrs-strict.dist
- python314Packages.swh-model
- python314Packages.swh-model.dist

---

Error logs: `aarch64-linux`

python313Packages.swh-journal
<pre>
pytest introspection follows:

Args:
assert ({&#x27;something&#x27;: [&#x27;value1&#x27;]},) == ({&#x27;else&#x27;: [&#x27;v... [&#x27;value1&#x27;]},)

  At index 0 diff: {&#x27;something&#x27;: [&#x27;value1&#x27;]} != {&#x27;something&#x27;: [&#x27;value1&#x27;], &#x27;else&#x27;: [&#x27;value2&#x27;]}

  Full diff:
    (
        {
  -         &#x27;else&#x27;: [
  -             &#x27;value2&#x27;,
  -         ],
            &#x27;something&#x27;: [
                &#x27;value1&#x27;,
            ],
        },
    )
============= 1 failed, 53 passed, 1 warning in 158.73s (0:02:38) ==============</pre>

python314Packages.swh-core
<pre>  /build/source/swh/core/api/tests/test_rpc_server_asynchronous.py:15: DeprecationWarning: Inheritance class MyRPCServerApp from web.Application is discouraged
    class MyRPCServerApp(RPCServerApp):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR swh/core/tests/test_cli_nar.py - shutil.RegistryError: .tar.zst is already registered for &quot;zstdtar&quot;
ERROR swh/core/tests/test_nar.py - shutil.RegistryError: .tar.zst is already registered for &quot;zstdtar&quot;
ERROR swh/core/tests/test_tarball.py - shutil.RegistryError: .tar.zst is already registered for &quot;zstdtar&quot;
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
======================== 5 warnings, 3 errors in 1.04s =========================
stopping postgresql
waiting for server to shut down....2026-04-11 22:05:44.424 UTC [530] LOG:  received fast shutdown request
2026-04-11 22:05:44.427 UTC [530] LOG:  aborting any active transactions
2026-04-11 22:05:44.429 UTC [530] LOG:  background worker &quot;logical replication launcher&quot; (PID 536) exited with exit code 1
2026-04-11 22:05:44.430 UTC [531] LOG:  shutting down
2026-04-11 22:05:44.430 UTC [531] LOG:  checkpoint starting: shutdown immediate
2026-04-11 22:05:44.534 UTC [531] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.042 s, sync=0.061 s, total=0.105 s; sync files=308, longest=0.003 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915748, redo lsn=0/1915748
2026-04-11 22:05:44.539 UTC [530] LOG:  database system is shut down
 done
server stopped</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 37 packages built:

- python313Packages.attrs-strict
- python313Packages.attrs-strict.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-model
- python313Packages.swh-model.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.attrs-strict
- python314Packages.attrs-strict.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-model
- python314Packages.swh-model.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- swh
