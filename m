From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: btrsync
Date: Sun, 13 Sep 2026 08:25:33 +0000
Message-ID: <562826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562826
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A btrsync

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345079446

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
unpacking source archive /nix/store/v4csn1kxlp2x43isxcm6l4pddpr4vh7v-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/test_util.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2027-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
[1m* Building wheel...[0m
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2027-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
[1m[92mSuccessfully built [4mbtrsync-0.3-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for btrsync-0.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
/nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/lib/python3.14/site-packages/btrsync/cli.py:164: SyntaxWarning: "\[" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\["? A raw string is also an option.
  URLRE = re.compile('(?:([^@:]*)@)?(\[[A-Fa-f0-9:]+\]|[^:]*)(?::(.*))?')
/nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/lib/python3.14/site-packages/btrsync/cli.py:194: SyntaxWarning: "\[" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\["? A raw string is also an option.
  SSHLOC_RE = re.compile('^((?:[^/:@]*@)?\[[A-Fa-f0-9:]+\]|[^/:]*):(.*)')
/nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/lib/python3.14/site-packages/btrsync/cli.py:164: SyntaxWarning: "\[" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\["? A raw string is also an option.
  URLRE = re.compile('(?:([^@:]*)@)?(\[[A-Fa-f0-9:]+\]|[^:]*)(?::(.*))?')
/nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/lib/python3.14/site-packages/btrsync/cli.py:194: SyntaxWarning: "\[" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\["? A raw string is also an option.
  SSHLOC_RE = re.compile('^((?:[^/:@]*@)?\[[A-Fa-f0-9:]+\]|[^/:]*):(.*)')
Successfully installed btrsync-0.3-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3
checking for references to /build/ in /nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3...
patching script interpreter paths in /nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3
stripping (with command strip and flags -S -p) in /nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/lib /nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/kb4b69sdzkvpv5zfhx4jgkih65vj74ap-python3.14-btrsync-0.3-dist
checking for references to /build/ in /nix/store/kb4b69sdzkvpv5zfhx4jgkih65vj74ap-python3.14-btrsync-0.3-dist...
patching script interpreter paths in /nix/store/kb4b69sdzkvpv5zfhx4jgkih65vj74ap-python3.14-btrsync-0.3-dist
Rewriting #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14 to #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7
wrapping `/nix/store/frzf2lznal6k53nxcn7rg2x202m31xrl-python3.14-btrsync-0.3/bin/btrsync'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: btrsync
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 75 items                                                             [0m

test/test_btrfs_cmd.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                          [ 10%][0m
test/test_btrfs_parsers.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                        [ 18%][0m
test/test_btrfs_paths.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                                            [ 24%][0m
test/test_cli.py [31mF[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[31mF[0m[31mF[0m[31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                 [ 54%][0m
test/test_sync.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                  [ 61%][0m
test/test_util.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                          [100%][0m

=================================== FAILURES ===================================
[31m[1m___________________________ TestBaseMatch.test_excl ____________________________[0m

self = <test.test_cli.TestBaseMatch testMethod=test_excl>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_excl[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    	u = cli.BaseMatch()[90m[39;49;00m
    	u.exclude([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mfor[39;49;00m ex [95min[39;49;00m itertools.chain([96mself[39;49;00m.EX_PATH, [96mself[39;49;00m.EX_PA, [96mself[39;49;00m.EX_ALL):[90m[39;49;00m
    		[94mwith[39;49;00m [96mself[39;49;00m.subTest(case=[33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m, ex=ex):[90m[39;49;00m
    			[96mself[39;49;00m.assertFalse(u.match(ex))[90m[39;49;00m
    	[94mfor[39;49;00m case [95min[39;49;00m [96mself[39;49;00m.PA:[90m[39;49;00m
>   		u = cli.UnderGlob([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
          ^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test_cli.py[0m:29: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'UnderGlob' object has no attribute '_glob'") raised in repr()] UnderGlob object at 0x7ffff571d550>
glob = '*'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m__init__[39;49;00m([96mself[39;49;00m, glob):[90m[39;49;00m
    	[96msuper[39;49;00m().[92m__init__[39;49;00m()[90m[39;49;00m
    	[94mif[39;49;00m posixpath.isabs(glob):[90m[39;49;00m
    		[94mraise[39;49;00m [96mValueError[39;49;00m([33m'[39;49;00m[33mglob must specify a relative path[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mif[39;49;00m [95mnot[39;49;00m glob.endswith([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m):[90m[39;49;00m
    		glob = posixpath.join(glob, [33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	rx = fnmatch.translate(glob)[90m[39;49;00m
>   	[94massert[39;49;00m(rx.endswith([33m'[39;49;00m[33m.*)[39;49;00m[33m\\[39;49;00m[33mZ[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
            ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE    AssertionError[0m

[1m[31mbtrsync/cli.py[0m:141: AssertionError
[31m[1m___________________________ TestBaseMatch.test_stop ____________________________[0m

self = <test.test_cli.TestBaseMatch testMethod=test_stop>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_stop[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
>   	[96mself[39;49;00m.assertFalse(cli.UnderGlob([33m'[39;49;00m[33m'[39;49;00m).stop([96mobject[39;49;00m()))[90m[39;49;00m
                      ^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test_cli.py[0m:77: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'UnderGlob' object has no attribute '_glob'") raised in repr()] UnderGlob object at 0x7ffff56cdf90>
glob = '*'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m__init__[39;49;00m([96mself[39;49;00m, glob):[90m[39;49;00m
    	[96msuper[39;49;00m().[92m__init__[39;49;00m()[90m[39;49;00m
    	[94mif[39;49;00m posixpath.isabs(glob):[90m[39;49;00m
    		[94mraise[39;49;00m [96mValueError[39;49;00m([33m'[39;49;00m[33mglob must specify a relative path[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mif[39;49;00m [95mnot[39;49;00m glob.endswith([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m):[90m[39;49;00m
    		glob = posixpath.join(glob, [33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	rx = fnmatch.translate(glob)[90m[39;49;00m
>   	[94massert[39;49;00m(rx.endswith([33m'[39;49;00m[33m.*)[39;49;00m[33m\\[39;49;00m[33mZ[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
            ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE    AssertionError[0m

[1m[31mbtrsync/cli.py[0m:141: AssertionError
[31m[1m___________________________ TestUnderGlob.test_glob ____________________________[0m

self = <test.test_cli.TestUnderGlob testMethod=test_glob>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_glob[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    	[94mfor[39;49;00m case [95min[39;49;00m [96mself[39;49;00m.ABS:[90m[39;49;00m
    		[94mwith[39;49;00m [96mself[39;49;00m.subTest(case=case):[90m[39;49;00m
    			[96mself[39;49;00m.assertRaises([96mValueError[39;49;00m, cli.UnderGlob, case)[90m[39;49;00m
    	[94mfor[39;49;00m case [95min[39;49;00m [96mself[39;49;00m.ALL:[90m[39;49;00m
>   		u = cli.UnderGlob(case)[90m[39;49;00m
          ^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test_cli.py[0m:107: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'UnderGlob' object has no attribute '_glob'") raised in repr()] UnderGlob object at 0x7ffff56eabe0>
glob = '*'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m__init__[39;49;00m([96mself[39;49;00m, glob):[90m[39;49;00m
    	[96msuper[39;49;00m().[92m__init__[39;49;00m()[90m[39;49;00m
    	[94mif[39;49;00m posixpath.isabs(glob):[90m[39;49;00m
    		[94mraise[39;49;00m [96mValueError[39;49;00m([33m'[39;49;00m[33mglob must specify a relative path[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mif[39;49;00m [95mnot[39;49;00m glob.endswith([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m):[90m[39;49;00m
    		glob = posixpath.join(glob, [33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	rx = fnmatch.translate(glob)[90m[39;49;00m
>   	[94massert[39;49;00m(rx.endswith([33m'[39;49;00m[33m.*)[39;49;00m[33m\\[39;49;00m[33mZ[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
            ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE    AssertionError[0m

[1m[31mbtrsync/cli.py[0m:141: AssertionError
[31m[1m___________________________ TestUnderGlob.test_incl ____________________________[0m

self = <test.test_cli.TestUnderGlob testMethod=test_incl>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_incl[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
>   	u = cli.UnderGlob([33m'[39;49;00m[33mpath[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
         ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test_cli.py[0m:131: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'UnderGlob' object has no attribute '_glob'") raised in repr()] UnderGlob object at 0x7ffff5763b50>
glob = 'path/*'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m__init__[39;49;00m([96mself[39;49;00m, glob):[90m[39;49;00m
    	[96msuper[39;49;00m().[92m__init__[39;49;00m()[90m[39;49;00m
    	[94mif[39;49;00m posixpath.isabs(glob):[90m[39;49;00m
    		[94mraise[39;49;00m [96mValueError[39;49;00m([33m'[39;49;00m[33mglob must specify a relative path[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mif[39;49;00m [95mnot[39;49;00m glob.endswith([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m):[90m[39;49;00m
    		glob = posixpath.join(glob, [33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	rx = fnmatch.translate(glob)[90m[39;49;00m
>   	[94massert[39;49;00m(rx.endswith([33m'[39;49;00m[33m.*)[39;49;00m[33m\\[39;49;00m[33mZ[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
            ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE    AssertionError[0m

[1m[31mbtrsync/cli.py[0m:141: AssertionError
[31m[1m_________________________ TestUnderGlob.test_incl_excl _________________________[0m

self = <test.test_cli.TestUnderGlob testMethod=test_incl_excl>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_incl_excl[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
>   	u = cli.UnderGlob([33m'[39;49;00m[33mpath[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
         ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test_cli.py[0m:145: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'UnderGlob' object has no attribute '_glob'") raised in repr()] UnderGlob object at 0x7ffff564c350>
glob = 'path/*'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m__init__[39;49;00m([96mself[39;49;00m, glob):[90m[39;49;00m
    	[96msuper[39;49;00m().[92m__init__[39;49;00m()[90m[39;49;00m
    	[94mif[39;49;00m posixpath.isabs(glob):[90m[39;49;00m
    		[94mraise[39;49;00m [96mValueError[39;49;00m([33m'[39;49;00m[33mglob must specify a relative path[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mif[39;49;00m [95mnot[39;49;00m glob.endswith([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m):[90m[39;49;00m
    		glob = posixpath.join(glob, [33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	rx = fnmatch.translate(glob)[90m[39;49;00m
>   	[94massert[39;49;00m(rx.endswith([33m'[39;49;00m[33m.*)[39;49;00m[33m\\[39;49;00m[33mZ[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
            ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE    AssertionError[0m

[1m[31mbtrsync/cli.py[0m:141: AssertionError
[31m[1m___________________________ TestUnderGlob.test_stop ____________________________[0m

self = <test.test_cli.TestUnderGlob testMethod=test_stop>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_stop[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
>   	[96mself[39;49;00m.assertFalse(cli.UnderGlob([33m'[39;49;00m[33m'[39;49;00m).stop([96mobject[39;49;00m()))[90m[39;49;00m
                      ^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test_cli.py[0m:160: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <[AttributeError("'UnderGlob' object has no attribute '_glob'") raised in repr()] UnderGlob object at 0x7ffff55ce4e0>
glob = '*'

    [0m[94mdef[39;49;00m[90m [39;49;00m[92m__init__[39;49;00m([96mself[39;49;00m, glob):[90m[39;49;00m
    	[96msuper[39;49;00m().[92m__init__[39;49;00m()[90m[39;49;00m
    	[94mif[39;49;00m posixpath.isabs(glob):[90m[39;49;00m
    		[94mraise[39;49;00m [96mValueError[39;49;00m([33m'[39;49;00m[33mglob must specify a relative path[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	[94mif[39;49;00m [95mnot[39;49;00m glob.endswith([33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m):[90m[39;49;00m
    		glob = posixpath.join(glob, [33m'[39;49;00m[33m*[39;49;00m[33m'[39;49;00m)[90m[39;49;00m
    	rx = fnmatch.translate(glob)[90m[39;49;00m
>   	[94massert[39;49;00m(rx.endswith([33m'[39;49;00m[33m.*)[39;49;00m[33m\\[39;49;00m[33mZ[39;49;00m[33m'[39;49;00m))[90m[39;49;00m
            ^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE    AssertionError[0m

[1m[31mbtrsync/cli.py[0m:141: AssertionError
[33m=============================== warnings summary ===============================[0m
btrsync/cli.py:164
  /build/source/btrsync/cli.py:164: SyntaxWarning: "\[" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\["? A raw string is also an option.
    URLRE = re.compile('(?:([^@:]*)@)?(\[[A-Fa-f0-9:]+\]|[^:]*)(?::(.*))?')

btrsync/cli.py:194
  /build/source/btrsync/cli.py:194: SyntaxWarning: "\[" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\["? A raw string is also an option.
    SSHLOC_RE = re.compile('^((?:[^/:@]*@)?\[[A-Fa-f0-9:]+\]|[^/:]*):(.*)')

test/test_util.py:23
  /build/source/test/test_util.py:23: SyntaxWarning: "\ " is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\ "? A raw string is also an option.
    ('prg\ with\ space    a\ _a \t-b c\ q-\t', 'prg with space', ['a _a', '-b', 'c q-']),

test/test_util.py:24
  /build/source/test/test_util.py:24: SyntaxWarning: "\|" is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\|"? A raw string is also an option.
    ('prg\|with\|pipes    a\ _\|a \t-b c\ \|\ q-\t', 'prg|with|pipes', ['a _|a', '-b', 'c | q-']),

test/test_util.py:25
  /build/source/test/test_util.py:25: SyntaxWarning: "\ " is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\ "? A raw string is also an option.
    ('"prg with quotes" a "-b quot" c\ q-', 'prg with quotes', ['a', '-b quot', 'c q-']),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m test/test_cli.py::[1mTestBaseMatch::test_excl[0m - AssertionError
[31mFAILED[0m test/test_cli.py::[1mTestBaseMatch::test_stop[0m - AssertionError
[31mFAILED[0m test/test_cli.py::[1mTestUnderGlob::test_glob[0m - AssertionError
[31mFAILED[0m test/test_cli.py::[1mTestUnderGlob::test_incl[0m - AssertionError
[31mFAILED[0m test/test_cli.py::[1mTestUnderGlob::test_incl_excl[0m - AssertionError
[31mFAILED[0m test/test_cli.py::[1mTestUnderGlob::test_stop[0m - AssertionError
[31m=================== [31m[1m6 failed[0m, [32m69 passed[0m, [33m5 warnings[0m[31m in 0.35s[0m[31m ===================[0m
```
### Additional context

Apparently there is an open PR upstream to fix this error (by the package maintainer, nice!): https://github.com/andreittr/btrsync/pull/2

Needs a patch or version bump once merged and a new version is released

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

@bcyran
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
GitHub: https://github.com/NixOS/nixpkgs/issues/562826
