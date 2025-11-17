From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.ffmpeg-progress-yield
Date: Mon, 17 Nov 2025 08:39:32 +0000
Message-ID: <462520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462520
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Simply attempting to build this package (`nix-build -A python313Packages.ffmpeg-progress-yield`) causes the failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/312821393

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
unpacking source archive /nix/store/yyvw0ip2zlv1bmjvfsm49v4m0ix2pm52-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/test.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/5wapciqcq3sqyq19apkxsdb0xl7jhw6b-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating ffmpeg_progress_yield.egg-info
writing ffmpeg_progress_yield.egg-info/PKG-INFO
writing dependency_links to ffmpeg_progress_yield.egg-info/dependency_links.txt
writing entry points to ffmpeg_progress_yield.egg-info/entry_points.txt
writing top-level names to ffmpeg_progress_yield.egg-info/top_level.txt
writing manifest file 'ffmpeg_progress_yield.egg-info/SOURCES.txt'
reading manifest file 'ffmpeg_progress_yield.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'ffmpeg_progress_yield.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/5wapciqcq3sqyq19apkxsdb0xl7jhw6b-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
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
creating build/lib/ffmpeg_progress_yield
copying ffmpeg_progress_yield/ffmpeg_progress_yield.py -> build/lib/ffmpeg_progress_yield
copying ffmpeg_progress_yield/__main__.py -> build/lib/ffmpeg_progress_yield
copying ffmpeg_progress_yield/__init__.py -> build/lib/ffmpeg_progress_yield
running egg_info
writing ffmpeg_progress_yield.egg-info/PKG-INFO
writing dependency_links to ffmpeg_progress_yield.egg-info/dependency_links.txt
writing entry points to ffmpeg_progress_yield.egg-info/entry_points.txt
writing top-level names to ffmpeg_progress_yield.egg-info/top_level.txt
reading manifest file 'ffmpeg_progress_yield.egg-info/SOURCES.txt'
adding license file 'LICENSE'
writing manifest file 'ffmpeg_progress_yield.egg-info/SOURCES.txt'
copying ffmpeg_progress_yield/py.typed -> build/lib/ffmpeg_progress_yield
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/ffmpeg_progress_yield
copying build/lib/ffmpeg_progress_yield/py.typed -> build/bdist.linux-x86_64/wheel/./ffmpeg_progress_yield
copying build/lib/ffmpeg_progress_yield/__init__.py -> build/bdist.linux-x86_64/wheel/./ffmpeg_progress_yield
copying build/lib/ffmpeg_progress_yield/__main__.py -> build/bdist.linux-x86_64/wheel/./ffmpeg_progress_yield
copying build/lib/ffmpeg_progress_yield/ffmpeg_progress_yield.py -> build/bdist.linux-x86_64/wheel/./ffmpeg_progress_yield
running install_egg_info
Copying ffmpeg_progress_yield.egg-info to build/bdist.linux-x86_64/wheel/./ffmpeg_progress_yield-1.0.2-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/ffmpeg_progress_yield-1.0.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-m8zec8d4/ffmpeg_progress_yield-1.0.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'ffmpeg_progress_yield/__init__.py'
adding 'ffmpeg_progress_yield/__main__.py'
adding 'ffmpeg_progress_yield/ffmpeg_progress_yield.py'
adding 'ffmpeg_progress_yield/py.typed'
adding 'ffmpeg_progress_yield-1.0.2.dist-info/licenses/LICENSE'
adding 'ffmpeg_progress_yield-1.0.2.dist-info/METADATA'
adding 'ffmpeg_progress_yield-1.0.2.dist-info/WHEEL'
adding 'ffmpeg_progress_yield-1.0.2.dist-info/entry_points.txt'
adding 'ffmpeg_progress_yield-1.0.2.dist-info/top_level.txt'
adding 'ffmpeg_progress_yield-1.0.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built ffmpeg_progress_yield-1.0.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ffmpeg_progress_yield-1.0.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed ffmpeg_progress_yield-1.0.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8pz7f2n4vfc7vdik1sfxfr4xp57cm9vh-python3.13-ffmpeg-progress-yield-1.0.2
checking for references to /build/ in /nix/store/8pz7f2n4vfc7vdik1sfxfr4xp57cm9vh-python3.13-ffmpeg-progress-yield-1.0.2...
patching script interpreter paths in /nix/store/8pz7f2n4vfc7vdik1sfxfr4xp57cm9vh-python3.13-ffmpeg-progress-yield-1.0.2
stripping (with command strip and flags -S -p) in  /nix/store/8pz7f2n4vfc7vdik1sfxfr4xp57cm9vh-python3.13-ffmpeg-progress-yield-1.0.2/lib /nix/store/8pz7f2n4vfc7vdik1sfxfr4xp57cm9vh-python3.13-ffmpeg-progress-yield-1.0.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/sqkfrpbj2r5if9hfwkv058bhxa0rcd7r-python3.13-ffmpeg-progress-yield-1.0.2-dist
checking for references to /build/ in /nix/store/sqkfrpbj2r5if9hfwkv058bhxa0rcd7r-python3.13-ffmpeg-progress-yield-1.0.2-dist...
patching script interpreter paths in /nix/store/sqkfrpbj2r5if9hfwkv058bhxa0rcd7r-python3.13-ffmpeg-progress-yield-1.0.2-dist
Rewriting #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 to #!/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9
wrapping `/nix/store/8pz7f2n4vfc7vdik1sfxfr4xp57cm9vh-python3.13-ffmpeg-progress-yield-1.0.2/bin/ffmpeg-progress-yield'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: ffmpeg_progress_yield
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest test/test.py
ERROR: '"function"' is not a valid asyncio_default_fixture_loop_scope. Valid scopes are: function, class, module, package, session.
```

### Additional context

Reproducible on Linux and macOS (which makes sense given the error looks like a typo)

### System metadata

fetching path input 'path:/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: aarch64-darwin
Additional system types: 
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0vn9444lszwlxrg98krrpyfdl4hgdzy6-lix-2.93.0/share`
 - nixpkgs: `/nix/store/yff8cp4mrjrf71i1g9llxqpip8a6sfyj-source`

### Notify maintainers

@prusnak 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462520
