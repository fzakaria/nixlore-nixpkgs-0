From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] python3Packages.various: migrate to pyproject
Date: Mon, 25 May 2026 17:37:15 +0000
Message-ID: <524064.c4536084460@nixpkgs.nixlore.dev>
In-Reply-To: <524064@nixpkgs.nixlore.dev>
References: <524064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524064#issuecomment-4536084460
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524064`
Commit: [`8bd780494e1f368713e805b383ab58bd59b75d75`](https://github.com/NixOS/nixpkgs/commit/8bd780494e1f368713e805b383ab58bd59b75d75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bd780494e1f368713e805b383ab58bd59b75d75..pull/524064/head))
Merge: [`e3dcdeb4a8847638d6efa0eeaf4e316e08d21abd`](https://github.com/NixOS/nixpkgs/commit/e3dcdeb4a8847638d6efa0eeaf4e316e08d21abd)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/26409105612

---
### `x86_64-linux`

  :x: 1 package failed to build:

- inventree

  :white_check_mark: 108 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide
- froide-govplan
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mediagoblin
- mike (python313Packages.mike)
- paperless-ngx
- pew
- pipenv
- pirate-get
- pretalx
- pretix
- python313Packages.amqp
- python313Packages.buienradar
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flask-bootstrap
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- ufmt (python313Packages.ufmt)
- usort (python313Packages.usort)
- python313Packages.verspec
- python313Packages.veryprettytable
- python313Packages.vidstab
- python313Packages.vilfo-api-client
- python313Packages.vincenty
- python313Packages.vine
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python313Packages.visitor
- python313Packages.volatile
- python313Packages.voluptuous-stubs
- python313Packages.volvooncall
- python314Packages.amqp
- python314Packages.buienradar
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flask-bootstrap
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mike
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.ufmt
- python314Packages.usort
- python314Packages.verspec
- python314Packages.veryprettytable
- python314Packages.vidstab
- python314Packages.vilfo-api-client
- python314Packages.vincenty
- python314Packages.vine
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper
- python314Packages.visitor
- python314Packages.volatile
- python314Packages.voluptuous-stubs
- python314Packages.volvooncall
- scap-security-guide
- swh
- tests.home-assistant-components.buienradar
- tests.home-assistant-components.vilfo
- weblate

---

inventree
<pre>  File &quot;/build/source/src/backend/InvenTree/InvenTree/unit_test.py&quot;, line 513, in query
    self.assertLessEqual(dt, max_query_time)
    ^^^^^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 1285, in assertLessEqual
    self.fail(self._formatMessage(msg, standardMsg))
    ^^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/unittest/case.py&quot;, line 732, in fail
    raise self.failureException(msg)
    ^^^^^^^^^^^^^^^
AssertionError: 25.260225772857666 not less than or equal to 15

----------------------------------------------------------------------
Ran 757 tests in 298.272s

FAILED (failures=1)
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...
Destroying test database for alias &#x27;default&#x27;...</pre>

---
### `aarch64-linux`

  :white_check_mark: 109 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide
- froide-govplan
- inventree
- lasuite-docs
- lasuite-drive
- lasuite-meet
- mediagoblin
- mike (python313Packages.mike)
- paperless-ngx
- pew
- pipenv
- pirate-get
- pretalx
- pretix
- python313Packages.amqp
- python313Packages.buienradar
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-lasuite
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flask-bootstrap
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- ufmt (python313Packages.ufmt)
- usort (python313Packages.usort)
- python313Packages.verspec
- python313Packages.veryprettytable
- python313Packages.vidstab
- python313Packages.vilfo-api-client
- python313Packages.vincenty
- python313Packages.vine
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python313Packages.visitor
- python313Packages.volatile
- python313Packages.voluptuous-stubs
- python313Packages.volvooncall
- python314Packages.amqp
- python314Packages.buienradar
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-lasuite
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flask-bootstrap
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mike
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.ufmt
- python314Packages.usort
- python314Packages.verspec
- python314Packages.veryprettytable
- python314Packages.vidstab
- python314Packages.vilfo-api-client
- python314Packages.vincenty
- python314Packages.vine
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper
- python314Packages.visitor
- python314Packages.volatile
- python314Packages.voluptuous-stubs
- python314Packages.volvooncall
- scap-security-guide
- swh
- tests.home-assistant-components.buienradar
- tests.home-assistant-components.vilfo
- weblate

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- pipenv
- python313Packages.django-lasuite
- python314Packages.django-lasuite

  :white_check_mark: 88 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- mediagoblin
- mike (python313Packages.mike)
- paperless-ngx
- pew
- pirate-get
- python313Packages.amqp
- python313Packages.buienradar
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flask-bootstrap
- python313Packages.flower
- python313Packages.kombu
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- ufmt (python313Packages.ufmt)
- usort (python313Packages.usort)
- python313Packages.verspec
- python313Packages.veryprettytable
- python313Packages.vidstab
- python313Packages.vilfo-api-client
- python313Packages.vincenty
- python313Packages.vine
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python313Packages.visitor
- python313Packages.volatile
- python313Packages.voluptuous-stubs
- python313Packages.volvooncall
- python314Packages.amqp
- python314Packages.buienradar
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flask-bootstrap
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mike
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.ufmt
- python314Packages.usort
- python314Packages.verspec
- python314Packages.veryprettytable
- python314Packages.vidstab
- python314Packages.vilfo-api-client
- python314Packages.vincenty
- python314Packages.vine
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper
- python314Packages.visitor
- python314Packages.volatile
- python314Packages.voluptuous-stubs
- python314Packages.volvooncall
- swh

---

Error logs: `x86_64-darwin`

pipenv
<pre>E       PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/build/nix-10645-16099037&#x27;

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/pathlib/_local.py:515: PermissionError
=============================== warnings summary ===============================
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/2xqabipipmxak0dj6sqx5bn8kbf46xzg-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: plugins

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [6] tests/unit/test_utils.py:444: Windows file paths tested
SKIPPED [1] tests/unit/test_utils.py:651: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:15: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:30: Windows test only
FAILED tests/unit/test_pylock.py::test_load_lockfile_without_pipfile - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/build/nix-10645-1...
============= 1 failed, 409 passed, 9 skipped, 4 warnings in 6.07s =============</pre>

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/fyyi8b1dpk3xpjnn52rznnpvlyivds97-python3-3.13.13/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-10645-16099066/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-10645-16099066/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 10.41s ==================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/jcdipgz053jzsn8j9409d5r751gzh2m2-python3-3.14.4/lib/python3.14/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-10645-16099108/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-10645-16099108/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 12.00s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- pipenv
- python313Packages.django-lasuite
- python314Packages.django-lasuite

  :white_check_mark: 95 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- froide-govplan
- mediagoblin
- mike (python313Packages.mike)
- paperless-ngx
- pew
- pirate-get
- python313Packages.amqp
- python313Packages.buienradar
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-redbeat
- python313Packages.celery-singleton
- python313Packages.django-celery-beat
- python313Packages.django-celery-email
- python313Packages.django-celery-results
- python313Packages.django-filingcabinet
- python313Packages.django-google-analytics-app
- python313Packages.django-health-check
- python313Packages.django-raster
- python313Packages.django-structlog
- python313Packages.djmail
- python313Packages.dvc-hdfs
- python313Packages.dvc-task
- python313Packages.dvclive
- python313Packages.flask-bootstrap
- python313Packages.flower
- python313Packages.kombu
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.nameko
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.pytest-celery
- python313Packages.swh-scheduler
- python313Packages.tenant-schemas-celery
- ufmt (python313Packages.ufmt)
- usort (python313Packages.usort)
- python313Packages.verspec
- python313Packages.veryprettytable
- python313Packages.vidstab
- python313Packages.vilfo-api-client
- python313Packages.vincenty
- python313Packages.vine
- virtualenv-clone (python313Packages.virtualenv-clone)
- python313Packages.virtualenvwrapper
- python313Packages.visitor
- python313Packages.volatile
- python313Packages.voluptuous-stubs
- python313Packages.volvooncall
- python314Packages.amqp
- python314Packages.buienradar
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-health-check
- python314Packages.django-raster
- python314Packages.django-structlog
- python314Packages.djmail
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.dvc-task
- python314Packages.dvclive
- python314Packages.flask-bootstrap
- python314Packages.flower
- python314Packages.kombu
- python314Packages.mike
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.nameko
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.pytest-celery
- python314Packages.swh-scheduler
- python314Packages.tenant-schemas-celery
- python314Packages.ufmt
- python314Packages.usort
- python314Packages.verspec
- python314Packages.veryprettytable
- python314Packages.vidstab
- python314Packages.vilfo-api-client
- python314Packages.vincenty
- python314Packages.vine
- python314Packages.virtualenv-clone
- python314Packages.virtualenvwrapper
- python314Packages.visitor
- python314Packages.volatile
- python314Packages.voluptuous-stubs
- python314Packages.volvooncall
- swh

---

Error logs: `aarch64-darwin`

pipenv
<pre>E       PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/build/nix-20513-880214015&#x27;

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/pathlib/_local.py:515: PermissionError
=============================== warnings summary ===============================
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
../../../store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/bx9hk4sq4gl0zknirz31kfknkzdfnlf2-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: plugins

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
SKIPPED [6] tests/unit/test_utils.py:444: Windows file paths tested
SKIPPED [1] tests/unit/test_utils.py:651: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:15: Windows test only
SKIPPED [1] tests/unit/test_utils_windows_executable.py:30: Windows test only
FAILED tests/unit/test_pylock.py::test_load_lockfile_without_pipfile - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/build/nix-20513-8...
============= 1 failed, 409 passed, 9 skipped, 4 warnings in 1.67s =============</pre>

python313Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/lib/python3.13/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-20513-880214050/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-20513-880214050/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 8.92s ===================</pre>

python314Packages.django-lasuite
<pre>        ):
            self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
&gt;       self.socket.bind(self.server_address)
E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known

/nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/socketserver.py:478: gaierror
=============================== warnings summary ===============================
tests/malware_detection/test_check_analysis_pending_command.py:13
  /nix/build/nix-20513-880214093/source/tests/malware_detection/test_check_analysis_pending_command.py:13: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_check_analysis_pending_command.py)
    class TestBackend(BaseBackend):

tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17
  /nix/build/nix-20513-880214093/source/tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py:17: PytestCollectionWarning: cannot collect test class &#x27;TestBackend&#x27; because it has a __init__ constructor (from: tests/malware_detection/test_malware_detection_reschedule_processing_analysis_command.py)
    class TestBackend(BaseBackend):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[sid-123] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
ERROR tests/oidc_login/test_views.py::test_backchannel_full_flow_no_mock[None] - socket.gaierror: [Errno 8] nodename nor servname provided, or not known
================== 340 passed, 2 warnings, 2 errors in 2.53s ===================</pre>
