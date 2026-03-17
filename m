From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.23.0 -> 2.26.0
Date: Tue, 17 Mar 2026 16:50:06 +0000
Message-ID: <473614.c4076441944@nixpkgs.nixlore.dev>
In-Reply-To: <473614@nixpkgs.nixlore.dev>
References: <473614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473614#issuecomment-4076441944
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473614`
Commit: `db4ff925a313c03c8d914de3172e6a41b2dc7cf3`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- lasuite-docs
- lasuite-docs.dist

  :white_check_mark: 66 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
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
- python314Packages.firebase-admin
- python314Packages.firebase-admin.dist
- python314Packages.google-cloud-firestore
- python314Packages.google-cloud-firestore.dist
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
  File &quot;/nix/store/csvgwaxnw0xysl412nx6m8vqc6f1p05f-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/b/10fvblwjvjfib39bwjz3fn7saw/source/src/backend/impress/settings.py&quot;, line 1042, in &lt;module&gt;
    class Production(Base):
    ...&lt;95 lines&gt;...
        }
  File &quot;/nix/var/nix/b/10fvblwjvjfib39bwjz3fn7saw/source/src/backend/impress/settings.py&quot;, line 1057, in Production
    gethostbyname(gethostname() + &#x27;.local&#x27;),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>
