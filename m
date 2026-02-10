From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.limits: 5.6.0 -> 5.8.0
Date: Tue, 10 Feb 2026 20:32:49 +0000
Message-ID: <487455.c3880554991@nixpkgs.nixlore.dev>
In-Reply-To: <487455@nixpkgs.nixlore.dev>
References: <487455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487455#issuecomment-3880554991
X-GitHub-Login: sarahec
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

- fittrackee
- fittrackee.dist

  :white_check_mark: 31 packages built:

- calibre-web
- calibre-web.dist
- dnsrecon
- dnsrecon.dist
- frigate
- gitingest (python313Packages.gitingest)
- gitingest.dist (python313Packages.gitingest.dist)
- irrd
- irrd.dist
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

fittrackee
<pre>fittrackee/tests/oauth2/test_oauth2_routes.py::TestOAuthIssueRefreshToken::test_it_revokes_old_token
  /build/source/fittrackee/oauth2/grants.py:69: LegacyAPIWarning: The Query.get() method is considered legacy as of the 1.x series of SQLAlchemy and becomes a legacy construct in 2.0. The method is now available as Session.get() (deprecated since: 2.0) (Background on SQLAlchemy 2.0 at: https://sqlalche.me/e/b8d9)
    return User.query.get(credential.user_id)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============== 4346 passed, 11745 warnings in 893.66s (0:14:53) ===============
stopping postgresql
waiting for server to shut down....2026-02-10 20:31:28.062 UTC [987] LOG:  received fast shutdown request
2026-02-10 20:31:28.071 UTC [987] LOG:  aborting any active transactions
2026-02-10 20:31:28.072 UTC [987] LOG:  background worker &quot;logical replication launcher&quot; (PID 993) exited with exit code 1
........................................................... failed
pg_ctl: server does not shut down
stopping postgresql
waiting for server to shut down....................2026-02-10 20:32:44.647 UTC [988] LOG:  checkpoint complete: wrote 12998 buffers (79.3%); 0 WAL file(s) added, 16 removed, 35 recycled; write=173.892 s, sync=75.071 s, total=250.483 s; sync files=116723, longest=0.005 s, average=0.001 s; distance=848425 kB, estimate=966259 kB; lsn=1/227E9DB8, redo lsn=1/6F63140
2026-02-10 20:32:44.652 UTC [988] LOG:  shutting down
2026-02-10 20:32:44.657 UTC [988] LOG:  checkpoint starting: shutdown immediate
.2026-02-10 20:32:45.456 UTC [988] LOG:  checkpoint complete: wrote 4386 buffers (26.8%); 0 WAL file(s) added, 0 removed, 28 recycled; write=0.031 s, sync=0.039 s, total=0.804 s; sync files=74, longest=0.005 s, average=0.001 s; distance=451099 kB, estimate=914743 kB; lsn=1/227E9E30, redo lsn=1/227E9E30
2026-02-10 20:32:45.485 UTC [987] LOG:  database system is shut down
 done
server stopped</pre>
