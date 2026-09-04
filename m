From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-pubsub: 2.39.1 -> 2.39.2
Date: Fri, 04 Sep 2026 23:11:12 +0000
Message-ID: <557392.c5547500238@nixpkgs.nixlore.dev>
In-Reply-To: <557392@nixpkgs.nixlore.dev>
References: <557392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557392#issuecomment-5547500238
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557392`
Commit: `39ddbbd8ac069b1fb1642c561b845efff57b5000`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.opentelemetry-instrumentation-celery

  :white_check_mark: 71 packages built:

- dvc
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mediagoblin
- paperless-ngx
- pretalx
- pretix
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.google-cloud-pubsub
- python313Packages.google-nest-sdm
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flower
- python314Packages.google-cloud-pubsub
- python314Packages.google-nest-sdm
- python314Packages.kombu
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- tests.home-assistant-components.google_pubsub
- tests.home-assistant-components.nest
- weblate

---

python313Packages.opentelemetry-instrumentation-celery
<pre>    R = retval = fun(*args, **kwargs)
                 ~~~^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/d66pr4a3wscgpr96xg6dz9nlkb8v5kiw-python3.13-celery-5.6.3/lib/python3.13/site-packages/celery/app/trace.py&quot;, line 858, in __protected_call__
    return self.run(*args, **kwargs)
           ~~~~~~~~^^^^^^^^^^^^^^^^^
  File &quot;/build/source/instrumentation/opentelemetry-instrumentation-celery/tests/celery_test_tasks.py&quot;, line 29, in task_raises
    raise CustomError(&quot;The task failed!&quot;)
tests.celery_test_tasks.CustomError: The task failed!
WARNING  opentelemetry.instrumentation.instrumentor:instrumentor.py:132 Attempting to uninstrument while already uninstrumented
=============================== warnings summary ===============================
../../../../nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469
  /nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:469: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-lg3bfsy1&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423
  /nix/store/rlf4zjx3rfa5ychms8f1sl2b11cdvkqi-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:423: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: &#x27;/build/source/pytest-cache-files-xm5xrgi2&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================== 1 failed, 28 passed, 2 warnings in 20.94s ===================</pre>
