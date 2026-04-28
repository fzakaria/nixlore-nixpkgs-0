From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: switch to github
Date: Tue, 28 Apr 2026 21:32:52 +0000
Message-ID: <514551.c4339238134@nixpkgs.nixlore.dev>
In-Reply-To: <514551@nixpkgs.nixlore.dev>
References: <514551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514551#issuecomment-4339238134
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514551`
Commit: `5d5a1d8ff2b6394e8865f3e86aab96c0a9dd2854`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- froide-govplan
- froide-govplan.dist
- lasuite-docs
- lasuite-docs.dist
- paperless-ngx
- paperless-ngx.dist

  :white_check_mark: 111 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.firebase-admin
- python313Packages.firebase-admin.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.google-cloud-firestore
- python313Packages.google-cloud-firestore.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-batches.dist
- python314Packages.celery-redbeat
- python314Packages.celery-redbeat.dist
- python314Packages.celery-singleton
- python314Packages.celery-singleton.dist
- python314Packages.celery.dist
- python314Packages.django-celery-beat
- python314Packages.django-celery-beat.dist
- python314Packages.django-celery-email
- python314Packages.django-celery-email.dist
- python314Packages.django-celery-results
- python314Packages.django-celery-results.dist
- python314Packages.django-filingcabinet
- python314Packages.django-filingcabinet.dist
- python314Packages.django-google-analytics-app
- python314Packages.django-google-analytics-app.dist
- python314Packages.django-health-check
- python314Packages.django-health-check.dist
- python314Packages.django-lasuite
- python314Packages.django-lasuite.dist
- python314Packages.django-raster
- python314Packages.django-raster.dist
- python314Packages.django-structlog
- python314Packages.django-structlog.dist
- python314Packages.djmail
- python314Packages.djmail.dist
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-hdfs.dist
- python314Packages.dvc-task
- python314Packages.dvc-task.dist
- python314Packages.dvc.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.firebase-admin
- python314Packages.firebase-admin.dist
- python314Packages.flower
- python314Packages.flower.dist
- python314Packages.google-cloud-firestore
- python314Packages.google-cloud-firestore.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.opentelemetry-instrumentation-celery.dist
- python314Packages.swh-scheduler
- python314Packages.swh-scheduler.dist
- python314Packages.tenant-schemas-celery
- python314Packages.tenant-schemas-celery.dist
- swh

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/02ag0001sdy1wkxwn3kyw3kny6p6ai8a-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/b/28wrfdxlyyawapr5j7l41mxq2v/source/src/backend/impress/settings.py&quot;, line 1226, in &lt;module&gt;
    class Production(Base):
    ...&lt;95 lines&gt;...
        }
  File &quot;/nix/var/nix/b/28wrfdxlyyawapr5j7l41mxq2v/source/src/backend/impress/settings.py&quot;, line 1241, in Production
    gethostbyname(gethostname() + &#x27;.local&#x27;),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>
