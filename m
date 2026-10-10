From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.debugpy: fix tests on darwin
Date: Sat, 10 Oct 2026 21:19:11 +0000
Message-ID: <572564.r5480839255@nixpkgs.nixlore.dev>
In-Reply-To: <572564@nixpkgs.nixlore.dev>
References: <572564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572564#pullrequestreview-5480839255
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Resolves #572553 (originally caused by microsoft/debugpy#2052).

## [`npb`](https://github.com/samestep/npb/tree/v1.2.0) · 85ca980564a0926524a163784aeb6597869d2f80 → 35528fefb6d9e7a8ce750b5f1725d7cf08d86351

Expand this for a reproducible command.
```sh
npb --base 85ca980564a0926524a163784aeb6597869d2f80 --head 39d969ecb2045d15cfb4f72024b7ea0515bcca46 --patch 39d969ecb2045d15cfb4f72024b7ea0515bcca46...35528fefb6d9e7a8ce750b5f1725d7cf08d86351 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `mediagoblin`

🚫 → ✅ · 66 packages
- `dvc-with-remotes`
- `dvc`
- `froide-govplan`
- `paperless-ngx`
- `python313Packages.celery-batches`
- `python313Packages.celery-redbeat`
- `python313Packages.celery-singleton`
- `python313Packages.celery`
- `python313Packages.django-celery-beat`
- `python313Packages.django-celery-email`
- `python313Packages.django-celery-results`
- `python313Packages.django-filingcabinet`
- `python313Packages.django-google-analytics-app`
- `python313Packages.django-raster`
- `python313Packages.django-structlog`
- `python313Packages.djmail`
- `python313Packages.dvc-hdfs`
- `python313Packages.dvc-task`
- `python313Packages.dvc`
- `python313Packages.dvclive`
- `python313Packages.evohome-async`
- `python313Packages.flower`
- `python313Packages.mmcv`
- `python313Packages.mmengine`
- `python313Packages.opentelemetry-instrumentation-celery`
- `python313Packages.pulumi-aws`
- `python313Packages.pulumi`
- `python313Packages.pytest-celery`
- `python313Packages.swh-scheduler`
- `python313Packages.tenant-schemas-celery`
- `python314Packages.celery-batches`
- `python314Packages.celery-redbeat`
- `python314Packages.celery-singleton`
- `python314Packages.celery`
- `python314Packages.django-celery-beat`
- `python314Packages.django-celery-email`
- `python314Packages.django-celery-results`
- `python314Packages.django-filingcabinet`
- `python314Packages.django-google-analytics-app`
- `python314Packages.django-raster`
- `python314Packages.django-structlog`
- `python314Packages.djmail`
- `python314Packages.dvc-hdfs`
- `python314Packages.dvc-task`
- `python314Packages.dvc`
- `python314Packages.dvclive`
- `python314Packages.evohome-async`
- `python314Packages.flower`
- `python314Packages.mmcv`
- `python314Packages.mmengine`
- `python314Packages.opentelemetry-instrumentation-celery`
- `python314Packages.pulumi-aws-native`
- `python314Packages.pulumi-aws`
- `python314Packages.pulumi-azure-native`
- `python314Packages.pulumi-command`
- `python314Packages.pulumi-hcloud`
- `python314Packages.pulumi-kubernetes`
- `python314Packages.pulumi-linode`
- `python314Packages.pulumi-random`
- `python314Packages.pulumi`
- `python314Packages.pulumiverse-talos`
- `python314Packages.pytest-celery`
- `python314Packages.swh-scheduler`
- `python314Packages.tenant-schemas-celery`
- `swh`
- `vscode-extensions.ms-python.python`

❌ → ✅ · 2 packages
- `python313Packages.debugpy`
- `python314Packages.debugpy`

Reviewed-by: samestep <samestep@users.noreply.github.com>
