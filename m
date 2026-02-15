From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310: drop
Date: Sun, 15 Feb 2026 14:44:25 +0000
Message-ID: <490538.c3904583641@nixpkgs.nixlore.dev>
In-Reply-To: <490538@nixpkgs.nixlore.dev>
References: <490538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490538#issuecomment-3904583641
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 490538`
Commit: `506e130f547509d99e547c50bb9b0db36ee4c843`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- mediagoblin
- mediagoblin.dist
- python313Packages.pulsar-client
- python313Packages.pulsar-client.dist
- python314Packages.dissect-cobaltstrike
- python314Packages.dissect-cobaltstrike.dist
- python314Packages.pulsar-client
- python314Packages.pulsar-client.dist

  :white_check_mark: 113 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- glitchtip
- gpt-cli
- gpt-cli.dist
- lasuite-meet
- lasuite-meet.dist
- nixpkgs-manual
- paperless-ngx
- paperless-ngx.dist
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
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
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
  File &quot;/nix/store/h3861d5jc1604zn01hxd6ki9lpwqjyss-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-build-lasuite-docs-4.5.0.drv-0/b/source/src/backend/impress/settings.py&quot;, line 1042, in &lt;module&gt;
    class Production(Base):
    ...&lt;95 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-build-lasuite-docs-4.5.0.drv-0/b/source/src/backend/impress/settings.py&quot;, line 1057, in Production
    gethostbyname(gethostname() + &#x27;.local&#x27;),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

mediagoblin
<pre>mediagoblin/tests/test_staticdirect.py: 1 warning
mediagoblin/tests/test_storage.py: 13 warnings
mediagoblin/tests/test_submission.py: 5 warnings
mediagoblin/tests/test_subtitles.py: 1 warning
mediagoblin/tests/test_tools.py: 1 warning
  /nix/store/i5kv3dfijk0xjrl3kh06nd1qfas3lj40-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=20193) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

mediagoblin/tests/test_api.py: 5 warnings
mediagoblin/tests/test_pluginapi.py: 3 warnings
mediagoblin/tests/test_privileges.py: 1 warning
mediagoblin/tests/test_submission.py: 4 warnings
mediagoblin/tests/test_tools.py: 1 warning
  /nix/store/i5kv3dfijk0xjrl3kh06nd1qfas3lj40-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=20187) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED mediagoblin/tests/test_submission.py::TestSubmissionVideo::test_video
=========== 1 failed, 187 passed, 197 warnings in 284.00s (0:04:43) ============</pre>
