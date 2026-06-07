From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] python3Packages.hiredis: 3.3.1 -> 3.4.0, adopt
Date: Sun, 07 Jun 2026 18:28:34 +0000
Message-ID: <529164.c4643626782@nixpkgs.nixlore.dev>
In-Reply-To: <529164@nixpkgs.nixlore.dev>
References: <529164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529164#issuecomment-4643626782
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529164`
Commit: [`e630647319b86cafb364388e970badd7f6f1f00d`](https://github.com/NixOS/nixpkgs/commit/e630647319b86cafb364388e970badd7f6f1f00d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e630647319b86cafb364388e970badd7f6f1f00d..pull/529164/head))
Merge: [`401fcd77267f166e8a68e0aa8153115e9b92baeb`](https://github.com/NixOS/nixpkgs/commit/401fcd77267f166e8a68e0aa8153115e9b92baeb)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/27099006832

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- irrd
- python314Packages.django-q2

  :white_check_mark: 61 packages built:

- inventree
- lacus
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- paperless-ngx
- peering-manager
- pretix
- python313Packages.aioredis
- python313Packages.django-q2
- python313Packages.django-ratelimit
- python313Packages.django-redis
- python313Packages.django-structlog
- python313Packages.dockerflow
- python313Packages.gptcache
- python313Packages.hiredis
- python313Packages.lacuscore
- python313Packages.pytelegrambotapi
- python313Packages.python-redis-lock
- python313Packages.redis-om
- python314Packages.aioredis
- python314Packages.django-ratelimit
- python314Packages.django-redis
- python314Packages.django-structlog
- python314Packages.dockerflow
- python314Packages.gptcache
- python314Packages.hiredis
- python314Packages.lacuscore
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pytelegrambotapi
- python314Packages.python-redis-lock
- python314Packages.redis-om
- weblate

---

irrd
<pre>    warnings.warn(&quot;Support for RESP2 will be removed in version 6.x&quot;, DeprecationWarning)

irrd/storage/tests/test_database.py::TestDatabaseHandlerLive::test_rpki_status_storage
  /build/source/irrd/storage/tests/test_database.py:841: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    dh.delete_journal_entries_before_date(datetime.utcnow(), &quot;TEST&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED irrd/mirroring/tests/test_scheduler.py::TestMirrorScheduler::test_scheduler_runs_rpsl_import - AssertionError: assert 1 == 0
=========== 1 failed, 775 passed, 213 warnings in 171.53s (0:02:51) ============
stopping postgresql
2026-06-07 17:12:29.691 UTC [1202] LOG:  received fast shutdown request
2026-06-07 17:12:29.691 UTC [1202] LOG:  aborting any active transactions
waiting for server to shut down....2026-06-07 17:12:29.696 UTC [1202] LOG:  background worker &quot;logical replication launcher&quot; (PID 1208) exited with exit code 1
2026-06-07 17:12:29.700 UTC [1203] LOG:  shutting down
2026-06-07 17:12:29.703 UTC [1203] LOG:  checkpoint starting: shutdown immediate
.........2026-06-07 17:12:39.696 UTC [1203] LOG:  checkpoint complete: wrote 337 buffers (2.1%); 0 WAL file(s) added, 0 removed, 1 recycled; write=0.034 s, sync=8.146 s, total=9.994 s; sync files=22571, longest=0.010 s, average=0.001 s; distance=21751 kB, estimate=21751 kB; lsn=0/2E534B8, redo lsn=0/2E534B8
2026-06-07 17:12:39.710 UTC [1202] LOG:  database system is shut down
 done
server stopped</pre>

python314Packages.django-q2
<pre>django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/i5i1hf2ls1hc3krk2cd11dmzb3gmy5sq-python3.14-django-5.2.14/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/i5i1hf2ls1hc3krk2cd11dmzb3gmy5sq-python3.14-django-5.2.14/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/i5i1hf2ls1hc3krk2cd11dmzb3gmy5sq-python3.14-django-5.2.14/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff3553750&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff35a7b60&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 85.64s (0:01:25) =</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- python314Packages.django-q2

  :white_check_mark: 62 packages built:

- inventree
- irrd
- lacus
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-unwrapped
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- paperless-ngx
- peering-manager
- pretix
- python313Packages.aioredis
- python313Packages.django-q2
- python313Packages.django-ratelimit
- python313Packages.django-redis
- python313Packages.django-structlog
- python313Packages.dockerflow
- python313Packages.gptcache
- python313Packages.hiredis
- python313Packages.lacuscore
- python313Packages.pytelegrambotapi
- python313Packages.python-redis-lock
- python313Packages.redis-om
- python314Packages.aioredis
- python314Packages.django-ratelimit
- python314Packages.django-redis
- python314Packages.django-structlog
- python314Packages.dockerflow
- python314Packages.gptcache
- python314Packages.hiredis
- python314Packages.lacuscore
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing
- python314Packages.pytelegrambotapi
- python314Packages.python-redis-lock
- python314Packages.redis-om
- weblate

---

python314Packages.django-q2
<pre>django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/lsx9hddzlmb0aiqvgpqsl1p5g2fk0sgl-python3.14-django-5.2.14/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/lsx9hddzlmb0aiqvgpqsl1p5g2fk0sgl-python3.14-django-5.2.14/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/lsx9hddzlmb0aiqvgpqsl1p5g2fk0sgl-python3.14-django-5.2.14/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff2f1fe50&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff2d73f20&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 85.18s (0:01:25) =</pre>
