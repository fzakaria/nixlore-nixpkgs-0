From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyzstd:_0.17.0_=E2=86=92_0.18.0?=
Date: Tue, 07 Oct 2025 23:22:53 +0000
Message-ID: <449557.c3379018206@nixpkgs.nixlore.dev>
In-Reply-To: <449557@nixpkgs.nixlore.dev>
References: <449557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449557#issuecomment-3379018206
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449557`
Commit: [`60a5dfd9529b764daec4769757ef9b11c1616aa7`](https://github.com/NixOS/nixpkgs/commit/60a5dfd9529b764daec4769757ef9b11c1616aa7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60a5dfd9529b764daec4769757ef9b11c1616aa7..pull/449557/head))
Merge: [`31c8657dc7e973c9d08e2f81b0ad38c2931198e4`](https://github.com/NixOS/nixpkgs/commit/31c8657dc7e973c9d08e2f81b0ad38c2931198e4)

Logs: https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/18328421239

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 8 packages failed to build:

- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist

  :white_check_mark: 88 packages built:

- authentik
- calibre-web
- calibre-web.dist
- game-rs
- glitchtip
- heroic
- heroic-unwrapped
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- nero-umu
- netbox (netbox_4_3)
- pretix
- pretix.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python312Packages.pyzstd
- python312Packages.pyzstd.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.pyzstd
- python313Packages.pyzstd.dist
- umu-launcher
- umu-launcher-unwrapped
- unblob
- unblob.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python312Packages.django-q2
<pre>  /nix/store/ajp13yv4cj0995nlpmms5c3aq069n2hf-python3.12-django-4.2.24/lib/python3.12/site-packages/django/db/models/fields/__init__.py:1595: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/ajp13yv4cj0995nlpmms5c3aq069n2hf-python3.12-django-4.2.24/lib/python3.12/site-packages/django/test/utils.py:458: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_scheduler.py::test_scheduler - assert datetime.date(2025, 12, 8) == datetime.date(2025, 12, 7)
 +  where datetime.date(2025, 12, 8) = &lt;built-in method date of datetime.datetime object at 0x7ffff4645f20&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0x7ffff4645f20&gt; = datetime.datetime(2025, 12, 8, 0, 9, 27, 881634, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 8, 0, 9, 27, 881634, tzinfo=datetime.timezone.utc) = &lt;Schedule: django_q.tests.tasks.word_multiply&gt;.next_run
 +  and   datetime.date(2025, 12, 7) = &lt;built-in method date of datetime.datetime object at 0x7ffff4330a80&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0x7ffff4330a80&gt; = datetime.datetime(2025, 12, 7, 23, 9, 27, 885380, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 7, 23, 9, 27, 885380, tzinfo=datetime.timezone.utc) = add_months(datetime.datetime(2025, 10, 7, 23, 9, 27, 885380, tzinfo=datetime.timezone.utc), 2)
 +        where datetime.datetime(2025, 10, 7, 23, 9, 27, 885380, tzinfo=datetime.timezone.utc) = &lt;function now at 0x7ffff55d9760&gt;()
 +          where &lt;function now at 0x7ffff55d9760&gt; = timezone.now
= 1 failed, 46 passed, 2 skipped, 1 deselected, 62 warnings in 68.50s (0:01:08) =</pre>

python313Packages.django-q2
<pre>  /nix/store/pryac1nshpg45cy6whj8bb8d8yadd40b-python3.13-django-4.2.24/lib/python3.13/site-packages/django/db/models/fields/__init__.py:1595: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/pryac1nshpg45cy6whj8bb8d8yadd40b-python3.13-django-4.2.24/lib/python3.13/site-packages/django/test/utils.py:458: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_scheduler.py::test_scheduler - assert datetime.date(2025, 12, 8) == datetime.date(2025, 12, 7)
 +  where datetime.date(2025, 12, 8) = &lt;built-in method date of datetime.datetime object at 0x7ffff4233e70&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0x7ffff4233e70&gt; = datetime.datetime(2025, 12, 8, 0, 10, 43, 818230, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 8, 0, 10, 43, 818230, tzinfo=datetime.timezone.utc) = &lt;Schedule: django_q.tests.tasks.word_multiply&gt;.next_run
 +  and   datetime.date(2025, 12, 7) = &lt;built-in method date of datetime.datetime object at 0x7ffff41430f0&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0x7ffff41430f0&gt; = datetime.datetime(2025, 12, 7, 23, 10, 43, 823391, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 7, 23, 10, 43, 823391, tzinfo=datetime.timezone.utc) = add_months(datetime.datetime(2025, 10, 7, 23, 10, 43, 823391, tzinfo=datetime.timezone.utc), 2)
 +        where datetime.datetime(2025, 10, 7, 23, 10, 43, 823391, tzinfo=datetime.timezone.utc) = &lt;function now at 0x7ffff57e0220&gt;()
 +          where &lt;function now at 0x7ffff57e0220&gt; = timezone.now
= 1 failed, 46 passed, 2 skipped, 1 deselected, 62 warnings in 68.83s (0:01:08) =</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- netbox_4_1
- netbox_4_2

  :x: 9 packages failed to build:

- authentik
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- python312Packages.django-q2
- python312Packages.django-q2.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist

  :white_check_mark: 82 packages built:

- calibre-web
- calibre-web.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- netbox (netbox_4_3)
- pretix
- pretix.dist
- py7zr (python313Packages.py7zr)
- py7zr.dist (python313Packages.py7zr.dist)
- python312Packages.comicapi
- python312Packages.comicapi.dist
- python312Packages.django-ratelimit
- python312Packages.django-ratelimit.dist
- python312Packages.django-redis
- python312Packages.django-redis.dist
- python312Packages.dockerflow
- python312Packages.dockerflow.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.py7zr
- python312Packages.py7zr.dist
- python312Packages.python-redis-lock
- python312Packages.python-redis-lock.dist
- python312Packages.pyzstd
- python312Packages.pyzstd.dist
- python313Packages.comicapi
- python313Packages.comicapi.dist
- python313Packages.django-ratelimit
- python313Packages.django-ratelimit.dist
- python313Packages.django-redis
- python313Packages.django-redis.dist
- python313Packages.dockerflow
- python313Packages.dockerflow.dist
- python313Packages.netbox-attachments
- python313Packages.netbox-attachments.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-contract
- python313Packages.netbox-contract.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-floorplan-plugin
- python313Packages.netbox-floorplan-plugin.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-napalm-plugin
- python313Packages.netbox-napalm-plugin.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.netbox-topology-views
- python313Packages.netbox-topology-views.dist
- python313Packages.python-redis-lock
- python313Packages.python-redis-lock.dist
- python313Packages.pyzstd
- python313Packages.pyzstd.dist
- umu-launcher-unwrapped
- unblob
- unblob.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `aarch64-linux`

python312Packages.django-q2
<pre>  /nix/store/hq50vl1jjvg9nhsfh25qms8x1dgfs1db-python3.12-django-4.2.24/lib/python3.12/site-packages/django/db/models/fields/__init__.py:1595: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/hq50vl1jjvg9nhsfh25qms8x1dgfs1db-python3.12-django-4.2.24/lib/python3.12/site-packages/django/test/utils.py:458: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_scheduler.py::test_scheduler - assert datetime.date(2025, 12, 8) == datetime.date(2025, 12, 7)
 +  where datetime.date(2025, 12, 8) = &lt;built-in method date of datetime.datetime object at 0xfffff3f1c3c0&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0xfffff3f1c3c0&gt; = datetime.datetime(2025, 12, 8, 0, 9, 48, 354037, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 8, 0, 9, 48, 354037, tzinfo=datetime.timezone.utc) = &lt;Schedule: django_q.tests.tasks.word_multiply&gt;.next_run
 +  and   datetime.date(2025, 12, 7) = &lt;built-in method date of datetime.datetime object at 0xfffff3c0a790&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0xfffff3c0a790&gt; = datetime.datetime(2025, 12, 7, 23, 9, 48, 356186, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 7, 23, 9, 48, 356186, tzinfo=datetime.timezone.utc) = add_months(datetime.datetime(2025, 10, 7, 23, 9, 48, 356186, tzinfo=datetime.timezone.utc), 2)
 +        where datetime.datetime(2025, 10, 7, 23, 9, 48, 356186, tzinfo=datetime.timezone.utc) = &lt;function now at 0xfffff52e98a0&gt;()
 +          where &lt;function now at 0xfffff52e98a0&gt; = timezone.now
= 1 failed, 46 passed, 2 skipped, 1 deselected, 62 warnings in 68.97s (0:01:08) =</pre>

python313Packages.django-q2
<pre>  /nix/store/rfp3bh9dqkgjsqx29hddr1bbkf31xy9n-python3.13-django-4.2.24/lib/python3.13/site-packages/django/db/models/fields/__init__.py:1595: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/rfp3bh9dqkgjsqx29hddr1bbkf31xy9n-python3.13-django-4.2.24/lib/python3.13/site-packages/django/test/utils.py:458: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_scheduler.py::test_scheduler - assert datetime.date(2025, 12, 8) == datetime.date(2025, 12, 7)
 +  where datetime.date(2025, 12, 8) = &lt;built-in method date of datetime.datetime object at 0xfffff3ba3570&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0xfffff3ba3570&gt; = datetime.datetime(2025, 12, 8, 0, 13, 26, 833513, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 8, 0, 13, 26, 833513, tzinfo=datetime.timezone.utc) = &lt;Schedule: django_q.tests.tasks.word_multiply&gt;.next_run
 +  and   datetime.date(2025, 12, 7) = &lt;built-in method date of datetime.datetime object at 0xfffff3aaa370&gt;()
 +    where &lt;built-in method date of datetime.datetime object at 0xfffff3aaa370&gt; = datetime.datetime(2025, 12, 7, 23, 13, 26, 835781, tzinfo=datetime.timezone.utc).date
 +      where datetime.datetime(2025, 12, 7, 23, 13, 26, 835781, tzinfo=datetime.timezone.utc) = add_months(datetime.datetime(2025, 10, 7, 23, 13, 26, 835781, tzinfo=datetime.timezone.utc), 2)
 +        where datetime.datetime(2025, 10, 7, 23, 13, 26, 835781, tzinfo=datetime.timezone.utc) = &lt;function now at 0xfffff526c220&gt;()
 +          where &lt;function now at 0xfffff526c220&gt; = timezone.now
= 1 failed, 46 passed, 2 skipped, 1 deselected, 62 warnings in 69.34s (0:01:09) =</pre>
