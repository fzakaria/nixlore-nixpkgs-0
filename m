From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.firecrawl-py: Build failure
Date: Wed, 27 Aug 2025 09:51:10 +0000
Message-ID: <437466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437466
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I'm getting an error building `python3Packages.firecrawl-py` as a dependency of open-webui.

### Steps to reproduce

Add open-webui to the list of system packages and rebuild the system.

### Expected behaviour

python3Packages.firecrawl-py builds.

### Screenshots

_No response_

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4d7ws56ipykj9zzfkn1v5lc7av7gi4wv-source
source root is source/apps/python-sdk
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/apps/python-sdk/tests/test_change_tracking.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsWarning: `install_requires` overwritten in `pyproject.toml` (dependencies)
  corresp(dist, value, root_dir)
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating firecrawl_py.egg-info
writing firecrawl_py.egg-info/PKG-INFO
writing dependency_links to firecrawl_py.egg-info/dependency_links.txt
writing requirements to firecrawl_py.egg-info/requires.txt
writing top-level names to firecrawl_py.egg-info/top_level.txt
writing manifest file 'firecrawl_py.egg-info/SOURCES.txt'
reading manifest file 'firecrawl_py.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'firecrawl_py.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsWarning: `install_requires` overwritten in `pyproject.toml` (dependencies)
  corresp(dist, value, root_dir)
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/firecrawl
copying firecrawl/__init__.py -> build/lib/firecrawl
copying firecrawl/firecrawl.py -> build/lib/firecrawl
creating build/lib/tests
copying tests/test_change_tracking.py -> build/lib/tests
creating build/lib/firecrawl/__tests__/e2e_withAuth
copying firecrawl/__tests__/e2e_withAuth/__init__.py -> build/lib/firecrawl/__tests__/e2e_withAuth
copying firecrawl/__tests__/e2e_withAuth/test.py -> build/lib/firecrawl/__tests__/e2e_withAuth
creating build/lib/firecrawl/__tests__/v1/e2e_withAuth
copying firecrawl/__tests__/v1/e2e_withAuth/__init__.py -> build/lib/firecrawl/__tests__/v1/e2e_withAuth
copying firecrawl/__tests__/v1/e2e_withAuth/test.py -> build/lib/firecrawl/__tests__/v1/e2e_withAuth
running egg_info
writing firecrawl_py.egg-info/PKG-INFO
writing dependency_links to firecrawl_py.egg-info/dependency_links.txt
writing requirements to firecrawl_py.egg-info/requires.txt
writing top-level names to firecrawl_py.egg-info/top_level.txt
reading manifest file 'firecrawl_py.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'firecrawl_py.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/firecrawl
copying build/lib/firecrawl/__init__.py -> build/bdist.linux-x86_64/wheel/./firecrawl
copying build/lib/firecrawl/firecrawl.py -> build/bdist.linux-x86_64/wheel/./firecrawl
creating build/bdist.linux-x86_64/wheel/firecrawl/__tests__
creating build/bdist.linux-x86_64/wheel/firecrawl/__tests__/e2e_withAuth
copying build/lib/firecrawl/__tests__/e2e_withAuth/__init__.py -> build/bdist.linux-x86_64/wheel/./firecrawl/__tests__/e2e_withAuth
copying build/lib/firecrawl/__tests__/e2e_withAuth/test.py -> build/bdist.linux-x86_64/wheel/./firecrawl/__tests__/e2e_withAuth
creating build/bdist.linux-x86_64/wheel/firecrawl/__tests__/v1
creating build/bdist.linux-x86_64/wheel/firecrawl/__tests__/v1/e2e_withAuth
copying build/lib/firecrawl/__tests__/v1/e2e_withAuth/__init__.py -> build/bdist.linux-x86_64/wheel/./firecrawl/__tests__/v1/e2e_withAuth
copying build/lib/firecrawl/__tests__/v1/e2e_withAuth/test.py -> build/bdist.linux-x86_64/wheel/./firecrawl/__tests__/v1/e2e_withAuth
creating build/bdist.linux-x86_64/wheel/tests
copying build/lib/tests/test_change_tracking.py -> build/bdist.linux-x86_64/wheel/./tests
running install_egg_info
Copying firecrawl_py.egg-info to build/bdist.linux-x86_64/wheel/./firecrawl_py-2.16.1-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/firecrawl_py-2.16.1.dist-info/WHEEL
creating '/build/source/apps/python-sdk/dist/.tmp-rcct_8ra/firecrawl_py-2.16.1-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'firecrawl/__init__.py'
adding 'firecrawl/firecrawl.py'
adding 'firecrawl/__tests__/e2e_withAuth/__init__.py'
adding 'firecrawl/__tests__/e2e_withAuth/test.py'
adding 'firecrawl/__tests__/v1/e2e_withAuth/__init__.py'
adding 'firecrawl/__tests__/v1/e2e_withAuth/test.py'
adding 'firecrawl_py-2.16.1.dist-info/licenses/LICENSE'
adding 'tests/test_change_tracking.py'
adding 'firecrawl_py-2.16.1.dist-info/METADATA'
adding 'firecrawl_py-2.16.1.dist-info/WHEEL'
adding 'firecrawl_py-2.16.1.dist-info/top_level.txt'
adding 'firecrawl_py-2.16.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built firecrawl_py-2.16.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for firecrawl_py-2.16.1-py3-none-any.whl
  - aiohttp not installed
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250820.9cb344e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/8han14lkbind4nx63hqq3i2sv6fbqiy5-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/437466
