From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-celery: 1.2.1 -> 1.3.0
Date: Mon, 06 Apr 2026 22:06:17 +0000
Message-ID: <498578.c4195271023@nixpkgs.nixlore.dev>
In-Reply-To: <498578@nixpkgs.nixlore.dev>
References: <498578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498578#issuecomment-4195271023
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498578`
Commit: `d7a54753c969f73069cd1b0b835f934a16681ae9`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 70 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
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
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.pytest-celery
- python314Packages.pytest-celery.dist
- swh
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

python313Packages.mmengine
<pre>  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_analysis/test_jit_analysis.py::TestJitModelAnalysis::test_disable_warnings - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_hooks/test_early_stopping_hook.py::TestEarlyStoppingHook::test_after_val_epoch - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_lr_scheduler.py::TestLRScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_lr_scheduler.py::TestLRScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_momentum_scheduler.py::TestMomentumScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_momentum_scheduler.py::TestMomentumScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterSchedulerOptimWrapper::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterSchedulerOptimWrapper::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
= 10 failed, 777 passed, 124 skipped, 96 deselected, 443 warnings in 328.79s (0:05:28) =</pre>
