From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.systemd-python: switch to systemdLibs
Date: Thu, 21 May 2026 03:37:56 +0000
Message-ID: <522372.c4504558757@nixpkgs.nixlore.dev>
In-Reply-To: <522372@nixpkgs.nixlore.dev>
References: <522372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522372#issuecomment-4504558757
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522372](https://github.com/NixOS/nixpkgs/pull/522372)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522372`
Commit: [`5f6876faa1b340550c753e750e7ef03b3cee4996`](https://github.com/NixOS/nixpkgs/commit/5f6876faa1b340550c753e750e7ef03b3cee4996) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f6876faa1b340550c753e750e7ef03b3cee4996..pull/522372/head))
Merge: [`0d2bbc240f2c26658ff94117b1cad23e03e69765`](https://github.com/NixOS/nixpkgs/commit/0d2bbc240f2c26658ff94117b1cad23e03e69765)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/26189365284

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- swh

  :white_check_mark: 87 packages built:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- fail2ban
- fail2ban.dist
- fail2ban.doc
- fail2ban.man
- journalwatch
- journalwatch.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- onboard
- onboard.dist
- openvpn3
- pa-dlna
- pa-dlna.dist
- pantheon.elementary-session-settings
- patroni
- patroni.dist
- pdudaemon
- pdudaemon.dist
- pykms
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.systemd-python
- python313Packages.systemd-python.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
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
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- python314Packages.systemd-python
- python314Packages.systemd-python.dist

---

Error logs: `x86_64-linux`

python313Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
====== 2 failed, 660 passed, 1 xfailed, 357 warnings in 165.28s (0:02:45) ======
stopping postgresql
2026-05-20 21:16:51.877 UTC [523] LOG:  received fast shutdown request
waiting for server to shut down....2026-05-20 21:16:51.884 UTC [523] LOG:  aborting any active transactions
2026-05-20 21:16:51.889 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-20 21:16:51.890 UTC [524] LOG:  shutting down
2026-05-20 21:16:51.891 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-20 21:16:52.601 UTC [524] LOG:  checkpoint complete: wrote 975 buffers (6.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.122 s, sync=0.577 s, total=0.712 s; sync files=317, longest=0.018 s, average=0.002 s; distance=4507 kB, estimate=4507 kB; lsn=0/19536C0, redo lsn=0/19536C0
2026-05-20 21:16:52.626 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
====== 2 failed, 660 passed, 1 xfailed, 359 warnings in 68.83s (0:01:08) =======
stopping postgresql
waiting for server to shut down....2026-05-20 21:21:18.872 UTC [523] LOG:  received fast shutdown request
2026-05-20 21:21:18.873 UTC [523] LOG:  aborting any active transactions
2026-05-20 21:21:18.875 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-20 21:21:18.875 UTC [524] LOG:  shutting down
2026-05-20 21:21:18.876 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-20 21:21:18.977 UTC [524] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.040 s, sync=0.061 s, total=0.102 s; sync files=308, longest=0.001 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915790, redo lsn=0/1915790
2026-05-20 21:21:18.985 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- swh

  :white_check_mark: 83 packages built:

- budgie-analogue-clock-applet
- budgie-control-center
- budgie-control-center.debug
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-desktop.dev
- budgie-desktop.man
- budgie-gsettings-overrides
- budgie-systemmonitor-applet
- budgie-user-indicator-redux
- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- fail2ban
- fail2ban.dist
- fail2ban.doc
- fail2ban.man
- journalwatch
- journalwatch.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- onboard
- onboard.dist
- openvpn3
- pa-dlna
- pa-dlna.dist
- pantheon.elementary-session-settings
- patroni
- patroni.dist
- pdudaemon
- pdudaemon.dist
- pykms
- python313Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.systemd-python
- python313Packages.systemd-python.dist
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-daemon.dist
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
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist
- python314Packages.systemd-python
- python314Packages.systemd-python.dist

---

Error logs: `aarch64-linux`

python313Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
====== 2 failed, 660 passed, 1 xfailed, 356 warnings in 87.83s (0:01:27) =======
stopping postgresql
2026-05-20 21:07:46.545 UTC [523] LOG:  received fast shutdown request
waiting for server to shut down....2026-05-20 21:07:46.550 UTC [523] LOG:  aborting any active transactions
2026-05-20 21:07:46.556 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-20 21:07:46.556 UTC [524] LOG:  shutting down
2026-05-20 21:07:46.558 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-20 21:07:46.806 UTC [524] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.060 s, sync=0.187 s, total=0.251 s; sync files=308, longest=0.009 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915780, redo lsn=0/1915780
2026-05-20 21:07:46.822 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>

python313Packages.swh-web-client
<pre>        )
        # Lets be wild and actually test we rate limited here.
        #
        # Request should have a 0.1 second delay in average, so it should have
        # taken 2 second to run these 20 requests. However the time frame is quite
        #
        # small, and various overhead means the rate limiter needs some time to
        # pick up the information and start limiting request, making the timing of
        # the rate limit a bit off.
        #
        # So we assert on a longer value to take this in account.
        end = time.time()
        duration = end - start
&gt;       assert duration &gt;= 1.5
E       assert 0.2650485038757324 &gt;= 1.5

swh/web/client/tests/test_web_api_client.py:241: AssertionError
=========================== short test summary info ============================
FAILED swh/web/client/tests/test_web_api_client.py::test_get_rate_out_or_order_information[web_api_client0] - assert 0.2650485038757324 &gt;= 1.5
======================== 1 failed, 94 passed in 10.61s =========================</pre>

python314Packages.swh-scheduler
<pre>  +     &#x27;kwargs&#x27;: &#x27;[Filtered]&#x27;,
  -     &#x27;args&#x27;: [
  -         &#x27;arg&#x27;,
  -     ],
  -     &#x27;kwargs&#x27;: {
  -         &#x27;kwarg&#x27;: &#x27;kwarg&#x27;,
  -     },
        &#x27;task_name&#x27;: &#x27;swh.scheduler.tests.tasks.error&#x27;,
    }
=========== 2 failed, 660 passed, 1 xfailed, 357 warnings in 47.56s ============
stopping postgresql
waiting for server to shut down....2026-05-20 21:10:27.450 UTC [523] LOG:  received fast shutdown request
2026-05-20 21:10:27.453 UTC [523] LOG:  aborting any active transactions
2026-05-20 21:10:27.455 UTC [523] LOG:  background worker &quot;logical replication launcher&quot; (PID 529) exited with exit code 1
2026-05-20 21:10:27.455 UTC [524] LOG:  shutting down
2026-05-20 21:10:27.455 UTC [524] LOG:  checkpoint starting: shutdown immediate
2026-05-20 21:10:27.529 UTC [524] LOG:  checkpoint complete: wrote 934 buffers (5.7%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.033 s, sync=0.041 s, total=0.075 s; sync files=308, longest=0.001 s, average=0.001 s; distance=4259 kB, estimate=4259 kB; lsn=0/1915780, redo lsn=0/1915780
2026-05-20 21:10:27.536 UTC [523] LOG:  database system is shut down
 done
server stopped</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
