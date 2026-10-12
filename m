From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.sqliteschema
Date: Mon, 12 Oct 2026 07:06:48 +0000
Message-ID: <573084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573084
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

use latest 26.11 staging

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/xzc3nlvx15j3hjbl99p0c83hjf0yfdrn-python3.14-sqliteschema-2.0.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/nml3wbxhmn15v3l44b9y3pf6749l1k90-python3.14-sqliteschema-2.0.1
         /nix/store/yqwscffdiah2p50a2kmsmrxpsl3ab70j-python3.14-sqliteschema-2.0.1-dist
       Last 143 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-metadata-check-hook.sh
       > Using pythonMetadataCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/fzxcdi8cciplyxf00dmakihpkm9ya401-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.0.1
       > Including all tracked files automatically
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > /nix/store/xl309n7wjk9xglsgm67x8zb759mmv93j-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
       > !!
       >
       >         ********************************************************************************
       >         Please consider removing the following classifiers in favor of a SPDX license expression:
       >
       >         License :: OSI Approved :: MIT License
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   self._finalize_license_expression()
       > running egg_info
       > creating sqliteschema.egg-info
       > writing sqliteschema.egg-info/PKG-INFO
       > writing dependency_links to sqliteschema.egg-info/dependency_links.txt
       > writing requirements to sqliteschema.egg-info/requires.txt
       > writing top-level names to sqliteschema.egg-info/top_level.txt
       > writing manifest file 'sqliteschema.egg-info/SOURCES.txt'
       > reading manifest file 'sqliteschema.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > warning: no previously-included files matching '__pycache__/*' found anywhere in distribution
       > warning: no previously-included files matching '*.pyc' found anywhere in distribution
       > adding license file 'LICENSE'
       > writing manifest file 'sqliteschema.egg-info/SOURCES.txt'
       > * Building wheel...
       > /nix/store/xl309n7wjk9xglsgm67x8zb759mmv93j-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
       > !!
       >
       >         ********************************************************************************
       >         Please consider removing the following classifiers in favor of a SPDX license expression:
       >
       >         License :: OSI Approved :: MIT License
       >
       >         See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
       >         ********************************************************************************
       >
       > !!
       >   self._finalize_license_expression()
       > running bdist_wheel
       > running build
       > running build_py
       > creating build/lib/sqliteschema
       > copying sqliteschema/__version__.py -> build/lib/sqliteschema
       > copying sqliteschema/_error.py -> build/lib/sqliteschema
       > copying sqliteschema/__main__.py -> build/lib/sqliteschema
       > copying sqliteschema/_schema.py -> build/lib/sqliteschema
       > copying sqliteschema/_const.py -> build/lib/sqliteschema
       > copying sqliteschema/__init__.py -> build/lib/sqliteschema
       > copying sqliteschema/_extractor.py -> build/lib/sqliteschema
       > creating build/lib/sqliteschema/_logger
       > copying sqliteschema/_logger/_logger.py -> build/lib/sqliteschema/_logger
       > copying sqliteschema/_logger/__init__.py -> build/lib/sqliteschema/_logger
       > copying sqliteschema/_logger/_null_logger.py -> build/lib/sqliteschema/_logger
       > running egg_info
       > writing sqliteschema.egg-info/PKG-INFO
       > writing dependency_links to sqliteschema.egg-info/dependency_links.txt
       > writing requirements to sqliteschema.egg-info/requires.txt
       > writing top-level names to sqliteschema.egg-info/top_level.txt
       > reading manifest file 'sqliteschema.egg-info/SOURCES.txt'
       > reading manifest template 'MANIFEST.in'
       > warning: no previously-included files matching '__pycache__/*' found anywhere in distribution
       > warning: no previously-included files matching '*.pyc' found anywhere in distribution
       > adding license file 'LICENSE'
       > writing manifest file 'sqliteschema.egg-info/SOURCES.txt'
       > copying sqliteschema/py.typed -> build/lib/sqliteschema
       > installing to build/bdist.linux-aarch64/wheel
       > running install
       > running install_lib
       > creating build/bdist.linux-aarch64/wheel
       > creating build/bdist.linux-aarch64/wheel/sqliteschema
       > copying build/lib/sqliteschema/__version__.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > copying build/lib/sqliteschema/_error.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > copying build/lib/sqliteschema/__main__.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > creating build/bdist.linux-aarch64/wheel/sqliteschema/_logger
       > copying build/lib/sqliteschema/_logger/_logger.py -> build/bdist.linux-aarch64/wheel/./sqliteschema/_logger
       > copying build/lib/sqliteschema/_logger/__init__.py -> build/bdist.linux-aarch64/wheel/./sqliteschema/_logger
       > copying build/lib/sqliteschema/_logger/_null_logger.py -> build/bdist.linux-aarch64/wheel/./sqliteschema/_logger
       > copying build/lib/sqliteschema/_schema.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > copying build/lib/sqliteschema/_const.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > copying build/lib/sqliteschema/__init__.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > copying build/lib/sqliteschema/_extractor.py -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > copying build/lib/sqliteschema/py.typed -> build/bdist.linux-aarch64/wheel/./sqliteschema
       > running install_egg_info
       > Copying sqliteschema.egg-info to build/bdist.linux-aarch64/wheel/./sqliteschema-2.0.1-py3.14.egg-info
       > running install_scripts
       > creating build/bdist.linux-aarch64/wheel/sqliteschema-2.0.1.dist-info/WHEEL
       > creating '/build/source/dist/.tmp-vjh12ksu/sqliteschema-2.0.1-py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
       > adding 'sqliteschema/__init__.py'
       > adding 'sqliteschema/__main__.py'
       > adding 'sqliteschema/__version__.py'
       > adding 'sqliteschema/_const.py'
       > adding 'sqliteschema/_error.py'
       > adding 'sqliteschema/_extractor.py'
       > adding 'sqliteschema/_schema.py'
       > adding 'sqliteschema/py.typed'
       > adding 'sqliteschema/_logger/__init__.py'
       > adding 'sqliteschema/_logger/_logger.py'
       > adding 'sqliteschema/_logger/_null_logger.py'
       > adding 'sqliteschema-2.0.1.dist-info/licenses/LICENSE'
       > adding 'sqliteschema-2.0.1.dist-info/METADATA'
       > adding 'sqliteschema-2.0.1.dist-info/WHEEL'
       > adding 'sqliteschema-2.0.1.dist-info/top_level.txt'
       > adding 'sqliteschema-2.0.1.dist-info/RECORD'
       > removing build/bdist.linux-aarch64/wheel
       > Successfully built sqliteschema-2.0.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sqliteschema-2.0.1-py3-none-any.whl
       >   - typepy<2,>=1.1.4 not satisfied by version 2.0.0
       For full logs, run:
         nix log /nix/store/xzc3nlvx15j3hjbl99p0c83hjf0yfdrn-python3.14-sqliteschema-2.0.1.drv
error: Cannot build '/nix/store/pvslhhkc6753mq27dmpdgcyb8bxi6zql-python3.14-SimpleSQLite-1.5.4.drv'.
```
### Additional context

_No response_

### System metadata

nix (Nix) 2.34.8

### Notify maintainers

@henrirosten

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573084
