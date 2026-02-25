From: "PygmySurfer" <PygmySurfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gimme-aws-creds
Date: Wed, 25 Feb 2026 15:22:28 +0000
Message-ID: <494067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494067
X-GitHub-Login: PygmySurfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`sudo darwin-rebuild switch --flake .#hostName`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322570803

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/83n30c07lqaj09281g9z1sn9q9xaksx2-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/user_interface_mock.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:135: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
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
creating build/lib/gimme_aws_creds
copying gimme_aws_creds/dummy_webauthn.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/config.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/okta_identity_engine.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/ui.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/__init__.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/okta_classic.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/aws.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/duo_universal.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/webauthn.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/default.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/common.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/errors.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/u2f.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/main.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/duo.py -> build/lib/gimme_aws_creds
copying gimme_aws_creds/registered_authenticators.py -> build/lib/gimme_aws_creds
running build_scripts
creating build/scripts-3.13
copying and adjusting bin/gimme-aws-creds -> build/scripts-3.13
copying bin/gimme-aws-creds.cmd -> build/scripts-3.13
copying bin/gimme-aws-creds-autocomplete.sh -> build/scripts-3.13
changing mode of build/scripts-3.13/gimme-aws-creds from 644 to 755
changing mode of build/scripts-3.13/gimme-aws-creds.cmd from 644 to 755
changing mode of build/scripts-3.13/gimme-aws-creds-autocomplete.sh from 644 to 755
/nix/store/zrm7dnnhidq7d9rh9n60xmrf8i4z11x8-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/cmd.py:90: SetuptoolsDeprecationWarning: setup.py install is deprecated.
!!

        ********************************************************************************
        Please avoid running ``setup.py`` directly.
        Instead, use pypa/build, pypa/installer or other
        standards-based tools.

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://blog.ganssle.io/articles/2021/10/setup-py-deprecated.html for details.
        ********************************************************************************

!!
  self.initialize_options()
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds
copying build/lib/gimme_aws_creds/dummy_webauthn.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/config.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/okta_identity_engine.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/ui.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/okta_classic.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/aws.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/duo_universal.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/webauthn.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/default.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/common.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/errors.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/u2f.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/main.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/duo.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
copying build/lib/gimme_aws_creds/registered_authenticators.py -> build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds
running install_egg_info
running egg_info
creating gimme_aws_creds.egg-info
writing gimme_aws_creds.egg-info/PKG-INFO
writing dependency_links to gimme_aws_creds.egg-info/dependency_links.txt
writing requirements to gimme_aws_creds.egg-info/requires.txt
writing top-level names to gimme_aws_creds.egg-info/top_level.txt
writing manifest file 'gimme_aws_creds.egg-info/SOURCES.txt'
reading manifest file 'gimme_aws_creds.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'LICENSE.txt'
adding license file 'LICENSE'
adding license file 'NOTICE'
writing manifest file 'gimme_aws_creds.egg-info/SOURCES.txt'
Copying gimme_aws_creds.egg-info to build/bdist.macosx-14.0-arm64/wheel/./gimme_aws_creds-2.8.2-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts
copying build/scripts-3.13/gimme-aws-creds -> build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts
copying build/scripts-3.13/gimme-aws-creds-autocomplete.sh -> build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts
copying build/scripts-3.13/gimme-aws-creds.cmd -> build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts
changing mode of build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts/gimme-aws-creds to 755
changing mode of build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts/gimme-aws-creds-autocomplete.sh to 755
changing mode of build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.data/scripts/gimme-aws-creds.cmd to 755
creating build/bdist.macosx-14.0-arm64/wheel/gimme_aws_creds-2.8.2.dist-info/WHEEL
creating 'dist/gimme_aws_creds-2.8.2-py2.py3-none-any.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
adding 'gimme_aws_creds/__init__.py'
adding 'gimme_aws_creds/aws.py'
adding 'gimme_aws_creds/common.py'
adding 'gimme_aws_creds/config.py'
adding 'gimme_aws_creds/default.py'
adding 'gimme_aws_creds/dummy_webauthn.py'
adding 'gimme_aws_creds/duo.py'
adding 'gimme_aws_creds/duo_universal.py'
adding 'gimme_aws_creds/errors.py'
adding 'gimme_aws_creds/main.py'
adding 'gimme_aws_creds/okta_classic.py'
adding 'gimme_aws_creds/okta_identity_engine.py'
adding 'gimme_aws_creds/registered_authenticators.py'
adding 'gimme_aws_creds/u2f.py'
adding 'gimme_aws_creds/ui.py'
adding 'gimme_aws_creds/webauthn.py'
adding 'gimme_aws_creds-2.8.2.data/scripts/gimme-aws-creds'
adding 'gimme_aws_creds-2.8.2.data/scripts/gimme-aws-creds-autocomplete.sh'
adding 'gimme_aws_creds-2.8.2.data/scripts/gimme-aws-creds.cmd'
adding 'gimme_aws_creds-2.8.2.dist-info/licenses/LICENSE'
adding 'gimme_aws_creds-2.8.2.dist-info/licenses/NOTICE'
adding 'gimme_aws_creds-2.8.2.dist-info/METADATA'
adding 'gimme_aws_creds-2.8.2.dist-info/WHEEL'
adding 'gimme_aws_creds-2.8.2.dist-info/top_level.txt'
adding 'gimme_aws_creds-2.8.2.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
/nix/var/nix/builds/nix-80043-1313577585/source/dist /nix/var/nix/builds/nix-80043-1313577585/source
Unpacking to: unpacked/gimme_aws_creds-2.8.2...OK
Repacking wheel as ./gimme_aws_creds-2.8.2-py2.py3-none-any.whl...OK
/nix/var/nix/builds/nix-80043-1313577585/source
Finished executing setuptoolsBuildPhase
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed gimme_aws_creds-2.8.2-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-80043-1313577585/ in /nix/store/b6nj6cmz8gvrmr2jmz1cvz1y6plw0ck8-gimme-aws-creds-2.8.2...
patching script interpreter paths in /nix/store/b6nj6cmz8gvrmr2jmz1cvz1y6plw0ck8-gimme-aws-creds-2.8.2
stripping (with command strip and flags -S) in  /nix/store/b6nj6cmz8gvrmr2jmz1cvz1y6plw0ck8-gimme-aws-creds-2.8.2/lib /nix/store/b6nj6cmz8gvrmr2jmz1cvz1y6plw0ck8-gimme-aws-creds-2.8.2/bin
checking for references to /nix/var/nix/builds/nix-80043-1313577585/ in /nix/store/n73sfyja3zckdnsvdk1v8bbl5934x7fh-gimme-aws-creds-2.8.2-dist...
patching script interpreter paths in /nix/store/n73sfyja3zckdnsvdk1v8bbl5934x7fh-gimme-aws-creds-2.8.2-dist
Rewriting #!/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3.13 to #!/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12
wrapping `/nix/store/b6nj6cmz8gvrmr2jmz1cvz1y6plw0ck8-gimme-aws-creds-2.8.2/bin/gimme-aws-creds'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: gimme_aws_creds
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_build_factor_name_webauthn_registered\)
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.13.12, pytest-9.0.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-80043-1313577585/source
configfile: pyproject.toml
[1mcollecting ... [0m[1m
collecting 13 items / 1 error                                                  [0m[1m
collected 50 items / 1 error / 1 deselected / 49 selected                      [0m

==================================== ERRORS ====================================
[31m[1m_____________________ ERROR collecting tests/test_main.py ______________________[0m
[31mImportError while importing test module '/nix/var/nix/builds/nix-80043-1313577585/source/tests/test_main.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/test_main.py:6: in <module>
    from gimme_aws_creds.main import GimmeAWSCreds
gimme_aws_creds/main.py:27: in <module>
    from okta.api_client import APIClient
E   ImportError: cannot import name 'APIClient' from 'okta.api_client' (/nix/store/zbrhcjfr228l2xj49kbbjvwmiaz7qng1-python3.13-okta-3.1.0/lib/python3.13/site-packages/okta/api_client.py)[0m
[36m[1m=========================== short test summary info ============================[0m
[31mERROR[0m tests/test_main.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
[31m======================== [33m1 deselected[0m, [31m[1m1 error[0m[31m in 3.49s[0m[31m ========================[0m
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ibkqqv0s59z3yalkc3y1gw4aiscwhxkp-source`

### Notify maintainers

@jbgosselin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494067
