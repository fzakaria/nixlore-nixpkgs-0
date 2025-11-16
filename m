From: "mystreamer" <mystreamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.confusable-homoglyphs
Date: Sun, 16 Nov 2025 09:47:44 +0000
Message-ID: <462176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462176
X-GitHub-Login: mystreamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build the package `nix-build -A python313Packages.confusable-homoglyphs`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313235555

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
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/szkc8hqkny71ff60rhj064x8dybwhvrf-confusable_homoglyphs-3.3.1.tar.gz
source root is confusable_homoglyphs-3.3.1
setting SOURCE_DATE_EPOCH to timestamp 1706609408 of file "confusable_homoglyphs-3.3.1/setup.cfg"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/build/confusable_homoglyphs-3.3.1/versioneer.py:583: SyntaxWarning: invalid escape sequence '\s'
  mo = re.search(r'=\s*"(.*)"', line)
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
writing confusable_homoglyphs.egg-info/PKG-INFO
writing dependency_links to confusable_homoglyphs.egg-info/dependency_links.txt
writing entry points to confusable_homoglyphs.egg-info/entry_points.txt
writing requirements to confusable_homoglyphs.egg-info/requires.txt
writing top-level names to confusable_homoglyphs.egg-info/top_level.txt
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/sdist.py:122: SetuptoolsDeprecationWarning: `build_py` command does not inherit from setuptools' `build_py`.
!!

        ********************************************************************************
        Custom 'build_py' does not implement 'get_data_files_without_manifest'.
        Please extend command classes from setuptools instead of distutils.

        See https://peps.python.org/pep-0632/ for details.
        ********************************************************************************

!!
  self._add_data_files(self._safe_data_files(build_py))
reading manifest file 'confusable_homoglyphs.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '__pycache__' found under directory '*'
warning: no previously-included files matching '*.py[co]' found under directory '*'
adding license file 'LICENSE'
adding license file 'AUTHORS.rst'
writing manifest file 'confusable_homoglyphs.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
The [wheel] section is deprecated. Use [bdist_wheel] instead.
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:135: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
!!

        ********************************************************************************
        With Python 2.7 end-of-life, support for building universal wheels
        (i.e., wheels that support both Python 2 and Python 3)
        is being obviated.
        Please discontinue using this option, or if you still need it,
        file an issue with pypa/setuptools describing your use case.

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.
        ********************************************************************************

!!
  self.finalize_options()
running build
running build_py
creating build/lib/confusable_homoglyphs
copying confusable_homoglyphs/_version.py -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/cli.py -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/utils.py -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/__init__.py -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/categories.py -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/confusables.py -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/categories.json -> build/lib/confusable_homoglyphs
copying confusable_homoglyphs/confusables.json -> build/lib/confusable_homoglyphs
UPDATING build/lib/confusable_homoglyphs/_version.py
set build/lib/confusable_homoglyphs/_version.py to '3.3.1'
installing to build/bdist.linux-aarch64/wheel
running install
running install_lib
creating build/bdist.linux-aarch64/wheel
creating build/bdist.linux-aarch64/wheel/confusable_homoglyphs
copying build/lib/confusable_homoglyphs/cli.py -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/confusables.py -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/__init__.py -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/confusables.json -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/categories.py -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/_version.py -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/categories.json -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
copying build/lib/confusable_homoglyphs/utils.py -> build/bdist.linux-aarch64/wheel/./confusable_homoglyphs
running install_egg_info
running egg_info
writing confusable_homoglyphs.egg-info/PKG-INFO
writing dependency_links to confusable_homoglyphs.egg-info/dependency_links.txt
writing entry points to confusable_homoglyphs.egg-info/entry_points.txt
writing requirements to confusable_homoglyphs.egg-info/requires.txt
writing top-level names to confusable_homoglyphs.egg-info/top_level.txt
/nix/store/r9qwcxk8wh5s7pcm86jqkdrdazvm64sy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/command/sdist.py:122: SetuptoolsDeprecationWarning: `build_py` command does not inherit from setuptools' `build_py`.
!!

        ********************************************************************************
        Custom 'build_py' does not implement 'get_data_files_without_manifest'.
        Please extend command classes from setuptools instead of distutils.

        See https://peps.python.org/pep-0632/ for details.
        ********************************************************************************

!!
  self._add_data_files(self._safe_data_files(build_py))
reading manifest file 'confusable_homoglyphs.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '__pycache__' found under directory '*'
warning: no previously-included files matching '*.py[co]' found under directory '*'
adding license file 'LICENSE'
adding license file 'AUTHORS.rst'
writing manifest file 'confusable_homoglyphs.egg-info/SOURCES.txt'
Copying confusable_homoglyphs.egg-info to build/bdist.linux-aarch64/wheel/./confusable_homoglyphs-3.3.1-py3.13.egg-info
running install_scripts
creating build/bdist.linux-aarch64/wheel/confusable_homoglyphs-3.3.1.dist-info/WHEEL
creating '/build/confusable_homoglyphs-3.3.1/dist/.tmp-6qzks26m/confusable_homoglyphs-3.3.1-py2.py3-none-any.whl' and adding 'build/bdist.linux-aarch64/wheel' to it
adding 'confusable_homoglyphs/__init__.py'
adding 'confusable_homoglyphs/_version.py'
adding 'confusable_homoglyphs/categories.json'
adding 'confusable_homoglyphs/categories.py'
adding 'confusable_homoglyphs/cli.py'
adding 'confusable_homoglyphs/confusables.json'
adding 'confusable_homoglyphs/confusables.py'
adding 'confusable_homoglyphs/utils.py'
adding 'confusable_homoglyphs-3.3.1.dist-info/licenses/AUTHORS.rst'
adding 'confusable_homoglyphs-3.3.1.dist-info/licenses/LICENSE'
adding 'confusable_homoglyphs-3.3.1.dist-info/METADATA'
adding 'confusable_homoglyphs-3.3.1.dist-info/WHEEL'
adding 'confusable_homoglyphs-3.3.1.dist-info/entry_points.txt'
adding 'confusable_homoglyphs-3.3.1.dist-info/top_level.txt'
adding 'confusable_homoglyphs-3.3.1.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built confusable_homoglyphs-3.3.1-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for confusable_homoglyphs-3.3.1-py2.py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed confusable_homoglyphs-3.3.1-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8im56grjhr3iinfgy40r6nv3q9j7zckq-python3.13-confusable-homoglyphs-3.3.1
checking for references to /build/ in /nix/store/8im56grjhr3iinfgy40r6nv3q9j7zckq-python3.13-confusable-homoglyphs-3.3.1...
patching script interpreter paths in /nix/store/8im56grjhr3iinfgy40r6nv3q9j7zckq-python3.13-confusable-homoglyphs-3.3.1
stripping (with command strip and flags -S -p) in  /nix/store/8im56grjhr3iinfgy40r6nv3q9j7zckq-python3.13-confusable-homoglyphs-3.3.1/lib /nix/store/8im56grjhr3iinfgy40r6nv3q9j7zckq-python3.13-confusable-homoglyphs-3.3.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6cmshg34ldrszdaswyf3xdsm7v216pd3-python3.13-confusable-homoglyphs-3.3.1-dist
checking for references to /build/ in /nix/store/6cmshg34ldrszdaswyf3xdsm7v216pd3-python3.13-confusable-homoglyphs-3.3.1-dist...
patching script interpreter paths in /nix/store/6cmshg34ldrszdaswyf3xdsm7v216pd3-python3.13-confusable-homoglyphs-3.3.1-dist
Rewriting #!/nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9/bin/python3.13 to #!/nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9
wrapping `/nix/store/8im56grjhr3iinfgy40r6nv3q9j7zckq-python3.13-confusable-homoglyphs-3.3.1/bin/confusable_homoglyphs'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: confusable_homoglyphs
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_generate_categories\)\ and\ not\ \(test_generate_confusables\)
============================= test session starts ==============================
platform linux -- Python 3.13.9, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/confusable_homoglyphs-3.3.1
collected 15 items / 2 deselected / 13 selected                                

tests/test_categories.py ....                                            [ 30%]
tests/test_cli.py ...FF                                                  [ 69%]
tests/test_confusables.py ....                                           [100%]

=================================== FAILURES ===================================
________________________ TestCheck.test_check_dangerous ________________________

self = <test_cli.TestCheck testMethod=test_check_dangerous>

    def test_check_dangerous(self):
        runner = click.testing.CliRunner()
        for s in [
            " ρττ a",
            "ρττ a",
        ]:
            res = runner.invoke(
                cli.cli,
                ["check", "-"],
                input=s,
            )
>           self.assertEqual(res.exit_code, 2)
E           AssertionError: 1 != 2

tests/test_cli.py:90: AssertionError
__________________________ TestCheck.test_check_safe ___________________________

self = <test_cli.TestCheck testMethod=test_check_safe>

    def test_check_safe(self):
        runner = click.testing.CliRunner()
        res = runner.invoke(
            cli.cli,
            ["check", "-"],
            input="This is safe"
        )
>       self.assertEqual(res.exit_code, 0)
E       AssertionError: 1 != 0

tests/test_cli.py:76: AssertionError
=========================== short test summary info ============================
FAILED tests/test_cli.py::TestCheck::test_check_dangerous - AssertionError: 1 != 2
FAILED tests/test_cli.py::TestCheck::test_check_safe - AssertionError: 1 != 0
================== 2 failed, 11 passed, 2 deselected in 0.18s ==================
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.55, NixOS, 25.11 (Xantusia), 25.11.20251112.91c9a64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462176
