From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.hiredis: 3.4.0 -> 3.4.1
Date: Sun, 06 Sep 2026 17:53:40 +0000
Message-ID: <553647.r5126132958@nixpkgs.nixlore.dev>
In-Reply-To: <553647@nixpkgs.nixlore.dev>
References: <553647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553647#pullrequestreview-5126132958
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553647`
Commit: `dddac856846eba7ac4cbb6ae55f3e7baeced1dd9`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 1 package failed to build:

- python314Packages.django-q2

  :white_check_mark: 63 packages built:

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
- open-webui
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
  /nix/store/148smcwma2d766fy0vm2sk7ql3lbir32-python3.14-django-5.2.17/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/148smcwma2d766fy0vm2sk7ql3lbir32-python3.14-django-5.2.17/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/148smcwma2d766fy0vm2sk7ql3lbir32-python3.14-django-5.2.17/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff3cf2650&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff3b209b0&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 76.43s (0:01:16) =</pre>

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
