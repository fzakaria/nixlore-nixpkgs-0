From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.google-cloud-pubsub: 2.30.0 -> 2.31.1
Date: Sun, 03 Aug 2025 23:23:53 +0000
Message-ID: <430757.c3148770175@nixpkgs.nixlore.dev>
In-Reply-To: <430757@nixpkgs.nixlore.dev>
References: <430757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430757#issuecomment-3148770175
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430757`
Commit: `410dc6dc3804e0cd252a14371b3e3030926d3420`

---
### `x86_64-linux`

  :x: 59 packages failed to build:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- home-assistant-component-tests.nest
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.froide
- python312Packages.froide.dist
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
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 69 packages built:

- authentik
- froide-govplan
- froide-govplan.dist
- glitchtip
- home-assistant-component-tests.google_pubsub
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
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
- python312Packages.google-cloud-pubsub
- python312Packages.google-cloud-pubsub.dist
- python312Packages.google-nest-sdm
- python312Packages.google-nest-sdm.dist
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
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.google-cloud-pubsub
- python313Packages.google-cloud-pubsub.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.kombu
- python313Packages.kombu.dist
- python313Packages.nameko
- python313Packages.nameko.dist

---

Error logs: `x86_64-linux`

froide
<pre>checking for references to /build/ in /nix/store/whff40zbmzkrc4vkq61fghbc0948nzqq-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/whff40zbmzkrc4vkq61fghbc0948nzqq-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

home-assistant-component-tests.nest
<pre>INFO:homeassistant.loader:Loaded ffmpeg from homeassistant.components.ffmpeg
INFO:homeassistant.setup:Setting up ffmpeg
INFO:homeassistant.setup:Setting up nest
INFO:homeassistant.loader:Loaded camera from homeassistant.components.camera
INFO:homeassistant.setup:Setting up camera
INFO:homeassistant.components.camera:Setting up nest.camera
INFO:homeassistant.helpers.entity_registry:Registered new camera.nest entity: camera.front
------------------------------ Captured log call -------------------------------
2025-08-03 21:26:24.872 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded ffmpeg from homeassistant.components.ffmpeg
2025-08-03 21:26:24.873 INFO     MainThread homeassistant.setup:setup.py:393 Setting up ffmpeg
2025-08-03 21:26:24.887 INFO     MainThread homeassistant.setup:setup.py:393 Setting up nest
2025-08-03 21:26:24.888 INFO     SyncWorker_0 homeassistant.loader:loader.py:774 Loaded camera from homeassistant.components.camera
2025-08-03 21:26:24.888 INFO     MainThread homeassistant.setup:setup.py:393 Setting up camera
2025-08-03 21:26:24.889 INFO     MainThread homeassistant.components.camera:entity_platform.py:367 Setting up nest.camera
2025-08-03 21:26:24.889 INFO     MainThread homeassistant.helpers.entity_registry:entity_registry.py:1032 Registered new camera.nest entity: camera.front
--------------------------- snapshot report summary ----------------------------
3 snapshots passed.
=========================== short test summary info ============================
FAILED tests/components/nest/test_media_source.py::test_remove_stale_media[device_traits0-5] - AssertionError: assert not True
======================== 1 failed, 170 passed in 16.80s ========================</pre>

python313Packages.celery
<pre>ERROR t/unit/events/test_events.py::test_EventDispatcher::test_takes_channel_connection - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_app_falls_back_to_default - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_handles_dicts - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_groups_in_chain_to_chord - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_prepare_steps_set_last_task_id_to_chain - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_group_to_chord - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_group_to_chord__protocol_2__or - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_group_to_chord__protocol_2 - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chord_to_chain - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chord_to_group - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chain_of_chord__or__group_of_single_task - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chain_of_chord_upgrade_on_chaining - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chain_of_chord_upgrade_on_chaining__protocol_2[False] - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chain_of_chord_upgrade_on_chaining__protocol_2[True] - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_chain_of_chord_upgrade_on_chaining__protocol_3 - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_apply_options - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_apply_options_none - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_reverse - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
ERROR t/unit/tasks/test_canvas.py::test_chain::test_always_eager - assert [<_MainThread...37352689472)>] == [<_MainThread...37134982848)>]
= 1 failed, 2972 passed, 27 skipped, 3 xfailed, 170 warnings, 32 errors, 8448 subtests passed in 89.53s (0:01:29) =</pre>
