From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.pkgs.check-manifest
Date: Thu, 03 Sep 2026 16:00:33 +0000
Message-ID: <559564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559564
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-build --attr pkgs.python3.pkgs.check-manifest`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342396341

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
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/xayx4hn385q6prz0kkasvn6n9bha2hyf-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/58c366zzhg1mpah9zm8khpqy0cl3c4k8-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating check_manifest.egg-info
writing check_manifest.egg-info/PKG-INFO
writing dependency_links to check_manifest.egg-info/dependency_links.txt
writing entry points to check_manifest.egg-info/entry_points.txt
writing requirements to check_manifest.egg-info/requires.txt
writing top-level names to check_manifest.egg-info/top_level.txt
writing manifest file 'check_manifest.egg-info/SOURCES.txt'
reading manifest file 'check_manifest.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'appveyor.yml'
adding license file 'LICENSE.rst'
writing manifest file 'check_manifest.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/58c366zzhg1mpah9zm8khpqy0cl3c4k8-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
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
creating build/lib
copying check_manifest.py -> build/lib
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib/check_manifest.py -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing check_manifest.egg-info/PKG-INFO
writing dependency_links to check_manifest.egg-info/dependency_links.txt
writing entry points to check_manifest.egg-info/entry_points.txt
writing requirements to check_manifest.egg-info/requires.txt
writing top-level names to check_manifest.egg-info/top_level.txt
reading manifest file 'check_manifest.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'appveyor.yml'
adding license file 'LICENSE.rst'
writing manifest file 'check_manifest.egg-info/SOURCES.txt'
Copying check_manifest.egg-info to build/bdist.linux-x86_64/wheel/./check_manifest-0.51-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/check_manifest-0.51.dist-info/WHEEL
creating '/build/source/dist/.tmp-furgh2cy/check_manifest-0.51-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'check_manifest.py'
adding 'check_manifest-0.51.dist-info/licenses/LICENSE.rst'
adding 'check_manifest-0.51.dist-info/METADATA'
adding 'check_manifest-0.51.dist-info/WHEEL'
adding 'check_manifest-0.51.dist-info/entry_points.txt'
adding 'check_manifest-0.51.dist-info/top_level.txt'
adding 'check_manifest-0.51.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mcheck_manifest-0.51-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for check_manifest-0.51-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed check_manifest-0.51-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/qhhy8jsd1a5gagljznpnf4zdvyaf8wma-python3.14-check-manifest-0.51
checking for references to /build/ in /nix/store/qhhy8jsd1a5gagljznpnf4zdvyaf8wma-python3.14-check-manifest-0.51...
patching script interpreter paths in /nix/store/qhhy8jsd1a5gagljznpnf4zdvyaf8wma-python3.14-check-manifest-0.51
stripping (with command strip and flags -S -p) in /nix/store/qhhy8jsd1a5gagljznpnf4zdvyaf8wma-python3.14-check-manifest-0.51/lib /nix/store/qhhy8jsd1a5gagljznpnf4zdvyaf8wma-python3.14-check-manifest-0.51/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2kmg063a0ldl35jmda4fs4nqsnn3g27k-python3.14-check-manifest-0.51-dist
checking for references to /build/ in /nix/store/2kmg063a0ldl35jmda4fs4nqsnn3g27k-python3.14-check-manifest-0.51-dist...
patching script interpreter paths in /nix/store/2kmg063a0ldl35jmda4fs4nqsnn3g27k-python3.14-check-manifest-0.51-dist
Rewriting #!/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14 to #!/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7
wrapping `/nix/store/qhhy8jsd1a5gagljznpnf4zdvyaf8wma-python3.14-check-manifest-0.51/bin/check-manifest'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: check_manifest
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_build_sdist_pep517_isolated\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: setup.cfg
collected 149 items / 1 deselected / 148 selected                              [0m

check_manifest.py [32m.[0m[32m                                                      [  0%][0m
tests.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[32m.[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 43%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 91%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                             [100%][0m

=================================== FAILURES ===================================
[31m[1m_____________________ Tests.test_get_ignore_from_manifest ______________________[0m

self = <tests.Tests testMethod=test_get_ignore_from_manifest>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_get_ignore_from_manifest[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mfrom[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m [39;49;00m[94mimport[39;49;00m IgnoreList, _get_ignore_from_manifest[90m[39;49;00m
        filename = os.path.join([96mself[39;49;00m.make_temp_dir(), [33m'[39;49;00m[33mMANIFEST.in[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        [96mself[39;49;00m.create_file(filename, textwrap.dedent([33m'''[39;49;00m[33m[39;49;00m
    [33m       exclude [39;49;00m[33m\\[39;49;00m[33m[39;49;00m
    [33m          # yes, this is allowed![39;49;00m[33m[39;49;00m
    [33m          test.dat[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33m       # https://github.com/mgedmin/check-manifest/issues/66[39;49;00m[33m[39;49;00m
    [33m       # docs/ folder[39;49;00m[33m[39;49;00m
    [33m    [39;49;00m[33m'''[39;49;00m))[90m[39;49;00m
        ui = MockUI()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(_get_ignore_from_manifest(filename, ui),[90m[39;49;00m
                         IgnoreList().exclude([33m'[39;49;00m[33mtest.dat[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object at 0x7ffff4e586e0>]) != Ignor[19 chars]command.egg_info._NormalizedMatcher object at 0x7ffff51a5090>])[0m

[1m[31mtests.py[0m:562: AssertionError
[31m[1m__________________ Tests.test_get_ignore_from_manifest_lines ___________________[0m

self = <tests.Tests testMethod=test_get_ignore_from_manifest_lines>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_get_ignore_from_manifest_lines[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mfrom[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m [39;49;00m[94mimport[39;49;00m IgnoreList, _get_ignore_from_manifest_lines[90m[39;49;00m
        parse = partial(_get_ignore_from_manifest_lines, ui=[96mself[39;49;00m.ui)[90m[39;49;00m
        [96mself[39;49;00m.assertEqual(parse([]),[90m[39;49;00m
                         IgnoreList())[90m[39;49;00m
        [96mself[39;49;00m.assertEqual(parse([[33m'[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33m [39;49;00m[33m'[39;49;00m]),[90m[39;49;00m
                         IgnoreList())[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(parse([[33m'[39;49;00m[33mexclude *.cfg[39;49;00m[33m'[39;49;00m]),[90m[39;49;00m
                         IgnoreList().exclude([33m'[39;49;00m[33m*.cfg[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object at 0x7ffff51a42d0>]) != Ignor[19 chars]command.egg_info._NormalizedMatcher object at 0x7ffff4f17230>])[0m

[1m[31mtests.py[0m:489: AssertionError
[31m[1m_________________ Tests.test_get_ignore_from_manifest_warnings _________________[0m

self = <tests.Tests testMethod=test_get_ignore_from_manifest_warnings>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_get_ignore_from_manifest_warnings[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mfrom[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m [39;49;00m[94mimport[39;49;00m IgnoreList, _get_ignore_from_manifest[90m[39;49;00m
        filename = os.path.join([96mself[39;49;00m.make_temp_dir(), [33m'[39;49;00m[33mMANIFEST.in[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        [96mself[39;49;00m.create_file(filename, textwrap.dedent([33m'''[39;49;00m[33m[39;49;00m
    [33m       # this is bad: a file should not end with a backslash[39;49;00m[33m[39;49;00m
    [33m       exclude test.dat [39;49;00m[33m\\[39;49;00m[33m[39;49;00m
    [33m    [39;49;00m[33m'''[39;49;00m))[90m[39;49;00m
        ui = MockUI()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(_get_ignore_from_manifest(filename, ui),[90m[39;49;00m
                         IgnoreList().exclude([33m'[39;49;00m[33mtest.dat[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object at 0x7ffff4f17950>]) != Ignor[19 chars]command.egg_info._NormalizedMatcher object at 0x7ffff5805910>])[0m

[1m[31mtests.py[0m:574: AssertionError
[31m[1m_________________ TestConfiguration.test_read_config_no_config _________________[0m

self = <tests.TestConfiguration testMethod=test_read_config_no_config>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_config_no_config[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, check_manifest.IgnoreList.default())[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[70 chars]ff4e78f50>, <setuptools.command.egg_info._Norm[1011 chars]f0>]) != Ignor[70 chars]ff4e798b0>, <setuptools.command.egg_info._Norm[1011 chars]80>])[0m

[1m[31mtests.py[0m:665: AssertionError
[31m[1m_____________________ TestConfiguration.test_read_manifest _____________________[0m

self = <tests.TestConfiguration testMethod=test_read_manifest>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_manifest[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mfrom[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m [39;49;00m[94mimport[39;49;00m IgnoreList[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33mMANIFEST.in[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33mexclude *.gif[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
            f.write([33m'[39;49;00m[33mglobal-exclude *.png[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore = check_manifest.read_manifest([96mself[39;49;00m.ui)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, IgnoreList().exclude([33m'[39;49;00m[33m*.gif[39;49;00m[33m'[39;49;00m).global_exclude([33m'[39;49;00m[33m*.png[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e276b0>, <setuptools.command.egg_info._Norma[35 chars]40>]) != Ignor[71 chars]f4e27700>, <setuptools.command.egg_info._Norma[35 chars]e0>])[0m

[1m[31mtests.py[0m:761: AssertionError
[31m[1m__________ TestConfiguration.test_read_pyproject_config_extra_ignores __________[0m

self = <tests.TestConfiguration testMethod=test_read_pyproject_config_extra_ignores>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_pyproject_config_extra_ignores[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33mpyproject.toml[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[tool.check-manifest][39;49;00m[33m\n[39;49;00m[33mignore = [[39;49;00m[33m"[39;49;00m[33mfoo[39;49;00m[33m"[39;49;00m[33m, [39;49;00m[33m"[39;49;00m[33mbar*[39;49;00m[33m"[39;49;00m[33m][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
        expected = check_manifest.IgnoreList.default().global_exclude([33m'[39;49;00m[33mfoo[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mbar*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, expected)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e7a300>, <setuptools.command.egg_info._Norma[1160 chars]40>]) != Ignor[71 chars]f4e7a850>, <setuptools.command.egg_info._Norma[1160 chars]30>])[0m

[1m[31mtests.py[0m:709: AssertionError
[31m[1m________ TestConfiguration.test_read_pyproject_config_ignore_bad_ideas _________[0m

self = <tests.TestConfiguration testMethod=test_read_pyproject_config_ignore_bad_ideas>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_pyproject_config_ignore_bad_ideas[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33mpyproject.toml[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[tool.check-manifest][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m[90m[39;49;00m
                    [33m'[39;49;00m[33mignore-bad-ideas = [[39;49;00m[33m"[39;49;00m[33mfoo[39;49;00m[33m"[39;49;00m[33m, [39;49;00m[33m"[39;49;00m[33mbar*[39;49;00m[33m"[39;49;00m[33m][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
        expected = check_manifest.IgnoreList().global_exclude([33m'[39;49;00m[33mfoo[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mbar*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore_bad_ideas, expected)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e7b480>, <setuptools.command.egg_info._Norma[35 chars]b0>]) != Ignor[71 chars]f4e7b660>, <setuptools.command.egg_info._Norma[35 chars]50>])[0m

[1m[31mtests.py[0m:747: AssertionError
[31m[1m____________ TestConfiguration.test_read_pyproject_config_no_option ____________[0m

self = <tests.TestConfiguration testMethod=test_read_pyproject_config_no_option>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_pyproject_config_no_option[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33mpyproject.toml[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[tool.check-manifest][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, check_manifest.IgnoreList.default())[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e7b930>, <setuptools.command.egg_info._Norma[1010 chars]80>]) != Ignor[71 chars]f4e7bf20>, <setuptools.command.egg_info._Norma[1010 chars]50>])[0m

[1m[31mtests.py[0m:693: AssertionError
[31m[1m___________ TestConfiguration.test_read_pyproject_config_no_section ____________[0m

self = <tests.TestConfiguration testMethod=test_read_pyproject_config_no_section>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_pyproject_config_no_section[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33mpyproject.toml[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[tool.pep8][39;49;00m[33m\n[39;49;00m[33mignore = [][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, check_manifest.IgnoreList.default())[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[69 chars]fff4e27de0>, <setuptools.command.egg_info._Nor[1012 chars]80>]) != Ignor[69 chars]fff4ec0dc0>, <setuptools.command.egg_info._Nor[1012 chars]90>])[0m

[1m[31mtests.py[0m:679: AssertionError
[31m[1m________ TestConfiguration.test_read_pyproject_config_override_ignores _________[0m

self = <tests.TestConfiguration testMethod=test_read_pyproject_config_override_ignores>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_pyproject_config_override_ignores[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33mpyproject.toml[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[tool.check-manifest][39;49;00m[33m\n[39;49;00m[33mignore = [[39;49;00m[33m"[39;49;00m[33mfoo[39;49;00m[33m"[39;49;00m[33m, [39;49;00m[33m"[39;49;00m[33mbar[39;49;00m[33m"[39;49;00m[33m][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
            f.write([33m'[39;49;00m[33mignore-default-rules = true[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
        expected = check_manifest.IgnoreList().global_exclude([33m'[39;49;00m[33mfoo[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mbar[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, expected)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4ec1810>, <setuptools.command.egg_info._Norma[35 chars]90>]) != Ignor[71 chars]f4ec1bd0>, <setuptools.command.egg_info._Norma[35 chars]b0>])[0m

[1m[31mtests.py[0m:727: AssertionError
[31m[1m____________ TestConfiguration.test_read_setup_config_extra_ignores ____________[0m

self = <tests.TestConfiguration testMethod=test_read_setup_config_extra_ignores>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_setup_config_extra_ignores[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33msetup.cfg[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[check-manifest][39;49;00m[33m\n[39;49;00m[33mignore = foo[39;49;00m[33m\n[39;49;00m[33m  bar*[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
        expected = check_manifest.IgnoreList.default().global_exclude([33m'[39;49;00m[33mfoo[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mbar*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, expected)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[70 chars]ff4ec2b20>, <setuptools.command.egg_info._Norm[1161 chars]c0>]) != Ignor[70 chars]ff4ec1c70>, <setuptools.command.egg_info._Norm[1161 chars]e0>])[0m

[1m[31mtests.py[0m:701: AssertionError
[31m[1m__________ TestConfiguration.test_read_setup_config_ignore_bad_ideas ___________[0m

self = <tests.TestConfiguration testMethod=test_read_setup_config_ignore_bad_ideas>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_setup_config_ignore_bad_ideas[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33msetup.cfg[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[check-manifest][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m[90m[39;49;00m
                    [33m'[39;49;00m[33mignore-bad-ideas = [39;49;00m[33m\n[39;49;00m[33m'[39;49;00m[90m[39;49;00m
                    [33m'[39;49;00m[33m  foo[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m[90m[39;49;00m
                    [33m'[39;49;00m[33m  bar*[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
        expected = check_manifest.IgnoreList().global_exclude([33m'[39;49;00m[33mfoo[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mbar*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore_bad_ideas, expected)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4ec3520>, <setuptools.command.egg_info._Norma[35 chars]50>]) != Ignor[71 chars]f4ec37a0>, <setuptools.command.egg_info._Norma[35 chars]40>])[0m

[1m[31mtests.py[0m:738: AssertionError
[31m[1m______________ TestConfiguration.test_read_setup_config_no_option ______________[0m

self = <tests.TestConfiguration testMethod=test_read_setup_config_no_option>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_setup_config_no_option[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33msetup.cfg[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[check-manifest][39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, check_manifest.IgnoreList.default())[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[70 chars]ff4ec3a20>, <setuptools.command.egg_info._Norm[1011 chars]d0>]) != Ignor[70 chars]ff4ec0370>, <setuptools.command.egg_info._Norm[1011 chars]10>])[0m

[1m[31mtests.py[0m:686: AssertionError
[31m[1m_____________ TestConfiguration.test_read_setup_config_no_section ______________[0m

self = <tests.TestConfiguration testMethod=test_read_setup_config_no_section>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_setup_config_no_section[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33msetup.cfg[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[pep8][39;49;00m[33m\n[39;49;00m[33mignore =[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, check_manifest.IgnoreList.default())[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[70 chars]ff4e91950>, <setuptools.command.egg_info._Norm[1011 chars]f0>]) != Ignor[70 chars]ff4e93390>, <setuptools.command.egg_info._Norm[1011 chars]20>])[0m

[1m[31mtests.py[0m:672: AssertionError
[31m[1m__________ TestConfiguration.test_read_setup_config_override_ignores ___________[0m

self = <tests.TestConfiguration testMethod=test_read_setup_config_override_ignores>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read_setup_config_override_ignores[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        [94mwith[39;49;00m [96mopen[39;49;00m([33m'[39;49;00m[33msetup.cfg[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mw[39;49;00m[33m'[39;49;00m) [94mas[39;49;00m f:[90m[39;49;00m
            f.write([33m'[39;49;00m[33m[check-manifest][39;49;00m[33m\n[39;49;00m[33mignore = foo[39;49;00m[33m\n[39;49;00m[33m\n[39;49;00m[33m  bar[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
            f.write([33m'[39;49;00m[33mignore-default-rules = yes[39;49;00m[33m\n[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        ignore, ignore_bad_ideas = check_manifest.read_config()[90m[39;49;00m
        expected = check_manifest.IgnoreList().global_exclude([33m'[39;49;00m[33mfoo[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mbar[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual(ignore, expected)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e93a70>, <setuptools.command.egg_info._Norma[35 chars]b0>]) != Ignor[71 chars]f4e93cf0>, <setuptools.command.egg_info._Norma[35 chars]e0>])[0m

[1m[31mtests.py[0m:718: AssertionError
[31m[1m_______________________ TestMain.test_extra_ignore_args ________________________[0m

self = <tests.TestMain testMethod=test_extra_ignore_args>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_extra_ignore_args[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        sys.argv.append([33m'[39;49;00m[33m--ignore=x,y,z*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        check_manifest.main()[90m[39;49;00m
        ignore = check_manifest.IgnoreList().global_exclude([33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33my[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mz*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual([96mself[39;49;00m._check_manifest.call_args.kwargs[[33m'[39;49;00m[33mextra_ignore[39;49;00m[33m'[39;49;00m],[90m[39;49;00m
                         ignore)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e90be0>, <setuptools.command.egg_info._Norma[110 chars]20>]) != Ignor[71 chars]f4e90e60>, <setuptools.command.egg_info._Norma[110 chars]a0>])[0m

[1m[31mtests.py[0m:810: AssertionError
[31m[1m_____________________ TestMain.test_ignore_bad_ideas_args ______________________[0m

self = <tests.TestMain testMethod=test_ignore_bad_ideas_args>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_ignore_bad_ideas_args[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [94mimport[39;49;00m[90m [39;49;00m[04m[96mcheck_manifest[39;49;00m[90m[39;49;00m
        sys.argv.append([33m'[39;49;00m[33m--ignore-bad-ideas=x,y,z*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
        check_manifest.main()[90m[39;49;00m
        ignore = check_manifest.IgnoreList().global_exclude([33m'[39;49;00m[33mx[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33my[39;49;00m[33m'[39;49;00m, [33m'[39;49;00m[33mz*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
>       [96mself[39;49;00m.assertEqual([96mself[39;49;00m._check_manifest.call_args.kwargs[[33m'[39;49;00m[33mextra_ignore_bad_ideas[39;49;00m[33m'[39;49;00m],[90m[39;49;00m
                         ignore)[90m[39;49;00m
[1m[31mE       AssertionError: Ignor[71 chars]f4e91360>, <setuptools.command.egg_info._Norma[110 chars]00>]) != Ignor[71 chars]f4e91590>, <setuptools.command.egg_info._Norma[110 chars]30>])[0m

[1m[31mtests.py[0m:818: AssertionError
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tests.py::[1mTests::test_get_ignore_from_manifest[0m - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
[31mFAILED[0m tests.py::[1mTests::test_get_ignore_from_manifest_lines[0m - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
[31mFAILED[0m tests.py::[1mTests::test_get_ignore_from_manifest_warnings[0m - AssertionError: Ignor[19 chars]command.egg_info._NormalizedMatcher object a...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_config_no_config[0m - AssertionError: Ignor[70 chars]ff4e78f50>, <setuptools.command.egg_info._No...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_manifest[0m - AssertionError: Ignor[71 chars]f4e276b0>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_pyproject_config_extra_ignores[0m - AssertionError: Ignor[71 chars]f4e7a300>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_pyproject_config_ignore_bad_ideas[0m - AssertionError: Ignor[71 chars]f4e7b480>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_pyproject_config_no_option[0m - AssertionError: Ignor[71 chars]f4e7b930>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_pyproject_config_no_section[0m - AssertionError: Ignor[69 chars]fff4e27de0>, <setuptools.command.egg_info._N...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_pyproject_config_override_ignores[0m - AssertionError: Ignor[71 chars]f4ec1810>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_setup_config_extra_ignores[0m - AssertionError: Ignor[70 chars]ff4ec2b20>, <setuptools.command.egg_info._No...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_setup_config_ignore_bad_ideas[0m - AssertionError: Ignor[71 chars]f4ec3520>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_setup_config_no_option[0m - AssertionError: Ignor[70 chars]ff4ec3a20>, <setuptools.command.egg_info._No...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_setup_config_no_section[0m - AssertionError: Ignor[70 chars]ff4e91950>, <setuptools.command.egg_info._No...
[31mFAILED[0m tests.py::[1mTestConfiguration::test_read_setup_config_override_ignores[0m - AssertionError: Ignor[71 chars]f4e93a70>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestMain::test_extra_ignore_args[0m - AssertionError: Ignor[71 chars]f4e90be0>, <setuptools.command.egg_info._Nor...
[31mFAILED[0m tests.py::[1mTestMain::test_ignore_bad_ideas_args[0m - AssertionError: Ignor[71 chars]f4e91360>, <setuptools.command.egg_info._Nor...
[31m=========== [31m[1m17 failed[0m, [32m111 passed[0m, [33m20 skipped[0m, [33m1 deselected[0m[31m in 9.82s[0m[31m ===========[0m
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260831.34ab990`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fmasn49f010z71q951x7l7cbyld8p4fl-source`

### Notify maintainers

@nlewo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/559564
