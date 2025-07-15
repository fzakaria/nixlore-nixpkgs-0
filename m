From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.uncompyle6
Date: Tue, 15 Jul 2025 09:38:50 +0000
Message-ID: <425365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425365
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce
```
nix-shell -p python313Packages.uncompyle6
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
these 2 derivations will be built:
  /nix/store/kfn4hkv724km6qyc6lzdmb9cx0d1w329-python3.13-xdis-6.1.4.drv
  /nix/store/fjbjr423fzz6mhcwz8sv0ibaimd3lz4x-python3.13-uncompyle6-3.9.2.drv
these 3 paths will be fetched (1.60 MiB download, 4.63 MiB unpacked):
  /nix/store/fjp1v4wvw2whqgdjqpsfxgxxwa3gx818-python3.13-spark-parser-1.9.0
  /nix/store/djj6qfjawhdv32jh6sk36ka7icwg8a00-source
  /nix/store/3xkrd93qswgkkr8dms2xq70v0p1wgn7j-uncompyle6-3.9.2.tar.gz
copying path '/nix/store/3xkrd93qswgkkr8dms2xq70v0p1wgn7j-uncompyle6-3.9.2.tar.gz' from 'https://cache.nixos.org'...
copying path '/nix/store/fjp1v4wvw2whqgdjqpsfxgxxwa3gx818-python3.13-spark-parser-1.9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/djj6qfjawhdv32jh6sk36ka7icwg8a00-source' from 'https://cache.nixos.org'...
building '/nix/store/kfn4hkv724km6qyc6lzdmb9cx0d1w329-python3.13-xdis-6.1.4.drv'...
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
unpacking source archive /nix/store/djj6qfjawhdv32jh6sk36ka7icwg8a00-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/xdis/wordcode.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating xdis.egg-info
writing xdis.egg-info/PKG-INFO
writing dependency_links to xdis.egg-info/dependency_links.txt
writing entry points to xdis.egg-info/entry_points.txt
writing requirements to xdis.egg-info/requires.txt
writing top-level names to xdis.egg-info/top_level.txt
writing manifest file 'xdis.egg-info/SOURCES.txt'
reading manifest file 'xdis.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'ChangeLog'
warning: no previously-included files matching '__pycache__' found under directory 'test'
adding license file 'COPYING'
writing manifest file 'xdis.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:82: SetuptoolsDeprecationWarning: `project.license` as a TOML table is deprecated
!!

        ********************************************************************************
        Please use a simple string containing a SPDX expression for `project.license`. You can also use `project.license-files`. (Both options available on setuptools>=77.0.0).

        By 2026-Feb-18, you need to update your project and remove deprecated calls
        or your builds will no longer be supported.

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  corresp(dist, value, root_dir)
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/config/_apply_pyprojecttoml.py:61: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  dist._finalize_license_expression()
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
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
creating build/lib/xdis
copying xdis/__init__.py -> build/lib/xdis
copying xdis/__main__.py -> build/lib/xdis
copying xdis/bytecode.py -> build/lib/xdis
copying xdis/cross_dis.py -> build/lib/xdis
copying xdis/cross_types.py -> build/lib/xdis
copying xdis/disasm.py -> build/lib/xdis
copying xdis/instruction.py -> build/lib/xdis
copying xdis/lineoffsets.py -> build/lib/xdis
copying xdis/load.py -> build/lib/xdis
copying xdis/magics.py -> build/lib/xdis
copying xdis/marsh.py -> build/lib/xdis
copying xdis/op_imports.py -> build/lib/xdis
copying xdis/std.py -> build/lib/xdis
copying xdis/unmarshal.py -> build/lib/xdis
copying xdis/util.py -> build/lib/xdis
copying xdis/verify.py -> build/lib/xdis
copying xdis/version.py -> build/lib/xdis
copying xdis/version_info.py -> build/lib/xdis
copying xdis/wordcode.py -> build/lib/xdis
running egg_info
writing xdis.egg-info/PKG-INFO
writing dependency_links to xdis.egg-info/dependency_links.txt
writing entry points to xdis.egg-info/entry_points.txt
writing requirements to xdis.egg-info/requires.txt
writing top-level names to xdis.egg-info/top_level.txt
reading manifest file 'xdis.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no files found matching 'ChangeLog'
warning: no previously-included files matching '__pycache__' found under directory 'test'
adding license file 'COPYING'
writing manifest file 'xdis.egg-info/SOURCES.txt'
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'xdis.bin' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'xdis.bin' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'xdis.bin' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'xdis.bin' to be distributed and are
        already explicitly excluding 'xdis.bin' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'xdis.codetype' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'xdis.codetype' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'xdis.codetype' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'xdis.codetype' to be distributed and are
        already explicitly excluding 'xdis.codetype' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'xdis.dropbox' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'xdis.dropbox' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'xdis.dropbox' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'xdis.dropbox' to be distributed and are
        already explicitly excluding 'xdis.dropbox' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'xdis.opcodes' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'xdis.opcodes' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'xdis.opcodes' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'xdis.opcodes' to be distributed and are
        already explicitly excluding 'xdis.opcodes' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
/nix/store/r0m9k353nk3jvjhjzbr3rzrw80cgj9mn-python3.13-setuptools-80.7.1/lib/python3.13/site-packages/setuptools/command/build_py.py:212: _Warning: Package 'xdis.opcodes.format' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'xdis.opcodes.format' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'xdis.opcodes.format' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'xdis.opcodes.format' to be distributed and are
        already explicitly excluding 'xdis.opcodes.format' via
        `find_namespace_packages(...)/find_namespace` or `find_packages(...)/find`,
        you can try to use `exclude_package_data`, or `include-package-data=False` in
        combination with a more fine grained `package-data` configuration.

        You can read more about "package data files" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/datafiles.html


        [^1]: For Python, any directory (with suitable naming) can be imported,
              even if it does not contain any `.py` files.
              On the other hand, currently there is no concept of package data
              directory, all directories are treated like packages.
        ********************************************************************************

!!
  check.warn(importable)
creating build/lib/xdis/bin
copying xdis/bin/__init__.py -> build/lib/xdis/bin
copying xdis/bin/pydisasm.py -> build/lib/xdis/bin
creating build/lib/xdis/codetype
copying xdis/codetype/__init__.py -> build/lib/xdis/codetype
copying xdis/codetype/base.py -> build/lib/xdis/codetype
copying xdis/codetype/code13.py -> build/lib/xdis/codetype
copying xdis/codetype/code15.py -> build/lib/xdis/codetype
copying xdis/codetype/code20.py -> build/lib/xdis/codetype
copying xdis/codetype/code30.py -> build/lib/xdis/codetype
copying xdis/codetype/code310.py -> build/lib/xdis/codetype
copying xdis/codetype/code311.py -> build/lib/xdis/codetype
copying xdis/codetype/code38.py -> build/lib/xdis/codetype
creating build/lib/xdis/dropbox
copying xdis/dropbox/__init__.py -> build/lib/xdis/dropbox
copying xdis/dropbox/decrypt25.py -> build/lib/xdis/dropbox
creating build/lib/xdis/opcodes
copying xdis/opcodes/__init__.py -> build/lib/xdis/opcodes
copying xdis/opcodes/base.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_10.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_11.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_12.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_13.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_14.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_15.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_16.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_1x.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_20.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_21.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_22.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_23.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_24.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_25.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_26.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_26pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_27.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_27pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_2x.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_30.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_31.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_310.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_310graal.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_310pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_311.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_312.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_313.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_32.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_32pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_33.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_33pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_34.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_35.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_35pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_36.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_36pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_37.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_37pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_38.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_38pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_39.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_39pypy.py -> build/lib/xdis/opcodes
copying xdis/opcodes/opcode_3x.py -> build/lib/xdis/opcodes
creating build/lib/xdis/opcodes/format
copying xdis/opcodes/format/__init__.py -> build/lib/xdis/opcodes/format
copying xdis/opcodes/format/basic.py -> build/lib/xdis/opcodes/format
copying xdis/opcodes/format/extended.py -> build/lib/xdis/opcodes/format
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/xdis
copying build/lib/xdis/__init__.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/__main__.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/bytecode.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/cross_dis.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/cross_types.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/disasm.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/instruction.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/lineoffsets.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/load.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/magics.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/marsh.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/op_imports.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/std.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/unmarshal.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/util.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/verify.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/version.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/version_info.py -> build/bdist.linux-x86_64/wheel/./xdis
copying build/lib/xdis/wordcode.py -> build/bdist.linux-x86_64/wheel/./xdis
creating build/bdist.linux-x86_64/wheel/xdis/bin
copying build/lib/xdis/bin/__init__.py -> build/bdist.linux-x86_64/wheel/./xdis/bin
copying build/lib/xdis/bin/pydisasm.py -> build/bdist.linux-x86_64/wheel/./xdis/bin
creating build/bdist.linux-x86_64/wheel/xdis/codetype
copying build/lib/xdis/codetype/__init__.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/base.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code13.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code15.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code20.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code30.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code310.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code311.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
copying build/lib/xdis/codetype/code38.py -> build/bdist.linux-x86_64/wheel/./xdis/codetype
creating build/bdist.linux-x86_64/wheel/xdis/dropbox
copying build/lib/xdis/dropbox/__init__.py -> build/bdist.linux-x86_64/wheel/./xdis/dropbox
copying build/lib/xdis/dropbox/decrypt25.py -> build/bdist.linux-x86_64/wheel/./xdis/dropbox
creating build/bdist.linux-x86_64/wheel/xdis/opcodes
copying build/lib/xdis/opcodes/__init__.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/base.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_10.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_11.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_12.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_13.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_14.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_15.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_16.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_1x.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_20.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_21.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_22.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_23.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_24.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_25.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_26.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_26pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_27.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_27pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_2x.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_30.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_31.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_310.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_310graal.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_310pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_311.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_312.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_313.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_32.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_32pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_33.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_33pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_34.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_35.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_35pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_36.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_36pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_37.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_37pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_38.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_38pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_39.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_39pypy.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
copying build/lib/xdis/opcodes/opcode_3x.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes
creating build/bdist.linux-x86_64/wheel/xdis/opcodes/format
copying build/lib/xdis/opcodes/format/__init__.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes/format
copying build/lib/xdis/opcodes/format/basic.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes/format
copying build/lib/xdis/opcodes/format/extended.py -> build/bdist.linux-x86_64/wheel/./xdis/opcodes/format
running install_egg_info
Copying xdis.egg-info to build/bdist.linux-x86_64/wheel/./xdis-6.1.4-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/xdis-6.1.4.dist-info/WHEEL
creating '/build/source/dist/.tmp-ugnhhmpe/xdis-6.1.4-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'xdis/__init__.py'
adding 'xdis/__main__.py'
adding 'xdis/bytecode.py'
adding 'xdis/cross_dis.py'
adding 'xdis/cross_types.py'
adding 'xdis/disasm.py'
adding 'xdis/instruction.py'
adding 'xdis/lineoffsets.py'
adding 'xdis/load.py'
adding 'xdis/magics.py'
adding 'xdis/marsh.py'
adding 'xdis/op_imports.py'
adding 'xdis/std.py'
adding 'xdis/unmarshal.py'
adding 'xdis/util.py'
adding 'xdis/verify.py'
adding 'xdis/version.py'
adding 'xdis/version_info.py'
adding 'xdis/wordcode.py'
adding 'xdis/bin/__init__.py'
adding 'xdis/bin/pydisasm.py'
adding 'xdis/codetype/__init__.py'
adding 'xdis/codetype/base.py'
adding 'xdis/codetype/code13.py'
adding 'xdis/codetype/code15.py'
adding 'xdis/codetype/code20.py'
adding 'xdis/codetype/code30.py'
adding 'xdis/codetype/code310.py'
adding 'xdis/codetype/code311.py'
adding 'xdis/codetype/code38.py'
adding 'xdis/dropbox/__init__.py'
adding 'xdis/dropbox/decrypt25.py'
adding 'xdis/opcodes/__init__.py'
adding 'xdis/opcodes/base.py'
adding 'xdis/opcodes/opcode_10.py'
adding 'xdis/opcodes/opcode_11.py'
adding 'xdis/opcodes/opcode_12.py'
adding 'xdis/opcodes/opcode_13.py'
adding 'xdis/opcodes/opcode_14.py'
adding 'xdis/opcodes/opcode_15.py'
adding 'xdis/opcodes/opcode_16.py'
adding 'xdis/opcodes/opcode_1x.py'
adding 'xdis/opcodes/opcode_20.py'
adding 'xdis/opcodes/opcode_21.py'
adding 'xdis/opcodes/opcode_22.py'
adding 'xdis/opcodes/opcode_23.py'
adding 'xdis/opcodes/opcode_24.py'
adding 'xdis/opcodes/opcode_25.py'
adding 'xdis/opcodes/opcode_26.py'
adding 'xdis/opcodes/opcode_26pypy.py'
adding 'xdis/opcodes/opcode_27.py'
adding 'xdis/opcodes/opcode_27pypy.py'
adding 'xdis/opcodes/opcode_2x.py'
adding 'xdis/opcodes/opcode_30.py'
adding 'xdis/opcodes/opcode_31.py'
adding 'xdis/opcodes/opcode_310.py'
adding 'xdis/opcodes/opcode_310graal.py'
adding 'xdis/opcodes/opcode_310pypy.py'
adding 'xdis/opcodes/opcode_311.py'
adding 'xdis/opcodes/opcode_312.py'
adding 'xdis/opcodes/opcode_313.py'
adding 'xdis/opcodes/opcode_32.py'
adding 'xdis/opcodes/opcode_32pypy.py'
adding 'xdis/opcodes/opcode_33.py'
adding 'xdis/opcodes/opcode_33pypy.py'
adding 'xdis/opcodes/opcode_34.py'
adding 'xdis/opcodes/opcode_35.py'
adding 'xdis/opcodes/opcode_35pypy.py'
adding 'xdis/opcodes/opcode_36.py'
adding 'xdis/opcodes/opcode_36pypy.py'
adding 'xdis/opcodes/opcode_37.py'
adding 'xdis/opcodes/opcode_37pypy.py'
adding 'xdis/opcodes/opcode_38.py'
adding 'xdis/opcodes/opcode_38pypy.py'
adding 'xdis/opcodes/opcode_39.py'
adding 'xdis/opcodes/opcode_39pypy.py'
adding 'xdis/opcodes/opcode_3x.py'
adding 'xdis/opcodes/format/__init__.py'
adding 'xdis/opcodes/format/basic.py'
adding 'xdis/opcodes/format/extended.py'
adding 'xdis-6.1.4.dist-info/licenses/COPYING'
adding 'xdis-6.1.4.dist-info/METADATA'
adding 'xdis-6.1.4.dist-info/WHEEL'
adding 'xdis-6.1.4.dist-info/entry_points.txt'
adding 'xdis-6.1.4.dist-info/top_level.txt'
adding 'xdis-6.1.4.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built xdis-6.1.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for xdis-6.1.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed xdis-6.1.4-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/43801073wqarrhi5lzh4lsxy1y7hzqfw-python3.13-xdis-6.1.4
checking for references to /build/ in /nix/store/43801073wqarrhi5lzh4lsxy1y7hzqfw-python3.13-xdis-6.1.4...
patching script interpreter paths in /nix/store/43801073wqarrhi5lzh4lsxy1y7hzqfw-python3.13-xdis-6.1.4
stripping (with command strip and flags -S -p) in  /nix/store/43801073wqarrhi5lzh4lsxy1y7hzqfw-python3.13-xdis-6.1.4/lib /nix/store/43801073wqarrhi5lzh4lsxy1y7hzqfw-python3.13-xdis-6.1.4/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/vspr0ym004b0mdddq43gs1xnapm22nlm-python3.13-xdis-6.1.4-dist
checking for references to /build/ in /nix/store/vspr0ym004b0mdddq43gs1xnapm22nlm-python3.13-xdis-6.1.4-dist...
patching script interpreter paths in /nix/store/vspr0ym004b0mdddq43gs1xnapm22nlm-python3.13-xdis-6.1.4-dist
Rewriting #!/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/bin/python3.13 to #!/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5
wrapping `/nix/store/43801073wqarrhi5lzh4lsxy1y7hzqfw-python3.13-xdis-6.1.4/bin/pydisasm'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: xdis
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=test_unit/test_disasm.py --ignore-glob=test_unit/test_dis27.py --ignore-glob=test/decompyle/test_nested_scopes.py -k not\ \(test_big_linenos\)\ and\ not\ \(test_basic\)
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 45 items / 5 deselected / 40 selected                                

pytest/test_bytecode.py ..                                               [  5%]
pytest/test_codetype.py .                                                [  7%]
pytest/test_cross_dis.py .                                               [ 10%]
pytest/test_disasm.py .........                                          [ 32%]
pytest/test_instructions.py ..                                           [ 37%]
pytest/test_load_file.py .                                               [ 40%]
pytest/test_magic.py F                                                   [ 42%]
pytest/test_opcode.py F                                                  [ 45%]
pytest/test_stack_effect.py ..                                           [ 50%]
pytest/test_std.py ............s..                                       [ 87%]
test_crossversion/test_xdis.py s                                         [ 90%]
test_unit/test_codetype.py .                                             [ 92%]
test_unit/test_dis.py ...                                                [100%]

=================================== FAILURES ===================================
__________________________________ test_magic __________________________________

    def test_magic():
>       assert sysinfo2magic() == MAGIC, (sysinfo2magic(), MAGIC)

pytest/test_magic.py:9: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

version_info = sys.version_info(major=3, minor=13, micro=5, releaselevel='final', serial=0)

    def sysinfo2magic(version_info=sys.version_info) -> bytes:
        """Convert a list sys.versions_info compatible list into a 'canonic'
        floating-point number which that can then be used to look up a
        magic number.  Note that this can raise an exception.
        """
    
        vers_str = version_tuple_to_str(version_info)
        if version_info[3] != "final":
            vers_str += version_tuple_to_str(version_info, start=3)
    
        if IS_PYPY:
            vers_str += "pypy"
        elif IS_GRAAL:
            vers_str += "Graal"
        else:
            try:
                import platform
    
                platform_str = platform.python_implementation()
                if platform_str in ("Jython", "Pyston", "GraalVM"):
                    vers_str += platform_str
                    pass
            except ImportError:
                # Python may be too old, e.g. < 2.6 or implementation may
                # just not have platform
                pass
    
>       return magics[vers_str]
E       KeyError: '3.13.5'

xdis/magics.py:661: KeyError
_________________________________ test_opcode __________________________________

    def test_opcode():
>       opc = get_opcode(PYTHON_VERSION_TRIPLE, IS_PYPY)

pytest/test_opcode.py:7: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

version_tuple = (3, 13, 5), is_pypy = False, alternate_opmap = None

    def get_opcode(version_tuple, is_pypy, alternate_opmap=None):
        # Set up disassembler with the right opcodes
        lookup = ".".join((str(i) for i in version_tuple))
        if is_pypy:
            lookup += "pypy"
        if lookup in op_imports.keys():
            if alternate_opmap is not None:
                # TODO: change bytecode version number comment line to indicate altered
                return remap_opcodes(op_imports[lookup], alternate_opmap)
            return op_imports[lookup]
        if is_pypy:
            pypy_str = " for pypy"
        else:
            pypy_str = ""
>       raise TypeError(f"{lookup} is not a Python version{pypy_str} I know about")
E       TypeError: 3.13.5 is not a Python version I know about

xdis/disasm.py:59: TypeError
=============================== warnings summary ===============================
pytest/test_codetype.py::test_codeType2Portable
test_unit/test_codetype.py::Offset2LineTests::test_codeType2Portable
  /build/source/xdis/codetype/__init__.py:44: DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
    line_table_field = "co_lnotab" if hasattr(code, "co_lnotab") else "co_linetable"

pytest/test_codetype.py::test_codeType2Portable
test_unit/test_codetype.py::Offset2LineTests::test_codeType2Portable
  /build/source/xdis/codetype/__init__.py:45: DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
    line_table = getattr(code, line_table_field)

pytest/test_std.py::test_write_bytecode_file
pytest/test_std.py::test_write_bytecode_bad_timestamp_type
  /build/source/pytest/test_std.py:214: DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
    fn_code.co_lnotab,  # In general, You should adjust this

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED pytest/test_magic.py::test_magic - KeyError: '3.13.5'
FAILED pytest/test_opcode.py::test_opcode - TypeError: 3.13.5 is not a Python version I know about
====== 2 failed, 36 passed, 2 skipped, 5 deselected, 6 warnings in 1.84s =======
error: builder for '/nix/store/kfn4hkv724km6qyc6lzdmb9cx0d1w329-python3.13-xdis-6.1.4.drv' failed with exit code 1;
       last 25 log lines:
       > >       raise TypeError(f"{lookup} is not a Python version{pypy_str} I know about")
       > E       TypeError: 3.13.5 is not a Python version I know about
       >
       > xdis/disasm.py:59: TypeError
       > =============================== warnings summary ===============================
       > pytest/test_codetype.py::test_codeType2Portable
       > test_unit/test_codetype.py::Offset2LineTests::test_codeType2Portable
       >   /build/source/xdis/codetype/__init__.py:44: DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
       >     line_table_field = "co_lnotab" if hasattr(code, "co_lnotab") else "co_linetable"
       >
       > pytest/test_codetype.py::test_codeType2Portable
       > test_unit/test_codetype.py::Offset2LineTests::test_codeType2Portable
       >   /build/source/xdis/codetype/__init__.py:45: DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
       >     line_table = getattr(code, line_table_field)
       >
       > pytest/test_std.py::test_write_bytecode_file
       > pytest/test_std.py::test_write_bytecode_bad_timestamp_type
       >   /build/source/pytest/test_std.py:214: DeprecationWarning: co_lnotab is deprecated, use co_lines instead.
       >     fn_code.co_lnotab,  # In general, You should adjust this
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED pytest/test_magic.py::test_magic - KeyError: '3.13.5'
       > FAILED pytest/test_opcode.py::test_opcode - TypeError: 3.13.5 is not a Python version I know about
       > ====== 2 failed, 36 passed, 2 skipped, 5 deselected, 6 warnings in 1.84s =======
       For full logs, run:
         nix log /nix/store/kfn4hkv724km6qyc6lzdmb9cx0d1w329-python3.13-xdis-6.1.4.drv
error: 1 dependencies of derivation '/nix/store/fjbjr423fzz6mhcwz8sv0ibaimd3lz4x-python3.13-uncompyle6-3.9.2.drv' failed to build
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@melvyn2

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425365
