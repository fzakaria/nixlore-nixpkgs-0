From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.python-engineio: 4.13.5 -> 4.15.1, python3Packages.python-socketio: 5.17.0 -> 5.18.1
Date: Wed, 11 Nov 2026 15:58:07 +0000
Message-ID: <586645.c6800600328@nixpkgs.nixlore.dev>
In-Reply-To: <586645@nixpkgs.nixlore.dev>
References: <586645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586645#issuecomment-6800600328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586645`
Commit: `79e28258732a8f13cc6aafa48da39f051f23b3c3`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- pgadmin4-desktopmode
- pgadmin4

  ✅ 55 packages built:

- maigret
- appdaemon
- powerhub
- gdbgui
- python313Packages.aioaudiobookshelf
- home-assistant-custom-components.sensi
- btrpa-scan
- faraday-agent-dispatcher
- onionshare
- python313Packages.locust
- python313Packages.python-engineio
- python313Packages.python-socketio
- python313Packages.flask-socketio
- python313Packages.locust-cloud
- python313Packages.tagoio-sdk
- python313Packages.uptime-kuma-api
- python313Packages.pyaxencoapi
- python313Packages.xhtml2pdf
- python313Packages.yalexs
- onionshare-gui
- python314Packages.aioaudiobookshelf
- python314Packages.flask-socketio
- changedetection-io
- python314Packages.locust-cloud
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.pyaxencoapi
- python314Packages.python-engineio
- python314Packages.python-socketio
- python314Packages.locust
- python313Packages.nicegui
- python314Packages.tagoio-sdk
- python314Packages.uptime-kuma-api
- python313Packages.nicegui-highcharts
- python314Packages.yalexs
- python314Packages.xhtml2pdf
- python314Packages.aioambient
- python313Packages.aioambient
- romm
- shelfmark
- python314Packages.bumps
- ttnn-visualizer
- python314Packages.reflex
- python313Packages.reflex
- python313Packages.sasmodels
- tests.home-assistant-components.ambient_station
- python313Packages.bumps
- tests.home-assistant-components.ambient_network
- music-assistant
- python314Packages.sasmodels
- sasview
- tests.home-assistant-components.myneomitis
- open-webui
- tests.home-assistant-components.august
- tests.home-assistant-components.yale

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
waiting for server to shut down....2026-11-11 15:39:21.168 UTC [11840] LOG:  received fast shutdown request
2026-11-11 15:39:21.174 UTC [11840] LOG:  aborting any active transactions
2026-11-11 15:39:21.175 UTC [11840] LOG:  background worker &quot;logical replication launcher&quot; (PID 11849) exited with exit code 1
2026-11-11 15:39:21.176 UTC [11844] LOG:  shutting down
2026-11-11 15:39:21.181 UTC [11844] LOG:  checkpoint starting: shutdown immediate
2026-11-11 15:39:21.236 UTC [11844] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.022 s, sync=0.007 s, total=0.061 s; sync files=2, longest=0.006 s, average=0.004 s; distance=6 kB, estimate=6067 kB; lsn=0/A996DA0, redo lsn=0/A996DA0
2026-11-11 15:39:21.266 UTC [11840] LOG:  database system is shut down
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
waiting for server to shut down....2026-11-11 15:39:20.990 UTC [11749] LOG:  received fast shutdown request
2026-11-11 15:39:20.998 UTC [11749] LOG:  aborting any active transactions
2026-11-11 15:39:20.999 UTC [11749] LOG:  background worker &quot;logical replication launcher&quot; (PID 11758) exited with exit code 1
2026-11-11 15:39:20.999 UTC [11753] LOG:  shutting down
2026-11-11 15:39:21.004 UTC [11753] LOG:  checkpoint starting: shutdown immediate
2026-11-11 15:39:21.033 UTC [11753] LOG:  checkpoint complete: wrote 1 buffers (0.0%), wrote 1 SLRU buffers; 0 WAL file(s) added, 0 removed, 0 recycled; write=0.007 s, sync=0.007 s, total=0.034 s; sync files=2, longest=0.005 s, average=0.004 s; distance=6 kB, estimate=6064 kB; lsn=0/A98B810, redo lsn=0/A98B810
2026-11-11 15:39:21.059 UTC [11749] LOG:  database system is shut down
 done
server stopped</pre>
