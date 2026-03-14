From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Sat, 14 Mar 2026 11:00:05 +0000
Message-ID: <498641.c4060283092@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#issuecomment-4060283092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498641`
Commit: `e7369e4e2cb7f730b2b291c080af436337efd35e`

---
### `x86_64-linux`

  :white_check_mark: 17 packages built:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---
### `aarch64-linux`

  :white_check_mark: 17 packages built:

- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---
### `x86_64-darwin`

  :x: 22 packages failed to build:

- lasuite-meet
- lasuite-meet.dist
- python313Packages.datasketch
- python313Packages.datasketch.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist

  :white_check_mark: 84 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist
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
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.cassandra-driver
- python314Packages.cassandra-driver.dist
- python314Packages.datasketch
- python314Packages.datasketch.dist
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---
### `aarch64-darwin`

  :x: 16 packages failed to build:

- lasuite-meet
- lasuite-meet.dist
- python313Packages.datasketch
- python313Packages.datasketch.dist
- python314Packages.swh-export
- python314Packages.swh-export.dist
- python314Packages.swh-journal
- python314Packages.swh-journal.dist
- python314Packages.swh-objstorage
- python314Packages.swh-objstorage.dist
- python314Packages.swh-scanner
- python314Packages.swh-scanner.dist
- python314Packages.swh-storage
- python314Packages.swh-storage.dist
- python314Packages.swh-web-client
- python314Packages.swh-web-client.dist

  :white_check_mark: 90 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- mediagoblin
- mediagoblin.dist
- paperless-ngx
- paperless-ngx.dist
- python313Packages.cassandra-driver
- python313Packages.cassandra-driver.dist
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
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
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
- python313Packages.swh-auth
- python313Packages.swh-auth.dist
- python313Packages.swh-core
- python313Packages.swh-core.dist
- python313Packages.swh-export
- python313Packages.swh-export.dist
- python313Packages.swh-journal
- python313Packages.swh-journal.dist
- python313Packages.swh-objstorage
- python313Packages.swh-objstorage.dist
- python313Packages.swh-scanner
- python313Packages.swh-scanner.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist
- python313Packages.swh-shard
- python313Packages.swh-shard.dist
- python313Packages.swh-storage
- python313Packages.swh-storage.dist
- python313Packages.swh-web-client
- python313Packages.swh-web-client.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- python314Packages.cassandra-driver
- python314Packages.cassandra-driver.dist
- python314Packages.datasketch
- python314Packages.datasketch.dist
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---

Error logs: `x86_64-darwin`

lasuite-meet
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/s3cchm51skhd51bxjpmyg8zc806dnp20-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-77723-1303764696/source/src/backend/meet/settings.py&quot;, line 938, in &lt;module&gt;
    class Production(Base):
    ...&lt;61 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-77723-1303764696/source/src/backend/meet/settings.py&quot;, line 950, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python313Packages.datasketch
<pre>test/test_lshbloom.py::TestMinHashLSHBloom::test_init
  /nix/var/nix/builds/nix-44720-2358912265/source/test/test_lshbloom.py:53: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.8, n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_init
  /nix/var/nix/builds/nix-44720-2358912265/source/test/test_lshbloom.py:55: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.8, weights=(0.2, 0.8), n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_insert
  /nix/var/nix/builds/nix-44720-2358912265/source/test/test_lshbloom.py:62: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.5, num_perm=16, n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_query
  /nix/var/nix/builds/nix-44720-2358912265/source/test/test_lshbloom.py:74: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.5, num_perm=16, n=10, fp=0.01)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_lshbloom.py::TestBloomTable::test_save - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/bloomfilter.bf&#x27;
===== 1 failed, 123 passed, 76 skipped, 4 deselected, 4 warnings in 19.28s =====</pre>

---

Error logs: `aarch64-darwin`

lasuite-meet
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
  File &quot;/nix/var/nix/builds/nix-76094-3345672193/source/src/backend/meet/settings.py&quot;, line 938, in &lt;module&gt;
    class Production(Base):
    ...&lt;61 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-76094-3345672193/source/src/backend/meet/settings.py&quot;, line 950, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python313Packages.datasketch
<pre>test/test_lshbloom.py::TestMinHashLSHBloom::test_init
  /nix/var/nix/builds/nix-70352-604536244/source/test/test_lshbloom.py:53: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.8, n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_init
  /nix/var/nix/builds/nix-70352-604536244/source/test/test_lshbloom.py:55: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.8, weights=(0.2, 0.8), n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_insert
  /nix/var/nix/builds/nix-70352-604536244/source/test/test_lshbloom.py:62: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.5, num_perm=16, n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_query
  /nix/var/nix/builds/nix-70352-604536244/source/test/test_lshbloom.py:74: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.5, num_perm=16, n=10, fp=0.01)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_lshbloom.py::TestBloomTable::test_save - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/bloomfilter.bf&#x27;
===== 1 failed, 123 passed, 76 skipped, 4 deselected, 4 warnings in 48.40s =====</pre>
