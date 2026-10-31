From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-pubsub: 2.41.0 -> 2.43.0
Date: Sat, 31 Oct 2026 00:20:13 +0000
Message-ID: <581029.c6536394780@nixpkgs.nixlore.dev>
In-Reply-To: <581029@nixpkgs.nixlore.dev>
References: <581029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581029#issuecomment-6536394780
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581029`
Commit: `272372c7b3eb5fdde4d22a09e80866772cc90a55`

---
### `x86_64-linux`

  ❌ 6 packages failed to build:

- python313Packages.django-raster
- python314Packages.django-raster
- froide
- froide-govplan
- python314Packages.mmcv
- python313Packages.mmcv

  ✅ 66 packages built:

- dvc
- python313Packages.celery-redbeat
- python313Packages.celery-batches
- python313Packages.django-celery-email
- python313Packages.django-celery-beat
- python313Packages.celery
- python313Packages.django-google-analytics-app
- python313Packages.django-celery-results
- dvc-with-remotes
- python313Packages.django-lasuite
- python313Packages.django-structlog
- python313Packages.dvc
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flower
- python313Packages.google-cloud-pubsub
- python313Packages.celery-singleton
- python313Packages.kombu
- python313Packages.google-nest-sdm
- mediagoblin
- python313Packages.dvc-hdfs
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.django-filingcabinet
- python313Packages.tenant-schemas-celery
- inventree
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- pretalx
- pretix
- python314Packages.django-celery-results
- python313Packages.swh-scheduler
- python314Packages.django-lasuite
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
- python313Packages.djmail
- python314Packages.django-google-analytics-app
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.tenant-schemas-celery
- python314Packages.celery
- lasuite-drive
- lasuite-meet
- lasuite-docs
- python314Packages.django-filingcabinet
- python314Packages.swh-scheduler
- python313Packages.mmengine
- swh
- python313Packages.nameko
- python314Packages.mmengine
- tests.home-assistant-components.google_pubsub
- tests.home-assistant-components.nest
- weblate
- paperless-ngx

---

python314Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/106g4zr7d9kh3pzp1q3a5y28wdpj7q4b-python3.14-torch-2.14.1/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.mmcv
<pre>        with_cuda=with_cuda,
        ^^^^^^^^^^^^^^^^^^^^
        with_sycl=with_sycl)
        ^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2487, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
    ~~~~~~~~~~~~~~~~^
        build_directory,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        # that failed to build but there isn&#x27;t a good way to get it here.
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        error_prefix=&#x27;Error compiling objects for extension&#x27;)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lkq1apmx00ym9svs34n5v358l7zyc55c-python3.13-torch-2.14.1/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 2923, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
