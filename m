From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.bson: 0.5.10 -> 0.5.10-unstable-2025-11-27, fix build
Date: Sat, 03 Jan 2026 10:25:42 +0000
Message-ID: <476538.c3706957205@nixpkgs.nixlore.dev>
In-Reply-To: <476538@nixpkgs.nixlore.dev>
References: <476538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476538#issuecomment-3706957205
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476538`
Commit: [`66cdfb20d9a66372c991c1eb78a470d585f86cb5`](https://github.com/NixOS/nixpkgs/commit/66cdfb20d9a66372c991c1eb78a470d585f86cb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66cdfb20d9a66372c991c1eb78a470d585f86cb5..pull/476538/head))
Merge: [`237e39d2f12c0db0c8d620d66a9460c59dcf38a9`](https://github.com/NixOS/nixpkgs/commit/237e39d2f12c0db0c8d620d66a9460c59dcf38a9)

Logs: https://github.com/StarryReverie/nixpkgs-review-gha/actions/runs/20675935879

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.django-q2
- python314Packages.django-q2.dist

  :white_check_mark: 16 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- python313Packages.bson
- python313Packages.bson.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.pymarshal
- python313Packages.pymarshal.dist
- python314Packages.bson
- python314Packages.bson.dist
- python314Packages.pymarshal
- python314Packages.pymarshal.dist

---

Error logs: `x86_64-linux`

python314Packages.django-q2
<pre>django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/z3i2r010mhzfvvk8yqrzql2jh4igkph9-python3.14-django-5.2.9/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/z3i2r010mhzfvvk8yqrzql2jh4igkph9-python3.14-django-5.2.9/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/z3i2r010mhzfvvk8yqrzql2jh4igkph9-python3.14-django-5.2.9/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff378fe50&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0x7ffff074c500&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 74.88s (0:01:14) =</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.django-q2
- python314Packages.django-q2.dist

  :white_check_mark: 16 packages built:

- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- mailman-web (mailmanPackages.web)
- mailman-web.dist (mailmanPackages.web.dist)
- mailmanPackages.hyperkitty
- mailmanPackages.hyperkitty.dist
- python313Packages.bson
- python313Packages.bson.dist
- python313Packages.django-q2
- python313Packages.django-q2.dist
- python313Packages.pymarshal
- python313Packages.pymarshal.dist
- python314Packages.bson
- python314Packages.bson.dist
- python314Packages.pymarshal
- python314Packages.pymarshal.dist

---

Error logs: `aarch64-linux`

python314Packages.django-q2
<pre>django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/km5z00rr5zf5v4nm7pa1ywr91p388fpq-python3.14-django-5.2.9/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-03-27 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_daylight_saving_time_daily
  /nix/store/km5z00rr5zf5v4nm7pa1ywr91p388fpq-python3.14-django-5.2.9/lib/python3.14/site-packages/django/db/models/fields/__init__.py:1671: RuntimeWarning: DateTimeField Schedule.next_run received a naive datetime (2021-10-29 01:00:00) while time zone support is active.
    warnings.warn(

django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_write_db
django_q/tests/test_scheduler.py::test_scheduler_atomic_must_specify_the_database_based_on_router_redirection
  /nix/store/km5z00rr5zf5v4nm7pa1ywr91p388fpq-python3.14-django-5.2.9/lib/python3.14/site-packages/django/test/utils.py:453: UserWarning: Overriding setting DATABASES can lead to unexpected behavior.
    with self as context:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED django_q/tests/test_cluster.py::test_recycle - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff3157b50&gt;.reincarnations
FAILED django_q/tests/test_cluster.py::test_max_rss - assert 0 == 1
 +  where 0 = &lt;django_q.cluster.Sentinel object at 0xfffff3084500&gt;.reincarnations
= 2 failed, 45 passed, 2 skipped, 1 deselected, 5 warnings in 68.92s (0:01:08) =</pre>
