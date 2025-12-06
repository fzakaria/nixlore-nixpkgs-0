From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.celery: 5.5.3 -> 5.6.0
Date: Sat, 06 Dec 2025 18:23:16 +0000
Message-ID: <468482.c3620864818@nixpkgs.nixlore.dev>
In-Reply-To: <468482@nixpkgs.nixlore.dev>
References: <468482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468482#issuecomment-3620864818
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468482`
Commit: `ff991039202e9553b41433232bcd102734b23c45`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- glitchtip
- paperless-ngx
- paperless-ngx.dist
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 120 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.celery
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-lasuite
- python312Packages.django-lasuite.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvc.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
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
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- swh

---

Error logs: `x86_64-linux`

paperless-ngx
<pre>processing file django.po in /build/source/src/locale/zh_CN/LC_MESSAGES
processing file django.po in /build/source/src/locale/xh_ZA/LC_MESSAGES
processing file django.po in /build/source/src/locale/el_GR/LC_MESSAGES
processing file django.po in /build/source/src/locale/vi_VN/LC_MESSAGES
processing file django.po in /build/source/src/locale/de_DE/LC_MESSAGES
processing file django.po in /build/source/src/locale/hr_HR/LC_MESSAGES
processing file django.po in /build/source/src/locale/la_LA/LC_MESSAGES
processing file django.po in /build/source/src/locale/th_TH/LC_MESSAGES
processing file django.po in /build/source/src/locale/ja_JP/LC_MESSAGES
processing file django.po in /build/source/src/locale/pt_BR/LC_MESSAGES
processing file django.po in /build/source/src/locale/mk_MK/LC_MESSAGES
/build/source/dist /build/source
Unpacking to: unpacked/paperless_ngx-2.20.0...OK
Repacking wheel as ./paperless_ngx-2.20.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for paperless_ngx-2.20.0-py3-none-any.whl
  - celery~=5.5.1 not satisfied by version 5.6.0</pre>

python312Packages.celery-batches
<pre>writing manifest file &#x27;celery_batches.egg-info/SOURCES.txt&#x27;
Copying celery_batches.egg-info to build/bdist.linux-x86_64/wheel/./celery_batches-0.10-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/celery_batches-0.10.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-2mau8svp/celery_batches-0.10-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;celery_batches/__init__.py&#x27;
adding &#x27;celery_batches/trace.py&#x27;
adding &#x27;celery_batches-0.10.dist-info/licenses/LICENSE&#x27;
adding &#x27;celery_batches-0.10.dist-info/METADATA&#x27;
adding &#x27;celery_batches-0.10.dist-info/WHEEL&#x27;
adding &#x27;celery_batches-0.10.dist-info/top_level.txt&#x27;
adding &#x27;celery_batches-0.10.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built celery_batches-0.10-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for celery_batches-0.10-py3-none-any.whl
  - celery&lt;5.6,&gt;=5.0 not satisfied by version 5.6.0</pre>

python313Packages.celery-batches
<pre>writing manifest file &#x27;celery_batches.egg-info/SOURCES.txt&#x27;
Copying celery_batches.egg-info to build/bdist.linux-x86_64/wheel/./celery_batches-0.10-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/celery_batches-0.10.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-t5e_jjrf/celery_batches-0.10-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;celery_batches/__init__.py&#x27;
adding &#x27;celery_batches/trace.py&#x27;
adding &#x27;celery_batches-0.10.dist-info/licenses/LICENSE&#x27;
adding &#x27;celery_batches-0.10.dist-info/METADATA&#x27;
adding &#x27;celery_batches-0.10.dist-info/WHEEL&#x27;
adding &#x27;celery_batches-0.10.dist-info/top_level.txt&#x27;
adding &#x27;celery_batches-0.10.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built celery_batches-0.10-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for celery_batches-0.10-py3-none-any.whl
  - celery&lt;5.6,&gt;=5.0 not satisfied by version 5.6.0</pre>

weblate
<pre>File “/build/source/weblate/locale/km/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/km/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/djangojs.po” is already compiled and up to date.
File “/build/source/weblate/locale/vi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/django.po” is already compiled and up to date.
File “/build/source/weblate/locale/fi/LC_MESSAGES/djangojs.po” is already compiled and up to date.

478 static files copied to &#x27;/nix/store/a0ahcsyf3rrs5shfwnhi3z5hfd972vby-weblate-5.14.3-static&#x27;.
Compressing... done
Compressed 21 block(s) from 1644 template(s) for 12 context(s).
/build/source/dist /build/source
Unpacking to: unpacked/weblate-5.14.3...OK
Repacking wheel as ./weblate-5.14.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 29 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for weblate-5.14.3-py3-none-any.whl
  - celery&lt;5.6,&gt;=5.5.3 not satisfied by version 5.6.0</pre>
