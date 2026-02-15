From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310: drop
Date: Sun, 15 Feb 2026 04:37:52 +0000
Message-ID: <490538.c3903225944@nixpkgs.nixlore.dev>
In-Reply-To: <490538@nixpkgs.nixlore.dev>
References: <490538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490538#issuecomment-3903225944
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490538`
Commit: `8ea6bde88dd8ac77d9d81135d71a075d5d691c87`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist
- python314Packages.dissect-cobaltstrike
- python314Packages.dissect-cobaltstrike.dist
- python314Packages.pulsar-client
- python314Packages.pulsar-client.dist

  :white_check_mark: 148 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- gpt-cli
- gpt-cli.dist
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- nixpkgs-manual
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- pypy310
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.confluent-kafka
- python313Packages.confluent-kafka.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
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
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.fastavro
- python313Packages.fastavro.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.hdfs
- python313Packages.hdfs.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nameko
- python313Packages.nameko.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python314Packages.apache-beam
- python314Packages.apache-beam.dist
- python314Packages.cohere
- python314Packages.cohere.dist
- python314Packages.confluent-kafka
- python314Packages.confluent-kafka.dist
- python314Packages.fastavro
- python314Packages.fastavro.dist
- python314Packages.flow-record
- python314Packages.flow-record.dist
- python314Packages.hdfs
- python314Packages.hdfs.dist
- python314Packages.kombu
- python314Packages.kombu.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.llm-command-r
- python314Packages.llm-command-r.dist
- python314Packages.llmx
- python314Packages.llmx.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.nameko
- python314Packages.nameko.dist
- python314Packages.pytest-celery
- python314Packages.pytest-celery.dist
- swh
- weblate
- weblate.dist
- weblate.static
