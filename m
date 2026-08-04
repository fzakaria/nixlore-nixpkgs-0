From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Tue, 04 Aug 2026 21:56:58 +0000
Message-ID: <545857.c5185075963@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#issuecomment-5185075963
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545857`
Commit: `132cbc96bed49ab88e07cdd1d4cd34e0c1ae8339`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.celery-redbeat
- python314Packages.celery-redbeat

  :white_check_mark: 71 packages built:

- dvc
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- paperless-ngx
- pretalx
- pretix
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.confluent-kafka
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
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-export
- python313Packages.swh-journal
- python313Packages.swh-scheduler
- python313Packages.swh-storage
- python313Packages.tenant-schemas-celery
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-singleton
- python314Packages.confluent-kafka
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
- python314Packages.kombu
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-export
- python314Packages.swh-journal
- python314Packages.swh-scheduler
- python314Packages.swh-storage
- python314Packages.tenant-schemas-celery
- swh
- weblate

---

python313Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/miscphl6g76fp89z2drc18dckh2cx9ky-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for celery-redbeat</pre>

python314Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for celery-redbeat</pre>
