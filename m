From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-socketio: 5.6.1 -> 5.7.2
Date: Fri, 13 Nov 2026 08:18:13 +0000
Message-ID: <572031.c6847795739@nixpkgs.nixlore.dev>
In-Reply-To: <572031@nixpkgs.nixlore.dev>
References: <572031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572031#issuecomment-6847795739
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572031`
Commit: `63526cb71ebd7eade6230b6e3af384754e3288c0`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- pgadmin4-desktopmode
- pgadmin4

  ✅ 10 packages built:

- python314Packages.flask-socketio
- btrpa-scan
- ttnn-visualizer
- changedetection-io
- onionshare
- shelfmark
- powerhub
- gdbgui
- onionshare-gui
- python313Packages.flask-socketio

---

pgadmin4-desktopmode
<pre>					OIDC get_user_profile Calls Userinfo,
					Session After Redirect Has Provider Name Not Live Object,
					OAuth2 Callback Without Provider State Redirects,
					OAuth2 openid Scope Without Metadata URL Fails Fast)
		WebserverLoginMockTestCase (Webserver Authentication)

======================================================================

Please check output in file: /build/source/pip-build/pgadmin4/regression/regression.log

stopping postgresql
waiting for server to shut down....2026-11-13 08:17:56.788 UTC [11840] LOG:  received fast shutdown request
2026-11-13 08:17:56.798 UTC [11840] LOG:  aborting any active transactions
2026-11-13 08:17:56.799 UTC [11840] LOG:  background worker &quot;logical replication launcher&quot; (PID 11849) exited with exit code 1
2026-11-13 08:17:56.799 UTC [11844] LOG:  shutting down
2026-11-13 08:17:56.804 UTC [11844] LOG:  checkpoint starting: shutdown immediate
2026-11-13 08:17:56.833 UTC [11844] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.007 s, sync=0.006 s, total=0.035 s; sync files=2, longest=0.005 s, average=0.003 s; distance=7 kB, estimate=6063 kB; lsn=0/A981338, redo lsn=0/A981338
2026-11-13 08:17:56.858 UTC [11840] LOG:  database system is shut down
 done
server stopped</pre>

pgadmin4
<pre>					OIDC get_user_profile Calls Userinfo,
					Session After Redirect Has Provider Name Not Live Object,
					OAuth2 Callback Without Provider State Redirects,
					OAuth2 openid Scope Without Metadata URL Fails Fast)
		WebserverLoginMockTestCase (Webserver Authentication)

======================================================================

Please check output in file: /build/source/pip-build/pgadmin4/regression/regression.log

stopping postgresql
waiting for server to shut down....2026-11-13 08:17:50.611 UTC [11749] LOG:  received fast shutdown request
2026-11-13 08:17:50.616 UTC [11749] LOG:  aborting any active transactions
2026-11-13 08:17:50.617 UTC [11749] LOG:  background worker &quot;logical replication launcher&quot; (PID 11758) exited with exit code 1
2026-11-13 08:17:50.617 UTC [11753] LOG:  shutting down
2026-11-13 08:17:50.622 UTC [11753] LOG:  checkpoint starting: shutdown immediate
2026-11-13 08:17:50.678 UTC [11753] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.022 s, sync=0.007 s, total=0.061 s; sync files=2, longest=0.005 s, average=0.003 s; distance=6 kB, estimate=6066 kB; lsn=0/A990120, redo lsn=0/A990120
2026-11-13 08:17:50.707 UTC [11749] LOG:  database system is shut down
 done
server stopped</pre>
