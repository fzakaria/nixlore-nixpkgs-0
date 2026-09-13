From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dyndnsc
Date: Sun, 13 Sep 2026 22:12:13 +0000
Message-ID: <563017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563017
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix-build -A dyndnsc

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/345086813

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
unpacking source archive /nix/store/yfgb7q0xxdc25k4q9n4nr3plbxg74h5z-source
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py:288: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py:288: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:332: InformationOnly: Normalizing '0.6.2dev0' to '0.6.2.dev0'
  self.metadata.version = self._normalize_version(self.metadata.version)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: DFSG approved
        License :: OSI Approved
        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating dyndnsc.egg-info
writing dyndnsc.egg-info/PKG-INFO
writing dependency_links to dyndnsc.egg-info/dependency_links.txt
writing entry points to dyndnsc.egg-info/entry_points.txt
writing requirements to dyndnsc.egg-info/requires.txt
writing top-level names to dyndnsc.egg-info/top_level.txt
writing manifest file 'dyndnsc.egg-info/SOURCES.txt'
reading manifest file 'dyndnsc.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*.py[co]' found anywhere in distribution
warning: no previously-included files matching '*' found under directory 'packaging'
adding license file 'LICENSE'
adding license file 'AUTHORS'
writing manifest file 'dyndnsc.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py:288: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/dist.py:288: UserWarning: Unknown distribution option: 'tests_require'
  warnings.warn(msg)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:332: InformationOnly: Normalizing '0.6.2dev0' to '0.6.2.dev0'
  self.metadata.version = self._normalize_version(self.metadata.version)
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: DFSG approved
        License :: OSI Approved
        License :: OSI Approved :: MIT License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/_distutils/cmd.py:119: SetuptoolsDeprecationWarning: bdist_wheel.universal is deprecated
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
creating build/lib/dyndnsc
copying dyndnsc/conf.py -> build/lib/dyndnsc
copying dyndnsc/core.py -> build/lib/dyndnsc
copying dyndnsc/__init__.py -> build/lib/dyndnsc
copying dyndnsc/cli.py -> build/lib/dyndnsc
creating build/lib/dyndnsc/common
copying dyndnsc/common/dynamiccli.py -> build/lib/dyndnsc/common
copying dyndnsc/common/constants.py -> build/lib/dyndnsc/common
copying dyndnsc/common/detect_ip.py -> build/lib/dyndnsc/common
copying dyndnsc/common/six.py -> build/lib/dyndnsc/common
copying dyndnsc/common/__init__.py -> build/lib/dyndnsc/common
copying dyndnsc/common/subject.py -> build/lib/dyndnsc/common
copying dyndnsc/common/load.py -> build/lib/dyndnsc/common
creating build/lib/dyndnsc/detector
copying dyndnsc/detector/command.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/teredo.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/iface.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/manager.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/builtin.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/socket_ip.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/rand.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/dnswanip.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/dns.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/base.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/__init__.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/null.py -> build/lib/dyndnsc/detector
copying dyndnsc/detector/webcheck.py -> build/lib/dyndnsc/detector
creating build/lib/dyndnsc/plugins
copying dyndnsc/plugins/base.py -> build/lib/dyndnsc/plugins
copying dyndnsc/plugins/builtin.py -> build/lib/dyndnsc/plugins
copying dyndnsc/plugins/manager.py -> build/lib/dyndnsc/plugins
copying dyndnsc/plugins/__init__.py -> build/lib/dyndnsc/plugins
creating build/lib/dyndnsc/resources
copying dyndnsc/resources/__init__.py -> build/lib/dyndnsc/resources
creating build/lib/dyndnsc/tests
copying dyndnsc/tests/test_console_scripts.py -> build/lib/dyndnsc/tests
copying dyndnsc/tests/test_core.py -> build/lib/dyndnsc/tests
copying dyndnsc/tests/test_conf.py -> build/lib/dyndnsc/tests
copying dyndnsc/tests/test_cli.py -> build/lib/dyndnsc/tests
copying dyndnsc/tests/__init__.py -> build/lib/dyndnsc/tests
creating build/lib/dyndnsc/updater
copying dyndnsc/updater/__init__.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/dyndns2.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/duckdns.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/dummy.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/dnsimple.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/base.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/manager.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/builtin.py -> build/lib/dyndnsc/updater
copying dyndnsc/updater/afraid.py -> build/lib/dyndnsc/updater
running egg_info
writing dyndnsc.egg-info/PKG-INFO
writing dependency_links to dyndnsc.egg-info/dependency_links.txt
writing entry points to dyndnsc.egg-info/entry_points.txt
writing requirements to dyndnsc.egg-info/requires.txt
writing top-level names to dyndnsc.egg-info/top_level.txt
reading manifest file 'dyndnsc.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*.py[co]' found anywhere in distribution
warning: no previously-included files matching '*' found under directory 'packaging'
adding license file 'LICENSE'
adding license file 'AUTHORS'
writing manifest file 'dyndnsc.egg-info/SOURCES.txt'
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.plugins.notify' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.plugins.notify' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.plugins.notify' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.plugins.notify' to be distributed and are
        already explicitly excluding 'dyndnsc.plugins.notify' via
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.tests.common' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.tests.common' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.tests.common' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.tests.common' to be distributed and are
        already explicitly excluding 'dyndnsc.tests.common' via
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.tests.detector' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.tests.detector' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.tests.detector' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.tests.detector' to be distributed and are
        already explicitly excluding 'dyndnsc.tests.detector' via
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.tests.plugins' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.tests.plugins' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.tests.plugins' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.tests.plugins' to be distributed and are
        already explicitly excluding 'dyndnsc.tests.plugins' via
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.tests.plugins.notify' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.tests.plugins.notify' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.tests.plugins.notify' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.tests.plugins.notify' to be distributed and are
        already explicitly excluding 'dyndnsc.tests.plugins.notify' via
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.tests.resources' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.tests.resources' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.tests.resources' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.tests.resources' to be distributed and are
        already explicitly excluding 'dyndnsc.tests.resources' via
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
/nix/store/gyficbimx12q5975523ps3kjzz8ys4pq-python3.14-setuptools-83.0.0/lib/python3.14/site-packages/setuptools/command/build_py.py:215: _Warning: Package 'dyndnsc.tests.updater' is absent from the `packages` configuration.
!!

        ********************************************************************************
        ############################
        # Package would be ignored #
        ############################
        Python recognizes 'dyndnsc.tests.updater' as an importable package[^1],
        but it is absent from setuptools' `packages` configuration.

        This leads to an ambiguous overall configuration. If you want to distribute this
        package, please make sure that 'dyndnsc.tests.updater' is explicitly added
        to the `packages` configuration field.

        Alternatively, you can also rely on setuptools' discovery methods
        (for example by using `find_namespace_packages(...)`/`find_namespace:`
        instead of `find_packages(...)`/`find:`).

        You can read more about "package discovery" on setuptools documentation page:

        - https://setuptools.pypa.io/en/latest/userguide/package_discovery.html

        If you don't want 'dyndnsc.tests.updater' to be distributed and are
        already explicitly excluding 'dyndnsc.tests.updater' via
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
creating build/lib/dyndnsc/plugins/notify
copying dyndnsc/plugins/notify/__init__.py -> build/lib/dyndnsc/plugins/notify
copying dyndnsc/resources/presets.ini -> build/lib/dyndnsc/resources
creating build/lib/dyndnsc/tests/common
copying dyndnsc/tests/common/__init__.py -> build/lib/dyndnsc/tests/common
copying dyndnsc/tests/common/test_dynamiccli.py -> build/lib/dyndnsc/tests/common
copying dyndnsc/tests/common/test_subject.py -> build/lib/dyndnsc/tests/common
creating build/lib/dyndnsc/tests/detector
copying dyndnsc/tests/detector/__init__.py -> build/lib/dyndnsc/tests/detector
copying dyndnsc/tests/detector/test_all.py -> build/lib/dyndnsc/tests/detector
copying dyndnsc/tests/detector/test_dnswanip.py -> build/lib/dyndnsc/tests/detector
copying dyndnsc/tests/detector/test_iface.py -> build/lib/dyndnsc/tests/detector
creating build/lib/dyndnsc/tests/plugins
copying dyndnsc/tests/plugins/__init__.py -> build/lib/dyndnsc/tests/plugins
copying dyndnsc/tests/plugins/test_base.py -> build/lib/dyndnsc/tests/plugins
copying dyndnsc/tests/plugins/test_manager.py -> build/lib/dyndnsc/tests/plugins
creating build/lib/dyndnsc/tests/plugins/notify
copying dyndnsc/tests/plugins/notify/__init__.py -> build/lib/dyndnsc/tests/plugins/notify
creating build/lib/dyndnsc/tests/resources
copying dyndnsc/tests/resources/__init__.py -> build/lib/dyndnsc/tests/resources
copying dyndnsc/tests/resources/test_resources.py -> build/lib/dyndnsc/tests/resources
creating build/lib/dyndnsc/tests/updater
copying dyndnsc/tests/updater/__init__.py -> build/lib/dyndnsc/tests/updater
copying dyndnsc/tests/updater/test_afraid.py -> build/lib/dyndnsc/tests/updater
copying dyndnsc/tests/updater/test_all.py -> build/lib/dyndnsc/tests/updater
copying dyndnsc/tests/updater/test_dnsimple.py -> build/lib/dyndnsc/tests/updater
copying dyndnsc/tests/updater/test_duckdns.py -> build/lib/dyndnsc/tests/updater
copying dyndnsc/tests/updater/test_dyndns2.py -> build/lib/dyndnsc/tests/updater
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/dyndnsc
creating build/bdist.linux-x86_64/wheel/dyndnsc/detector
copying build/lib/dyndnsc/detector/base.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/teredo.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/socket_ip.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/dns.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/null.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/dnswanip.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/builtin.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/manager.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/command.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/rand.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/iface.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
copying build/lib/dyndnsc/detector/webcheck.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/detector
creating build/bdist.linux-x86_64/wheel/dyndnsc/resources
copying build/lib/dyndnsc/resources/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/resources
copying build/lib/dyndnsc/resources/presets.ini -> build/bdist.linux-x86_64/wheel/./dyndnsc/resources
copying build/lib/dyndnsc/core.py -> build/bdist.linux-x86_64/wheel/./dyndnsc
creating build/bdist.linux-x86_64/wheel/dyndnsc/common
copying build/lib/dyndnsc/common/load.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/common/detect_ip.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/common/six.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/common/dynamiccli.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/common/subject.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/common/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/common/constants.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/common
copying build/lib/dyndnsc/conf.py -> build/bdist.linux-x86_64/wheel/./dyndnsc
copying build/lib/dyndnsc/cli.py -> build/bdist.linux-x86_64/wheel/./dyndnsc
copying build/lib/dyndnsc/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc
creating build/bdist.linux-x86_64/wheel/dyndnsc/plugins
copying build/lib/dyndnsc/plugins/base.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/plugins
copying build/lib/dyndnsc/plugins/builtin.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/plugins
copying build/lib/dyndnsc/plugins/manager.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/plugins
copying build/lib/dyndnsc/plugins/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/plugins
creating build/bdist.linux-x86_64/wheel/dyndnsc/plugins/notify
copying build/lib/dyndnsc/plugins/notify/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/plugins/notify
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests
copying build/lib/dyndnsc/tests/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests/common
copying build/lib/dyndnsc/tests/common/test_subject.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/common
copying build/lib/dyndnsc/tests/common/test_dynamiccli.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/common
copying build/lib/dyndnsc/tests/common/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/common
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests/plugins
copying build/lib/dyndnsc/tests/plugins/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/plugins
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests/plugins/notify
copying build/lib/dyndnsc/tests/plugins/notify/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/plugins/notify
copying build/lib/dyndnsc/tests/plugins/test_base.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/plugins
copying build/lib/dyndnsc/tests/plugins/test_manager.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/plugins
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests/resources
copying build/lib/dyndnsc/tests/resources/test_resources.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/resources
copying build/lib/dyndnsc/tests/resources/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/resources
copying build/lib/dyndnsc/tests/test_conf.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests
copying build/lib/dyndnsc/tests/test_console_scripts.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests
copying build/lib/dyndnsc/tests/test_core.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests
copying build/lib/dyndnsc/tests/test_cli.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests/detector
copying build/lib/dyndnsc/tests/detector/test_iface.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/detector
copying build/lib/dyndnsc/tests/detector/test_dnswanip.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/detector
copying build/lib/dyndnsc/tests/detector/test_all.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/detector
copying build/lib/dyndnsc/tests/detector/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/detector
creating build/bdist.linux-x86_64/wheel/dyndnsc/tests/updater
copying build/lib/dyndnsc/tests/updater/test_dyndns2.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/updater
copying build/lib/dyndnsc/tests/updater/test_afraid.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/updater
copying build/lib/dyndnsc/tests/updater/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/updater
copying build/lib/dyndnsc/tests/updater/test_duckdns.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/updater
copying build/lib/dyndnsc/tests/updater/test_dnsimple.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/updater
copying build/lib/dyndnsc/tests/updater/test_all.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/tests/updater
creating build/bdist.linux-x86_64/wheel/dyndnsc/updater
copying build/lib/dyndnsc/updater/base.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/builtin.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/manager.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/__init__.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/dummy.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/afraid.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/duckdns.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/dyndns2.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
copying build/lib/dyndnsc/updater/dnsimple.py -> build/bdist.linux-x86_64/wheel/./dyndnsc/updater
running install_egg_info
Copying dyndnsc.egg-info to build/bdist.linux-x86_64/wheel/./dyndnsc-0.6.2.dev0-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/dyndnsc-0.6.2.dev0.dist-info/WHEEL
creating '/build/source/dist/.tmp-ar7lqqpa/dyndnsc-0.6.2.dev0-py2.py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'dyndnsc/__init__.py'
adding 'dyndnsc/cli.py'
adding 'dyndnsc/conf.py'
adding 'dyndnsc/core.py'
adding 'dyndnsc/common/__init__.py'
adding 'dyndnsc/common/constants.py'
adding 'dyndnsc/common/detect_ip.py'
adding 'dyndnsc/common/dynamiccli.py'
adding 'dyndnsc/common/load.py'
adding 'dyndnsc/common/six.py'
adding 'dyndnsc/common/subject.py'
adding 'dyndnsc/detector/__init__.py'
adding 'dyndnsc/detector/base.py'
adding 'dyndnsc/detector/builtin.py'
adding 'dyndnsc/detector/command.py'
adding 'dyndnsc/detector/dns.py'
adding 'dyndnsc/detector/dnswanip.py'
adding 'dyndnsc/detector/iface.py'
adding 'dyndnsc/detector/manager.py'
adding 'dyndnsc/detector/null.py'
adding 'dyndnsc/detector/rand.py'
adding 'dyndnsc/detector/socket_ip.py'
adding 'dyndnsc/detector/teredo.py'
adding 'dyndnsc/detector/webcheck.py'
adding 'dyndnsc/plugins/__init__.py'
adding 'dyndnsc/plugins/base.py'
adding 'dyndnsc/plugins/builtin.py'
adding 'dyndnsc/plugins/manager.py'
adding 'dyndnsc/plugins/notify/__init__.py'
adding 'dyndnsc/resources/__init__.py'
adding 'dyndnsc/resources/presets.ini'
adding 'dyndnsc/tests/__init__.py'
adding 'dyndnsc/tests/test_cli.py'
adding 'dyndnsc/tests/test_conf.py'
adding 'dyndnsc/tests/test_console_scripts.py'
adding 'dyndnsc/tests/test_core.py'
adding 'dyndnsc/tests/common/__init__.py'
adding 'dyndnsc/tests/common/test_dynamiccli.py'
adding 'dyndnsc/tests/common/test_subject.py'
adding 'dyndnsc/tests/detector/__init__.py'
adding 'dyndnsc/tests/detector/test_all.py'
adding 'dyndnsc/tests/detector/test_dnswanip.py'
adding 'dyndnsc/tests/detector/test_iface.py'
adding 'dyndnsc/tests/plugins/__init__.py'
adding 'dyndnsc/tests/plugins/test_base.py'
adding 'dyndnsc/tests/plugins/test_manager.py'
adding 'dyndnsc/tests/plugins/notify/__init__.py'
adding 'dyndnsc/tests/resources/__init__.py'
adding 'dyndnsc/tests/resources/test_resources.py'
adding 'dyndnsc/tests/updater/__init__.py'
adding 'dyndnsc/tests/updater/test_afraid.py'
adding 'dyndnsc/tests/updater/test_all.py'
adding 'dyndnsc/tests/updater/test_dnsimple.py'
adding 'dyndnsc/tests/updater/test_duckdns.py'
adding 'dyndnsc/tests/updater/test_dyndns2.py'
adding 'dyndnsc/updater/__init__.py'
adding 'dyndnsc/updater/afraid.py'
adding 'dyndnsc/updater/base.py'
adding 'dyndnsc/updater/builtin.py'
adding 'dyndnsc/updater/dnsimple.py'
adding 'dyndnsc/updater/duckdns.py'
adding 'dyndnsc/updater/dummy.py'
adding 'dyndnsc/updater/dyndns2.py'
adding 'dyndnsc/updater/manager.py'
adding 'dyndnsc-0.6.2.dev0.dist-info/licenses/AUTHORS'
adding 'dyndnsc-0.6.2.dev0.dist-info/licenses/LICENSE'
adding 'dyndnsc-0.6.2.dev0.dist-info/METADATA'
adding 'dyndnsc-0.6.2.dev0.dist-info/WHEEL'
adding 'dyndnsc-0.6.2.dev0.dist-info/entry_points.txt'
adding 'dyndnsc-0.6.2.dev0.dist-info/top_level.txt'
adding 'dyndnsc-0.6.2.dev0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mdyndnsc-0.6.2.dev0-py2.py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for dyndnsc-0.6.2.dev0-py2.py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed dyndnsc-0.6.2.dev0-py2.py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/8qjysj3zbszhy1hbm2gybvjr5xsb2w7z-dyndnsc-0.6.1-unstable-2024-02-25
checking for references to /build/ in /nix/store/8qjysj3zbszhy1hbm2gybvjr5xsb2w7z-dyndnsc-0.6.1-unstable-2024-02-25...
patching script interpreter paths in /nix/store/8qjysj3zbszhy1hbm2gybvjr5xsb2w7z-dyndnsc-0.6.1-unstable-2024-02-25
stripping (with command strip and flags -S -p) in /nix/store/8qjysj3zbszhy1hbm2gybvjr5xsb2w7z-dyndnsc-0.6.1-unstable-2024-02-25/lib /nix/store/8qjysj3zbszhy1hbm2gybvjr5xsb2w7z-dyndnsc-0.6.1-unstable-2024-02-25/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/5vpm6qzzmh9x9pmhgd534rcaffhm3nc7-dyndnsc-0.6.1-unstable-2024-02-25-dist
checking for references to /build/ in /nix/store/5vpm6qzzmh9x9pmhgd534rcaffhm3nc7-dyndnsc-0.6.1-unstable-2024-02-25-dist...
patching script interpreter paths in /nix/store/5vpm6qzzmh9x9pmhgd534rcaffhm3nc7-dyndnsc-0.6.1-unstable-2024-02-25-dist
Rewriting #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14 to #!/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7
wrapping `/nix/store/8qjysj3zbszhy1hbm2gybvjr5xsb2w7z-dyndnsc-0.6.1-unstable-2024-02-25/bin/dyndnsc'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(dnswanip\)\ and\ not\ \(test_null_dummy\)
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.14.7, pytest-9.1.1, pluggy-1.6.0
rootdir: /build/source
configfile: setup.cfg
plugins: console-scripts-1.4.1, anyio-4.14.2
collected 44 items / 3 errors / 6 deselected / 38 selected                     [0m

==================================== ERRORS ====================================
[31m[1m__________ ERROR collecting dyndnsc/tests/resources/test_resources.py __________[0m
[31mImportError while importing test module '/build/source/dyndnsc/tests/resources/test_resources.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dyndnsc/tests/resources/test_resources.py:8: in <module>
    from dyndnsc.resources import get_filename, get_stream, get_string, exists, PRESETS_INI
dyndnsc/resources/__init__.py:9: in <module>
    from pkg_resources import resource_stream as _resstream  # @UnresolvedImport
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named 'pkg_resources'[0m
[31m[1m__________________ ERROR collecting dyndnsc/tests/test_cli.py __________________[0m
[31mImportError while importing test module '/build/source/dyndnsc/tests/test_cli.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dyndnsc/tests/test_cli.py:11: in <module>
    from dyndnsc import cli
dyndnsc/cli.py:18: in <module>
    from .conf import get_configuration, collect_config
dyndnsc/conf.py:10: in <module>
    from .resources import get_filename, PRESETS_INI
dyndnsc/resources/__init__.py:9: in <module>
    from pkg_resources import resource_stream as _resstream  # @UnresolvedImport
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named 'pkg_resources'[0m
[31m[1m_________________ ERROR collecting dyndnsc/tests/test_conf.py __________________[0m
[31mImportError while importing test module '/build/source/dyndnsc/tests/test_conf.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
dyndnsc/tests/test_conf.py:10: in <module>
    from dyndnsc.conf import get_configuration, collect_config
dyndnsc/conf.py:10: in <module>
    from .resources import get_filename, PRESETS_INI
dyndnsc/resources/__init__.py:9: in <module>
    from pkg_resources import resource_stream as _resstream  # @UnresolvedImport
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   ModuleNotFoundError: No module named 'pkg_resources'[0m
[36m[1m=========================== short test summary info ============================[0m
[31mERROR[0m dyndnsc/tests/resources/test_resources.py
[31mERROR[0m dyndnsc/tests/test_cli.py
[31mERROR[0m dyndnsc/tests/test_conf.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
[31m======================= [33m6 deselected[0m, [31m[1m3 errors[0m[31m in 0.84s[0m[31m ========================[0m
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.11 (Zokor), 26.11.20260911.eaad089`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/jr0crp0if9q7yxisyzx7nzx53ay7p2bz-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/563017
