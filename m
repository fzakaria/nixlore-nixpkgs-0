From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.debugpy: make src reproducible
Date: Sat, 06 Dec 2025 09:52:43 +0000
Message-ID: <468328.c3619827184@nixpkgs.nixlore.dev>
In-Reply-To: <468328@nixpkgs.nixlore.dev>
References: <468328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468328#issuecomment-3619827184
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468328`
Commit: `a2457971717b9db2aa7a9ea7063d3a3e670636d1`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python313Packages.dvc-gdrive
- python313Packages.dvc-gdrive.dist

  :x: 3 packages failed to build:

- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- swh

  :white_check_mark: 195 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- home-assistant
- home-assistant-component-tests.alexa
- home-assistant-component-tests.august
- home-assistant-component-tests.automation
- home-assistant-component-tests.cast
- home-assistant-component-tests.cloud
- home-assistant-component-tests.debugpy
- home-assistant-component-tests.default_config
- home-assistant-component-tests.evohome
- home-assistant-component-tests.google_assistant
- home-assistant-component-tests.http
- home-assistant-component-tests.loqed
- home-assistant-component-tests.matter
- home-assistant-component-tests.miele
- home-assistant-component-tests.mobile_app
- home-assistant-component-tests.netatmo
- home-assistant-component-tests.onedrive
- home-assistant-component-tests.overseerr
- home-assistant-component-tests.owntracks
- home-assistant-component-tests.plaato
- home-assistant-component-tests.rachio
- home-assistant-component-tests.recovery_mode
- home-assistant-component-tests.script
- home-assistant-component-tests.toon
- home-assistant-component-tests.withings
- home-assistant-component-tests.yale
- home-assistant-component-tests.yolink
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- nixpkgs-manual
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python-matter-server
- python-matter-server.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.debugpy
- python312Packages.debugpy.dist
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
- python312Packages.evohome-async
- python312Packages.evohome-async.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.home-assistant-chip-clusters
- python312Packages.home-assistant-chip-clusters.dist
- python312Packages.home-assistant-chip-core
- python312Packages.home-assistant-chip-core.dist
- python312Packages.home-assistant-chip-wheels
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pulumi
- python312Packages.pulumi-aws
- python312Packages.pulumi-aws.dist
- python312Packages.pulumi.dev
- python312Packages.pulumi.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.python-matter-server
- python312Packages.python-matter-server.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.debugpy
- python313Packages.debugpy.dist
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
- python313Packages.evohome-async
- python313Packages.evohome-async.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws-native
- python313Packages.pulumi-aws-native.dist
- python313Packages.pulumi-aws.dist
- python313Packages.pulumi-azure-native
- python313Packages.pulumi-azure-native.dist
- python313Packages.pulumi-command
- python313Packages.pulumi-command.dist
- python313Packages.pulumi-hcloud
- python313Packages.pulumi-hcloud.dist
- python313Packages.pulumi-random
- python313Packages.pulumi-random.dist
- python313Packages.pulumi.dev
- python313Packages.pulumi.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- vscode-extensions.ms-python.python
- weblate
- weblate.dist
- weblate.static
