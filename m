From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.celery: disable flaky test under load for all platforms
Date: Tue, 26 Aug 2025 20:11:58 +0000
Message-ID: <437243.c3225589627@nixpkgs.nixlore.dev>
In-Reply-To: <437243@nixpkgs.nixlore.dev>
References: <437243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437243#issuecomment-3225589627
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437243`
Commit: `d297577b9f47b4e9cea783d48e720b440477e874`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- authentik
- mediagoblin
- mediagoblin.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist

  :white_check_mark: 95 packages built:

- dvc (python313Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python313Packages.dvc.dist)
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- glitchtip
- lasuite-docs
- lasuite-docs.dist
- lasuite-meet
- lasuite-meet.dist
- paperless-ngx
- paperless-ngx.dist
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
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
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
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
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- weblate
- weblate.dist
- weblate.static

---

Error logs: `x86_64-linux`

mediagoblin
<pre>    pid = os.fork()

mediagoblin/tests/test_basic_auth.py::test_bcrypt_gen_password_hash
mediagoblin/tests/test_basic_auth.py::test_change_password
mediagoblin/tests/test_openid.py::TestOpenIDPlugin::test_login
mediagoblin/tests/test_submission.py::TestSubmissionAudio::test_audio
mediagoblin/tests/test_tools.py::TestPagination::test_multiple_pages
  /nix/store/s1yyijwwm8yx8aqj3ncz6vk0j8yk6i26-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=3451) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

mediagoblin/tests/test_auth.py::test_register_views
mediagoblin/tests/test_auth.py::test_authentication_views
mediagoblin/tests/test_pluginapi.py::test_hook_handle
mediagoblin/tests/test_workbench.py::TestWorkbench::test_joinpath
mediagoblin/tests/test_workbench.py::TestWorkbench::test_localized_file
  /nix/store/s1yyijwwm8yx8aqj3ncz6vk0j8yk6i26-python3.13-py-1.11.0/lib/python3.13/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=3443) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================= 2 failed, 184 passed, 211 warnings in 17.36s =================</pre>

python312Packages.celery-redbeat
<pre>Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 6, in <module>
    setuptools.setup(setup_requires=['pbr'], pbr=True)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py", line 114, in setup
    _install_setup_requires(attrs)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py", line 87, in _install_setup_requires
    _fetch_build_eggs(dist)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/__init__.py", line 92, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/dist.py", line 766, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/installer.py", line 54, in _fetch_build_eggs
    resolved_dists = [_fetch_build_egg_no_warn(dist, req) for req in needed_reqs]
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3y01d7x4zwji20fds8hikyipzfksb5jh-python3.12-setuptools-80.9.0/lib/python3.12/site-packages/setuptools/installer.py", line 123, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command '['/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/bin/python3.12', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmph27y922j', '--quiet', 'pbr']' returned non-zero exit status 1.</pre>

python312Packages.django-health-check
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 3.20.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/fchziciizl7dmxlh4xdzqhfp0giklq6y-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'flit_scm'

ERROR Backend 'flit_scm:buildapi' is not available.</pre>

python313Packages.celery-redbeat
<pre>  File "setup.py", line 6, in <module>
    setuptools.setup(setup_requires=['pbr'], pbr=True)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py", line 114, in setup
    _install_setup_requires(attrs)
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py", line 87, in _install_setup_requires
    _fetch_build_eggs(dist)
    ~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/__init__.py", line 92, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py", line 766, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/installer.py", line 54, in _fetch_build_eggs
    resolved_dists = [_fetch_build_egg_no_warn(dist, req) for req in needed_reqs]
                      ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/installer.py", line 123, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command '['/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/bin/python3.13', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpxfumohq5', '--quiet', 'pbr']' returned non-zero exit status 1.</pre>

python313Packages.django-health-check
<pre>Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 3.20.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'flit_scm'

ERROR Backend 'flit_scm:buildapi' is not available.</pre>
