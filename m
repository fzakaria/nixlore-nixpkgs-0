From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.34.1 -> 2.34.2
Date: Wed, 09 Dec 2026 20:14:04 +0000
Message-ID: <599572.c7564389076@nixpkgs.nixlore.dev>
In-Reply-To: <599572@nixpkgs.nixlore.dev>
References: <599572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599572#issuecomment-7564389076
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599572 --checkout commit`
Commit: `b979ddc1285a87008b06f465503e29886296545e`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.jupysql-plugin
- python313Packages.ploomber-core
- python313Packages.posthog
- python313Packages.jupysql

  ✅ 70 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-help
- aider-chat-with-playwright
- dvc
- dvc-with-remotes
- aider-chat-with-browser
- aider-chat-full
- mediagoblin
- froide-govplan
- humanbound
- python313Packages.aioaquarite
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.celery
- python313Packages.django-google-analytics-app
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.celery-batches
- python313Packages.django-filingcabinet
- python313Packages.dvc-task
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.flower
- python313Packages.google-cloud-firestore
- python313Packages.firebase-admin
- python313Packages.dvclive
- paperless-ngx
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- python314Packages.aioaquarite
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-google-analytics-app
- python314Packages.django-raster
- python314Packages.django-filingcabinet
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.firebase-admin
- python314Packages.flower
- python314Packages.google-cloud-firestore
- python314Packages.django-structlog
- python314Packages.jupysql-plugin
- python313Packages.mmcv
- python314Packages.jupysql
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- swh
- tftui
- python314Packages.mmengine
- python314Packages.mmcv
- python313Packages.mmengine
- vectorcode
- vimPlugins.vectorcode-nvim

---

python313Packages.posthog
<pre>
posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/4pvl7nk4i6bkg8jh5rp88k00xjrrgia9-python3.13-pytest-bdd-7.1.2/lib/python3.13/site-packages/pytest_bdd/compat.py:28: PytestRemovedIn10Warning: Passing nodeid to _register_fixture is deprecated. Pass node instead for fixture scoping.
    request._fixturemanager._register_fixture(

posthog/test/test_utils_acceptance.py: 15 warnings
  /nix/store/1wj0fzyxap597d63zmi6777wd3311nmx-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/fixtures.py:1986: PytestRemovedIn10Warning: Passing baseid to FixtureDef is deprecated. Pass node instead for fixture scoping.
    fixture_def = FixtureDef(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
= 7786 passed, 254 skipped, 100 deselected, 283 warnings in 140.76s (0:02:20) ==
[PostHog] [FEATURE FLAGS] You have to specify a secret_key to use feature flags.
Fatal Python error: _enter_buffered_busy: could not acquire lock for &lt;_io.BufferedWriter name=&#x27;&lt;stderr&gt;&#x27;&gt; at interpreter shutdown, possibly due to daemon threads
Python runtime state: finalizing (tstate=0x0000000101c784f8)

Current thread 0x00000001f5019300 (most recent call first):
  &lt;no Python frame&gt;

Extension modules: _brotli, backports.zstd._zstd, zstandard.backend_c, xxhash._xxhash, markupsafe._speedups, multidict._multidict, yarl._quoting_c, propcache._helpers_c, aiohttp._http_writer, aiohttp._http_parser, aiohttp._websocket.mask, aiohttp._websocket.reader_c, _cffi_backend, frozenlist._frozenlist, websockets.speedups, google._upb._message, yaml._yaml (total: 17)
/nix/store/83hkprgfvvrbqx373aqwq3xj2zrwjfwq-pytest-check-hook/nix-support/setup-hook: line 23: 46038 Abort trap: 6              /nix/store/x99c954xqhv71l56f8rj3ygqwsxnsyl0-python3-3.13.18/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
