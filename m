From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Fri, 13 Mar 2026 21:15:27 +0000
Message-ID: <498641.c4058031384@nixpkgs.nixlore.dev>
In-Reply-To: <498641@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#issuecomment-4058031384
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 498641`
Commit: [`e7369e4e2cb7f730b2b291c080af436337efd35e`](https://github.com/NixOS/nixpkgs/commit/e7369e4e2cb7f730b2b291c080af436337efd35e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7369e4e2cb7f730b2b291c080af436337efd35e..pull/498641/head))
Merge: [`23e41ea91c9c42b68d168d53c2df3012605a0903`](https://github.com/NixOS/nixpkgs/commit/23e41ea91c9c42b68d168d53c2df3012605a0903)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/23063549475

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
### `x86_64-darwin` (sandbox = relaxed)

  :x: 28 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
- python313Packages.dvc-hdfs
- python313Packages.dvc-hdfs.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.datasketch
- python314Packages.datasketch.dist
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

  :white_check_mark: 78 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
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
- python313Packages.datasketch
- python313Packages.datasketch.dist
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
- python314Packages.swh-auth
- python314Packages.swh-auth.dist
- python314Packages.swh-core
- python314Packages.swh-core.dist
- python314Packages.swh-shard
- python314Packages.swh-shard.dist
- swh

---

Error logs: `x86_64-darwin`

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-9178-4071623260/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-9178-4071623260/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 17.84s ==================</pre>

python313Packages.django-structlog
<pre>ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (13/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (14/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (15/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (16/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (17/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (18/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (19/20) in 1.00 second.
CRITICAL celery.backends.redis:redis.py:135
Retry limit exceeded while trying to reconnect to the Celery redis result store backend. The Celery application must be restarted.

 django_structlog_demo_project/home/tests/test_views.py ⨯         12% █▎
=========================== short test summary info ============================
FAILED django_structlog_demo_project/home/tests/test_views.py::TestEnqueueSuccessfulTask::test - RuntimeError:
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!

Results (32.77s):
       3 passed
       1 failed
         - django_structlog_demo_project/home/tests/test_views.py:10 TestEnqueueSuccessfulTask.test</pre>

python314Packages.datasketch
<pre>test/test_lshbloom.py::TestMinHashLSHBloom::test_init
  /nix/build/nix-9178-4071623288/source/test/test_lshbloom.py:53: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.8, n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_init
  /nix/build/nix-9178-4071623288/source/test/test_lshbloom.py:55: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.8, weights=(0.2, 0.8), n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_insert
  /nix/build/nix-9178-4071623288/source/test/test_lshbloom.py:62: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.5, num_perm=16, n=10, fp=0.01)

test/test_lshbloom.py::TestMinHashLSHBloom::test_query
  /nix/build/nix-9178-4071623288/source/test/test_lshbloom.py:74: RuntimeWarning: Creating LSHBloom index without save directory, this index will not be persisted.
    lsh = MinHashLSHBloom(threshold=0.5, num_perm=16, n=10, fp=0.01)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_lshbloom.py::TestBloomTable::test_save - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/bloomfilter.bf&#x27;
= 1 failed, 123 passed, 76 skipped, 4 deselected, 4 warnings in 105.37s (0:01:45) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 20 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist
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

  :white_check_mark: 86 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide-govplan
- froide-govplan.dist
- glitchtip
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
- python313Packages.datasketch
- python313Packages.datasketch.dist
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

Error logs: `aarch64-darwin`

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-3818-1703008293/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-3818-1703008293/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 6.21s ===================</pre>

python313Packages.django-structlog
<pre>ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (13/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (14/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (15/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (16/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (17/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (18/20) in 1.00 second.
ERROR    celery.backends.redis:redis.py:435 Connection to Redis lost: Retry (19/20) in 1.00 second.
CRITICAL celery.backends.redis:redis.py:135
Retry limit exceeded while trying to reconnect to the Celery redis result store backend. The Celery application must be restarted.

 django_structlog_demo_project/home/tests/test_views.py ⨯         12% █▎
=========================== short test summary info ============================
FAILED django_structlog_demo_project/home/tests/test_views.py::TestEnqueueSuccessfulTask::test - RuntimeError:
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!

Results (25.07s):
       3 passed
       1 failed
         - django_structlog_demo_project/home/tests/test_views.py:10 TestEnqueueSuccessfulTask.test</pre>
