From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: 5.6.0 -> 5.8.0
Date: Sun, 08 Feb 2026 17:13:30 +0000
Message-ID: <487455.c3867624680@nixpkgs.nixlore.dev>
In-Reply-To: <487455@nixpkgs.nixlore.dev>
References: <487455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487455#issuecomment-3867624680
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 487455`
Commit: `c9a5ce669cb9b96d3b02204afe03b99ae0c58a5b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- irrd
- irrd.dist

  :white_check_mark: 31 packages built:

- calibre-web
- calibre-web.dist
- dnsrecon
- dnsrecon.dist
- fittrackee
- fittrackee.dist
- frigate
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist
- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.limits
- python314Packages.limits.dist
- python314Packages.slowapi
- python314Packages.slowapi.dist
- theharvester
- theharvester.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- irrd
- irrd.dist

  :white_check_mark: 31 packages built:

- calibre-web
- calibre-web.dist
- dnsrecon
- dnsrecon.dist
- fittrackee
- fittrackee.dist
- frigate
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist
- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.limits
- python314Packages.limits.dist
- python314Packages.slowapi
- python314Packages.slowapi.dist
- theharvester
- theharvester.dist

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- calibre-web
- calibre-web.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- theharvester
- theharvester.dist

  :white_check_mark: 22 packages built:

- dnsrecon
- dnsrecon.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- octoprint
- octoprint.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist
- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.limits
- python314Packages.limits.dist
- python314Packages.slowapi
- python314Packages.slowapi.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- calibre-web
- calibre-web.dist

  :white_check_mark: 26 packages built:

- dnsrecon
- dnsrecon.dist
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python313Packages.limits
- python313Packages.limits.dist
- python313Packages.slowapi
- python313Packages.slowapi.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist
- python314Packages.gitingest
- python314Packages.gitingest.dist
- python314Packages.libretranslate
- python314Packages.libretranslate.dist
- python314Packages.limits
- python314Packages.limits.dist
- python314Packages.slowapi
- python314Packages.slowapi.dist
- theharvester
- theharvester.dist

---

Error logs: `x86_64-linux`

irrd
<pre>ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_missing_confirm - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_login_requirement - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - RuntimeError: generator didn&#x27;t yield
=========== 604 passed, 60 warnings, 168 errors in 89.34s (0:01:29) ============
stopping postgresql
waiting for server to shut down...2026-02-08 17:04:05.895 UTC [1196] LOG:  received fast shutdown request
.2026-02-08 17:04:05.895 UTC [1196] LOG:  aborting any active transactions
2026-02-08 17:04:05.897 UTC [1196] LOG:  background worker &quot;logical replication launcher&quot; (PID 1202) exited with exit code 1
2026-02-08 17:04:05.898 UTC [1197] LOG:  shutting down
2026-02-08 17:04:05.898 UTC [1197] LOG:  checkpoint starting: shutdown immediate
.2026-02-08 17:04:06.907 UTC [1197] LOG:  checkpoint complete: wrote 279 buffers (1.7%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.007 s, sync=0.108 s, total=1.010 s; sync files=22336, longest=0.002 s, average=0.001 s; distance=21139 kB, estimate=21139 kB; lsn=0/2DBA3C0, redo lsn=0/2DBA3C0
2026-02-08 17:04:06.915 UTC [1196] LOG:  database system is shut down
 done
server stopped</pre>

---

Error logs: `aarch64-linux`

irrd
<pre>ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_missing_confirm - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateInitiate::test_mntner_does_not_exist - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_login_requirement - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_mfa_requirement - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_render_form - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_valid_submit - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_password - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_invalid_token_or_unknown_id - RuntimeError: generator didn&#x27;t yield
ERROR irrd/webui/tests/test_endpoints_mntners.py::TestMntnerMigrateComplete::test_missing_confirm - RuntimeError: generator didn&#x27;t yield
=========== 604 passed, 60 warnings, 168 errors in 105.81s (0:01:45) ===========
stopping postgresql
waiting for server to shut down....2026-02-08 17:04:22.931 UTC [1197] LOG:  received fast shutdown request
2026-02-08 17:04:22.931 UTC [1197] LOG:  aborting any active transactions
2026-02-08 17:04:22.936 UTC [1197] LOG:  background worker &quot;logical replication launcher&quot; (PID 1203) exited with exit code 1
2026-02-08 17:04:22.938 UTC [1198] LOG:  shutting down
2026-02-08 17:04:22.938 UTC [1198] LOG:  checkpoint starting: shutdown immediate
2026-02-08 17:04:23.600 UTC [1198] LOG:  checkpoint complete: wrote 289 buffers (1.8%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.009 s, sync=0.085 s, total=0.663 s; sync files=22336, longest=0.001 s, average=0.001 s; distance=21103 kB, estimate=21103 kB; lsn=0/2DB1690, redo lsn=0/2DB1690
2026-02-08 17:04:23.607 UTC [1197] LOG:  database system is shut down
 done
server stopped</pre>
