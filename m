From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.hiredis: 3.3.1 -> 3.4.0, adopt
Date: Wed, 03 Jun 2026 19:26:18 +0000
Message-ID: <527620.c4615985523@nixpkgs.nixlore.dev>
In-Reply-To: <527620@nixpkgs.nixlore.dev>
References: <527620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527620#issuecomment-4615985523
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 3 packages failed to build:

- inventree
- python314Packages.django-q2
- weblate

  :white_check_mark: 68 packages built:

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
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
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

---

Error logs: `x86_64-linux`

inventree
<pre>  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1285, in assertLessEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 13.816241264343262 not less than or equal to 12.0

----------------------------------------------------------------------
Ran 1083 tests in 522.778s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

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
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff35abf20&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 81.61s (0:01:21) =</pre>

weblate
<pre>File “/build/source/weblate/locale/eu/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/sc/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/sc/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

423 static files copied to &#x27;/nix/store/z56962kycgkldsrizkdfqkaq1aibz1rg-weblate-5.17-static&#x27;.
Compressing... done
Compressed 15 block(s) from 828 template(s) for 6 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.17...OK
Repacking wheel as ./weblate-5.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 57 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.17-py3-none-any.whl
  - hiredis&lt;3.4,&gt;=3.1.0 not satisfied by version 3.4.0</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 2 packages failed to build:

- python314Packages.django-q2
- weblate

  :white_check_mark: 69 packages built:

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
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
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
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff2f1b250&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff2d6fc50&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 82.03s (0:01:22) =</pre>

weblate
<pre>File “/build/source/weblate/locale/eu/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/sc/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/sc/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

423 static files copied to &#x27;/nix/store/72vgj734f8bnaykcaq50a158m4llzvzc-weblate-5.17-static&#x27;.
Compressing... done
Compressed 15 block(s) from 828 template(s) for 6 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.17...OK
Repacking wheel as ./weblate-5.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 11 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.17-py3-none-any.whl
  - hiredis&lt;3.4,&gt;=3.1.0 not satisfied by version 3.4.0</pre>
