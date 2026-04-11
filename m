From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.attrs-strict: fix tests
Date: Sat, 11 Apr 2026 13:00:32 +0000
Message-ID: <508956.c4229464120@nixpkgs.nixlore.dev>
In-Reply-To: <508956@nixpkgs.nixlore.dev>
References: <508956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508956#issuecomment-4229464120
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508956`
Commit: `93642786e71c2fbe96d42cd2b5383f9b69979c19`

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
======================== 5 warnings, 3 errors in 2.39s =========================
stopping postgresql
waiting for server to shut down....2026-04-11 12:49:53.233 UTC [530] LOG:  received fast shutdown request
2026-04-11 12:49:53.311 UTC [530] LOG:  aborting any active transactions
2026-04-11 12:49:53.313 UTC [530] LOG:  background worker &quot;logical replication launcher&quot; (PID 536) exited with exit code 1
2026-04-11 12:49:53.313 UTC [531] LOG:  shutting down
2026-04-11 12:49:53.379 UTC [531] LOG:  checkpoint starting: shutdown immediate
............2026-04-11 12:50:05.251 UTC [531] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.102 s, sync=11.454 s, total=11.939 s; sync files=308, longest=0.245 s, average=0.038 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915758, redo lsn=0/1915758
2026-04-11 12:50:05.255 UTC [530] LOG:  database system is shut down
 done
server stopped</pre>
