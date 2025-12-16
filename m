From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cron-descriptor: 1.4.5 -> 2.0.6
Date: Tue, 16 Dec 2025 15:47:54 +0000
Message-ID: <471385.c3661215676@nixpkgs.nixlore.dev>
In-Reply-To: <471385@nixpkgs.nixlore.dev>
References: <471385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471385#issuecomment-3661215676
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471385`
Commit: [`5c048a7598bb1d27349789c29a93b1fd57415360`](https://github.com/NixOS/nixpkgs/commit/5c048a7598bb1d27349789c29a93b1fd57415360) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c048a7598bb1d27349789c29a93b1fd57415360..pull/471385/head))
Merge: [`c71bb1ea33850267904f92f6ff3aebed9196bafe`](https://github.com/NixOS/nixpkgs/commit/c71bb1ea33850267904f92f6ff3aebed9196bafe)

Logs: https://github.com/puiyq/nixpkgs-review-gha/actions/runs/20273338717

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 11 packages failed to build:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 8 packages built:

- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.cron-descriptor
- python312Packages.cron-descriptor.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.cron-descriptor
- python313Packages.cron-descriptor.dist

---

Error logs: `x86_64-linux`

python312Packages.django-celery-beat
<pre>                cron.human_readable,
                f&quot;At 02:00 AM{expected} UTC&quot;,
                day_day_of_week,
            )
E           AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Monday UTC&#x27;
E           - At 02:00, only on Monday UTC
E           + At 02:00 AM, only on Monday UTC
E           ?         +++
E            : 1

t/unit/test_models.py:254: AssertionError
=============================== warnings summary ===============================
../../nix/store/xzz7abyryv0g6za4y3s0wrl81dyqvr8z-python3.12-django-4.2.26/lib/python3.12/site-packages/django/conf/__init__.py:267
  /nix/store/xzz7abyryv0g6za4y3s0wrl81dyqvr8z-python3.12-django-4.2.26/lib/python3.12/site-packages/django/conf/__init__.py:267: RemovedInDjango50Warning: The USE_L10N setting is deprecated. Starting with Django 5.0, localized formatting of data will always be enabled. For example Django will display numbers and dates using the format of the current locale.
    warnings.warn(USE_L10N_DEPRECATED_MSG, RemovedInDjango50Warning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/test_models.py::HumanReadableTestCase::test_long_name - AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Mon...
=================== 1 failed, 65 passed, 1 warning in 2.53s ====================</pre>

python313Packages.django-celery-beat
<pre>                cron.human_readable,
                f&quot;At 02:00 AM{expected} UTC&quot;,
                day_day_of_week,
            )
E           AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Monday UTC&#x27;
E           - At 02:00, only on Monday UTC
E           + At 02:00 AM, only on Monday UTC
E           ?         +++
E            : 1

t/unit/test_models.py:254: AssertionError
=============================== warnings summary ===============================
../../nix/store/srkca4x6zfdw1dgl3h21i2lrcs4isl3w-python3.13-django-4.2.26/lib/python3.13/site-packages/django/conf/__init__.py:267
  /nix/store/srkca4x6zfdw1dgl3h21i2lrcs4isl3w-python3.13-django-4.2.26/lib/python3.13/site-packages/django/conf/__init__.py:267: RemovedInDjango50Warning: The USE_L10N setting is deprecated. Starting with Django 5.0, localized formatting of data will always be enabled. For example Django will display numbers and dates using the format of the current locale.
    warnings.warn(USE_L10N_DEPRECATED_MSG, RemovedInDjango50Warning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/test_models.py::HumanReadableTestCase::test_long_name - AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Mon...
=================== 1 failed, 65 passed, 1 warning in 1.73s ====================</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 11 packages failed to build:

- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 8 packages built:

- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.cron-descriptor
- python312Packages.cron-descriptor.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.cron-descriptor
- python313Packages.cron-descriptor.dist

---

Error logs: `aarch64-linux`

python312Packages.django-celery-beat
<pre>                cron.human_readable,
                f&quot;At 02:00 AM{expected} UTC&quot;,
                day_day_of_week,
            )
E           AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Monday UTC&#x27;
E           - At 02:00, only on Monday UTC
E           + At 02:00 AM, only on Monday UTC
E           ?         +++
E            : 1

t/unit/test_models.py:254: AssertionError
=============================== warnings summary ===============================
../../nix/store/4pd2yr8xmpxx68sgwi705g3x5c3mbr83-python3.12-django-4.2.26/lib/python3.12/site-packages/django/conf/__init__.py:267
  /nix/store/4pd2yr8xmpxx68sgwi705g3x5c3mbr83-python3.12-django-4.2.26/lib/python3.12/site-packages/django/conf/__init__.py:267: RemovedInDjango50Warning: The USE_L10N setting is deprecated. Starting with Django 5.0, localized formatting of data will always be enabled. For example Django will display numbers and dates using the format of the current locale.
    warnings.warn(USE_L10N_DEPRECATED_MSG, RemovedInDjango50Warning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/test_models.py::HumanReadableTestCase::test_long_name - AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Mon...
=================== 1 failed, 65 passed, 1 warning in 1.71s ====================</pre>

python313Packages.django-celery-beat
<pre>                cron.human_readable,
                f&quot;At 02:00 AM{expected} UTC&quot;,
                day_day_of_week,
            )
E           AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Monday UTC&#x27;
E           - At 02:00, only on Monday UTC
E           + At 02:00 AM, only on Monday UTC
E           ?         +++
E            : 1

t/unit/test_models.py:254: AssertionError
=============================== warnings summary ===============================
../../nix/store/qdrf3am3blz5z6yp7ps19d0ir0xp2zkm-python3.13-django-4.2.26/lib/python3.13/site-packages/django/conf/__init__.py:267
  /nix/store/qdrf3am3blz5z6yp7ps19d0ir0xp2zkm-python3.13-django-4.2.26/lib/python3.13/site-packages/django/conf/__init__.py:267: RemovedInDjango50Warning: The USE_L10N setting is deprecated. Starting with Django 5.0, localized formatting of data will always be enabled. For example Django will display numbers and dates using the format of the current locale.
    warnings.warn(USE_L10N_DEPRECATED_MSG, RemovedInDjango50Warning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED t/unit/test_models.py::HumanReadableTestCase::test_long_name - AssertionError: &#x27;At 02:00, only on Monday UTC&#x27; != &#x27;At 02:00 AM, only on Mon...
=================== 1 failed, 65 passed, 1 warning in 1.06s ====================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :white_check_mark: 14 packages built:

- froide-govplan
- froide-govplan.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.cron-descriptor
- python312Packages.cron-descriptor.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.cron-descriptor
- python313Packages.cron-descriptor.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- apache-airflow
- apache-airflow.dist

  :x: 2 packages failed to build:

- froide-govplan
- froide-govplan.dist

  :white_check_mark: 12 packages built:

- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.cron-descriptor
- python312Packages.cron-descriptor.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.cron-descriptor
- python313Packages.cron-descriptor.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
