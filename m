From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.celery: disable more tests on `aarch64-darwin`
Date: Thu, 12 Mar 2026 13:44:09 +0000
Message-ID: <499207.c4046887662@nixpkgs.nixlore.dev>
In-Reply-To: <499207@nixpkgs.nixlore.dev>
References: <499207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499207#issuecomment-4046887662
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499207`
Commit: [`5768511f65e47c88f2986509896fcd21016579a9`](https://github.com/NixOS/nixpkgs/commit/5768511f65e47c88f2986509896fcd21016579a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5768511f65e47c88f2986509896fcd21016579a9..pull/499207/head))
Merge: [`03b062308db40d5300bd02a2c7c01c354c45b336`](https://github.com/NixOS/nixpkgs/commit/03b062308db40d5300bd02a2c7c01c354c45b336)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/22997390569

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 14 packages failed to build:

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

  :white_check_mark: 45 packages built:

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
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist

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
  /nix/build/nix-14833-2303570523/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-14833-2303570523/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 17.36s ==================</pre>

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

Results (28.30s):
       3 passed
       1 failed
         - django_structlog_demo_project/home/tests/test_views.py:10 TestEnqueueSuccessfulTask.test</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- python313Packages.django-lasuite
- python313Packages.django-lasuite.dist
- python313Packages.django-structlog
- python313Packages.django-structlog.dist

  :white_check_mark: 51 packages built:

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
  /nix/build/nix-4541-2838876553/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-4541-2838876553/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 333 passed, 2 warnings, 2 errors in 6.58s ===================</pre>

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

Results (26.26s):
       3 passed
       1 failed
         - django_structlog_demo_project/home/tests/test_views.py:10 TestEnqueueSuccessfulTask.test</pre>
