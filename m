From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tornado: 6.5.1 -> 6.5.2
Date: Fri, 07 Nov 2025 21:02:25 +0000
Message-ID: <459387.r3436395318@nixpkgs.nixlore.dev>
In-Reply-To: <459387@nixpkgs.nixlore.dev>
References: <459387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459387#pullrequestreview-3436395318
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I can't reproduce the build failure in #451233, but this PR fails to build for me:

nix log /nix/store/yr2cfi7mfh5s9jhmj6j6ja3syzh107nq-python3.11-tornado-6.5.2.drv
```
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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rrla9w7afy2pqvrhgg36myyy7gn3ddvc-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tox.ini"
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
[1m* Getting build dependencies for wheel...[0m
/nix/store/yzmk4f3193y37va67ci2p7w4aaic42jp-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating tornado.egg-info
writing tornado.egg-info/PKG-INFO
writing dependency_links to tornado.egg-info/dependency_links.txt
writing top-level names to tornado.egg-info/top_level.txt
writing manifest file 'tornado.egg-info/SOURCES.txt'
reading manifest file 'tornado.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/build'
warning: no files found matching 'tornado/test/README'
adding license file 'LICENSE'
writing manifest file 'tornado.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/yzmk4f3193y37va67ci2p7w4aaic42jp-python3.11-setuptools-80.9.0/lib/python3.11/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: Apache Software License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib.linux-x86_64-cpython-311/tornado
copying tornado/autoreload.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/simple_httpclient.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/gen.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/locale.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/testing.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/escape.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/locks.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/websocket.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/ioloop.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/log.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/netutil.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/routing.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/process.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/httpserver.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/_locale_data.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/tcpserver.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/options.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/template.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/auth.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/iostream.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/httpclient.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/wsgi.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/concurrent.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/tcpclient.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/curl_httpclient.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/__init__.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/web.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/queues.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/httputil.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/http1connection.py -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/util.py -> build/lib.linux-x86_64-cpython-311/tornado
creating build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/websocket_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/netutil_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/locale_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/iostream_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/tcpserver_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/auth_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/httputil_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/web_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/wsgi_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/queues_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/ioloop_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/circlerefs_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/template_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/options_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/httpclient_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/curl_httpclient_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/asyncio_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/concurrent_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/gen_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/import_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/autoreload_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/twisted_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/testing_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/http1connection_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/__main__.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/tcpclient_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/runtests.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/resolve_test_helper.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/log_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/locks_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/routing_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/util_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/escape_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/__init__.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/process_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/httpserver_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/simple_httpclient_test.py -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/util.py -> build/lib.linux-x86_64-cpython-311/tornado/test
creating build/lib.linux-x86_64-cpython-311/tornado/platform
copying tornado/platform/caresresolver.py -> build/lib.linux-x86_64-cpython-311/tornado/platform
copying tornado/platform/__init__.py -> build/lib.linux-x86_64-cpython-311/tornado/platform
copying tornado/platform/twisted.py -> build/lib.linux-x86_64-cpython-311/tornado/platform
copying tornado/platform/asyncio.py -> build/lib.linux-x86_64-cpython-311/tornado/platform
copying tornado/__init__.pyi -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/speedups.pyi -> build/lib.linux-x86_64-cpython-311/tornado
copying tornado/py.typed -> build/lib.linux-x86_64-cpython-311/tornado
creating build/lib.linux-x86_64-cpython-311/tornado/test/csv_translations
copying tornado/test/csv_translations/fr_FR.csv -> build/lib.linux-x86_64-cpython-311/tornado/test/csv_translations
creating build/lib.linux-x86_64-cpython-311/tornado/test/gettext_translations/fr_FR/LC_MESSAGES
copying tornado/test/gettext_translations/fr_FR/LC_MESSAGES/tornado_test.mo -> build/lib.linux-x86_64-cpython-311/tornado/test/gettext_translations/fr_FR/LC_MESSAGES
copying tornado/test/gettext_translations/fr_FR/LC_MESSAGES/tornado_test.po -> build/lib.linux-x86_64-cpython-311/tornado/test/gettext_translations/fr_FR/LC_MESSAGES
copying tornado/test/options_test.cfg -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/options_test_types.cfg -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/options_test_types_str.cfg -> build/lib.linux-x86_64-cpython-311/tornado/test
creating build/lib.linux-x86_64-cpython-311/tornado/test/static
copying tornado/test/static/robots.txt -> build/lib.linux-x86_64-cpython-311/tornado/test/static
copying tornado/test/static/sample.xml -> build/lib.linux-x86_64-cpython-311/tornado/test/static
copying tornado/test/static/sample.xml.gz -> build/lib.linux-x86_64-cpython-311/tornado/test/static
copying tornado/test/static/sample.xml.bz2 -> build/lib.linux-x86_64-cpython-311/tornado/test/static
creating build/lib.linux-x86_64-cpython-311/tornado/test/static/dir
copying tornado/test/static/dir/index.html -> build/lib.linux-x86_64-cpython-311/tornado/test/static/dir
copying tornado/test/static_foo.txt -> build/lib.linux-x86_64-cpython-311/tornado/test
creating build/lib.linux-x86_64-cpython-311/tornado/test/templates
copying tornado/test/templates/utf8.html -> build/lib.linux-x86_64-cpython-311/tornado/test/templates
copying tornado/test/test.crt -> build/lib.linux-x86_64-cpython-311/tornado/test
copying tornado/test/test.key -> build/lib.linux-x86_64-cpython-311/tornado/test
running build_ext
building 'tornado.speedups' extension
creating build/temp.linux-x86_64-cpython-311/tornado
gcc -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -I/nix/store/dls9rzdxz4i9qashjqpwaracg27g00q1-libxcrypt-4.5.0/include -fPIC -DPy_LIMITED_API=0x03090000 -I/nix/store/lmlpgmc4r9fmms2y94mc8f6h50yakil1-python3-3.11.14/include/python3.11 -c tornado/speedups.c -o build/temp.linux-x86_64-cpython-311/tornado/speedups.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/dls9rzdxz4i9qashjqpwaracg27g00q1-libxcrypt-4.5.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.83/lib -L/nix/store/m43d8ib1vganwy7wz6awl61s0d13vrql-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.2-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/dls9rzdxz4i9qashjqpwaracg27g00q1-libxcrypt-4.5.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.83/lib -L/nix/store/m43d8ib1vganwy7wz6awl61s0d13vrql-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.linux-x86_64-cpython-311/tornado/speedups.o -L/nix/store/lmlpgmc4r9fmms2y94mc8f6h50yakil1-python3-3.11.14/lib -o build/lib.linux-x86_64-cpython-311/tornado/speedups.abi3.so
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/tornado
copying build/lib.linux-x86_64-cpython-311/tornado/autoreload.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/simple_httpclient.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/gen.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/locale.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/testing.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/escape.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/locks.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/websocket.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/speedups.abi3.so -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/ioloop.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/log.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/__init__.pyi -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/netutil.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/routing.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/process.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/httpserver.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/_locale_data.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/tcpserver.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/options.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/template.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/auth.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/iostream.py -> build/bdist.linux-x86_64/wheel/./tornado
creating build/bdist.linux-x86_64/wheel/tornado/platform
copying build/lib.linux-x86_64-cpython-311/tornado/platform/caresresolver.py -> build/bdist.linux-x86_64/wheel/./tornado/platform
copying build/lib.linux-x86_64-cpython-311/tornado/platform/__init__.py -> build/bdist.linux-x86_64/wheel/./tornado/platform
copying build/lib.linux-x86_64-cpython-311/tornado/platform/twisted.py -> build/bdist.linux-x86_64/wheel/./tornado/platform
copying build/lib.linux-x86_64-cpython-311/tornado/platform/asyncio.py -> build/bdist.linux-x86_64/wheel/./tornado/platform
copying build/lib.linux-x86_64-cpython-311/tornado/httpclient.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/wsgi.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/py.typed -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/concurrent.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/tcpclient.py -> build/bdist.linux-x86_64/wheel/./tornado
creating build/bdist.linux-x86_64/wheel/tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/websocket_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/options_test.cfg -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/netutil_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/locale_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/test.key -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/iostream_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/tcpserver_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/auth_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/httputil_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/web_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/wsgi_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/queues_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/ioloop_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/circlerefs_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/template_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
creating build/bdist.linux-x86_64/wheel/tornado/test/templates
copying build/lib.linux-x86_64-cpython-311/tornado/test/templates/utf8.html -> build/bdist.linux-x86_64/wheel/./tornado/test/templates
copying build/lib.linux-x86_64-cpython-311/tornado/test/test.crt -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/options_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/httpclient_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/options_test_types_str.cfg -> build/bdist.linux-x86_64/wheel/./tornado/test
creating build/bdist.linux-x86_64/wheel/tornado/test/csv_translations
copying build/lib.linux-x86_64-cpython-311/tornado/test/csv_translations/fr_FR.csv -> build/bdist.linux-x86_64/wheel/./tornado/test/csv_translations
copying build/lib.linux-x86_64-cpython-311/tornado/test/curl_httpclient_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
creating build/bdist.linux-x86_64/wheel/tornado/test/gettext_translations
creating build/bdist.linux-x86_64/wheel/tornado/test/gettext_translations/fr_FR
creating build/bdist.linux-x86_64/wheel/tornado/test/gettext_translations/fr_FR/LC_MESSAGES
copying build/lib.linux-x86_64-cpython-311/tornado/test/gettext_translations/fr_FR/LC_MESSAGES/tornado_test.mo -> build/bdist.linux-x86_64/wheel/./tornado/test/gettext_translations/fr_FR/LC_MESSAGES
copying build/lib.linux-x86_64-cpython-311/tornado/test/gettext_translations/fr_FR/LC_MESSAGES/tornado_test.po -> build/bdist.linux-x86_64/wheel/./tornado/test/gettext_translations/fr_FR/LC_MESSAGES
copying build/lib.linux-x86_64-cpython-311/tornado/test/asyncio_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
creating build/bdist.linux-x86_64/wheel/tornado/test/static
copying build/lib.linux-x86_64-cpython-311/tornado/test/static/sample.xml.bz2 -> build/bdist.linux-x86_64/wheel/./tornado/test/static
copying build/lib.linux-x86_64-cpython-311/tornado/test/static/sample.xml.gz -> build/bdist.linux-x86_64/wheel/./tornado/test/static
copying build/lib.linux-x86_64-cpython-311/tornado/test/static/robots.txt -> build/bdist.linux-x86_64/wheel/./tornado/test/static
creating build/bdist.linux-x86_64/wheel/tornado/test/static/dir
copying build/lib.linux-x86_64-cpython-311/tornado/test/static/dir/index.html -> build/bdist.linux-x86_64/wheel/./tornado/test/static/dir
copying build/lib.linux-x86_64-cpython-311/tornado/test/static/sample.xml -> build/bdist.linux-x86_64/wheel/./tornado/test/static
copying build/lib.linux-x86_64-cpython-311/tornado/test/concurrent_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/gen_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/import_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/autoreload_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/twisted_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/testing_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/http1connection_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/static_foo.txt -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/__main__.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/tcpclient_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/runtests.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/options_test_types.cfg -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/resolve_test_helper.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/log_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/locks_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/routing_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/util_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/escape_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/__init__.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/process_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/httpserver_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/simple_httpclient_test.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/test/util.py -> build/bdist.linux-x86_64/wheel/./tornado/test
copying build/lib.linux-x86_64-cpython-311/tornado/curl_httpclient.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/__init__.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/speedups.pyi -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/web.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/queues.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/httputil.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/http1connection.py -> build/bdist.linux-x86_64/wheel/./tornado
copying build/lib.linux-x86_64-cpython-311/tornado/util.py -> build/bdist.linux-x86_64/wheel/./tornado
running install_egg_info
running egg_info
writing tornado.egg-info/PKG-INFO
writing dependency_links to tornado.egg-info/dependency_links.txt
writing top-level names to tornado.egg-info/top_level.txt
reading manifest file 'tornado.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
no previously-included directories found matching 'docs/build'
warning: no files found matching 'tornado/test/README'
adding license file 'LICENSE'
writing manifest file 'tornado.egg-info/SOURCES.txt'
Copying tornado.egg-info to build/bdist.linux-x86_64/wheel/./tornado-6.5.2-py3.11.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/tornado-6.5.2.dist-info/WHEEL
creating '/build/source/dist/.tmp-8p8hdnw3/tornado-6.5.2-cp39-abi3-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'tornado/__init__.py'
adding 'tornado/__init__.pyi'
adding 'tornado/_locale_data.py'
adding 'tornado/auth.py'
adding 'tornado/autoreload.py'
adding 'tornado/concurrent.py'
adding 'tornado/curl_httpclient.py'
adding 'tornado/escape.py'
adding 'tornado/gen.py'
adding 'tornado/http1connection.py'
adding 'tornado/httpclient.py'
adding 'tornado/httpserver.py'
adding 'tornado/httputil.py'
adding 'tornado/ioloop.py'
adding 'tornado/iostream.py'
adding 'tornado/locale.py'
adding 'tornado/locks.py'
adding 'tornado/log.py'
adding 'tornado/netutil.py'
adding 'tornado/options.py'
adding 'tornado/process.py'
adding 'tornado/py.typed'
adding 'tornado/queues.py'
adding 'tornado/routing.py'
adding 'tornado/simple_httpclient.py'
adding 'tornado/speedups.abi3.so'
adding 'tornado/speedups.pyi'
adding 'tornado/tcpclient.py'
adding 'tornado/tcpserver.py'
adding 'tornado/template.py'
adding 'tornado/testing.py'
adding 'tornado/util.py'
adding 'tornado/web.py'
adding 'tornado/websocket.py'
adding 'tornado/wsgi.py'
adding 'tornado/platform/__init__.py'
adding 'tornado/platform/asyncio.py'
adding 'tornado/platform/caresresolver.py'
adding 'tornado/platform/twisted.py'
adding 'tornado/test/__init__.py'
adding 'tornado/test/__main__.py'
adding 'tornado/test/asyncio_test.py'
adding 'tornado/test/auth_test.py'
adding 'tornado/test/autoreload_test.py'
adding 'tornado/test/circlerefs_test.py'
adding 'tornado/test/concurrent_test.py'
adding 'tornado/test/curl_httpclient_test.py'
adding 'tornado/test/escape_test.py'
adding 'tornado/test/gen_test.py'
adding 'tornado/test/http1connection_test.py'
adding 'tornado/test/httpclient_test.py'
adding 'tornado/test/httpserver_test.py'
adding 'tornado/test/httputil_test.py'
adding 'tornado/test/import_test.py'
adding 'tornado/test/ioloop_test.py'
adding 'tornado/test/iostream_test.py'
adding 'tornado/test/locale_test.py'
adding 'tornado/test/locks_test.py'
adding 'tornado/test/log_test.py'
adding 'tornado/test/netutil_test.py'
adding 'tornado/test/options_test.cfg'
adding 'tornado/test/options_test.py'
adding 'tornado/test/options_test_types.cfg'
adding 'tornado/test/options_test_types_str.cfg'
adding 'tornado/test/process_test.py'
adding 'tornado/test/queues_test.py'
adding 'tornado/test/resolve_test_helper.py'
adding 'tornado/test/routing_test.py'
adding 'tornado/test/runtests.py'
adding 'tornado/test/simple_httpclient_test.py'
adding 'tornado/test/static_foo.txt'
adding 'tornado/test/tcpclient_test.py'
adding 'tornado/test/tcpserver_test.py'
adding 'tornado/test/template_test.py'
adding 'tornado/test/test.crt'
adding 'tornado/test/test.key'
adding 'tornado/test/testing_test.py'
adding 'tornado/test/twisted_test.py'
adding 'tornado/test/util.py'
adding 'tornado/test/util_test.py'
adding 'tornado/test/web_test.py'
adding 'tornado/test/websocket_test.py'
adding 'tornado/test/wsgi_test.py'
adding 'tornado/test/csv_translations/fr_FR.csv'
adding 'tornado/test/gettext_translations/fr_FR/LC_MESSAGES/tornado_test.mo'
adding 'tornado/test/gettext_translations/fr_FR/LC_MESSAGES/tornado_test.po'
adding 'tornado/test/static/robots.txt'
adding 'tornado/test/static/sample.xml'
adding 'tornado/test/static/sample.xml.bz2'
adding 'tornado/test/static/sample.xml.gz'
adding 'tornado/test/static/dir/index.html'
adding 'tornado/test/templates/utf8.html'
adding 'tornado-6.5.2.dist-info/licenses/LICENSE'
adding 'tornado-6.5.2.dist-info/METADATA'
adding 'tornado-6.5.2.dist-info/WHEEL'
adding 'tornado-6.5.2.dist-info/top_level.txt'
adding 'tornado-6.5.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mtornado-6.5.2-cp39-abi3-linux_x86_64.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tornado-6.5.2-cp39-abi3-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed tornado-6.5.2-cp39-abi3-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/q4iv1hwd5nxy2aqr7h5yy5jlnrfgdbyv-python3.11-tornado-6.5.2
shrinking /nix/store/q4iv1hwd5nxy2aqr7h5yy5jlnrfgdbyv-python3.11-tornado-6.5.2/lib/python3.11/site-packages/tornado/speedups.abi3.so
checking for references to /build/ in /nix/store/q4iv1hwd5nxy2aqr7h5yy5jlnrfgdbyv-python3.11-tornado-6.5.2...
patching script interpreter paths in /nix/store/q4iv1hwd5nxy2aqr7h5yy5jlnrfgdbyv-python3.11-tornado-6.5.2
stripping (with command strip and flags -S -p) in  /nix/store/q4iv1hwd5nxy2aqr7h5yy5jlnrfgdbyv-python3.11-tornado-6.5.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/k40y4j3c0lkiqx43zmrsy0x85g7s8i2n-python3.11-tornado-6.5.2-dist
checking for references to /build/ in /nix/store/k40y4j3c0lkiqx43zmrsy0x85g7s8i2n-python3.11-tornado-6.5.2-dist...
patching script interpreter paths in /nix/store/k40y4j3c0lkiqx43zmrsy0x85g7s8i2n-python3.11-tornado-6.5.2-dist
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
Check whether the following modules can be imported: tornado
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=maint/test
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.11.14, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
[1mcollecting ... [0m[1m
collecting 0 items                                                             [0m[1m
collecting 0 items                                                             [0m[1m
collecting 13 items                                                            [0m[1m
collecting 42 items                                                            [0m[1m
collecting 53 items                                                            [0m[1m
collecting 108 items                                                           [0m[1m
collecting 241 items                                                           [0m[1m
collecting 302 items                                                           [0m[1m
collecting 371 items                                                           [0m[1m
collecting 737 items                                                           [0m[1m
collecting 1049 items                                                          [0m[1m
collecting 1167 items                                                          [0m[1m
collecting 1244 items                                                          [0m[1m
collecting 1300 items                                                          [0m[1m
collected 1306 items                                                           [0m

tornado/test/asyncio_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                               [  0%][0m
tornado/test/auth_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33m                            [  2%][0m
tornado/test/autoreload_test.py [31mF[0m[32m.[0m[31mF[0m[31mF[0m[31m                                     [  2%][0m
tornado/test/circlerefs_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                   [  3%][0m
tornado/test/concurrent_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                              [  4%][0m
tornado/test/curl_httpclient_test.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m [  6%]
[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m                                                                [  7%][0m
tornado/test/escape_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                  [  8%][0m
tornado/test/gen_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 11%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                [ 13%][0m
tornado/test/http1connection_test.py [32m.[0m[31m                                   [ 13%][0m
tornado/test/httpclient_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 16%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                     [ 18%][0m
tornado/test/httpserver_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 21%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                      [ 24%][0m
tornado/test/httputil_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 27%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[31m                                                               [ 28%][0m
tornado/test/import_test.py [32m.[0m[32m.[0m[32m.[0m[31m                                          [ 28%][0m
tornado/test/ioloop_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 31%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                               [ 32%][0m
tornado/test/iostream_test.py [33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[31m [ 35%]
[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 41%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 46%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                        [ 48%][0m
tornado/test/locale_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                     [ 48%][0m
tornado/test/locks_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m      [ 51%][0m
tornado/test/log_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                 [ 52%][0m
tornado/test/netutil_test.py [33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[31m                               [ 53%][0m
tornado/test/options_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                    [ 55%][0m
tornado/test/process_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                   [ 56%][0m
tornado/test/queues_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m    [ 59%][0m
tornado/test/routing_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                      [ 60%][0m
tornado/test/simple_httpclient_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 62%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 68%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                       [ 70%][0m
tornado/test/tcpclient_test.py [32m.[0m[32m.[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m            [ 72%][0m
tornado/test/tcpserver_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                  [ 73%][0m
tornado/test/template_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 76%]
[0m[32m.[0m[31m                                                                        [ 76%][0m
tornado/test/testing_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                       [ 78%][0m
tornado/test/twisted_test.py [33ms[0m[33ms[0m[31m                                          [ 78%][0m
tornado/test/util_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                         [ 80%][0m
tornado/test/web_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 83%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[31m [ 89%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m [ 94%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                                     [ 95%][0m
tornado/test/websocket_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[33ms[0m[33ms[0m[33ms[0m[32m.[0m[32m.[0m[31m [ 98%]
[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[33ms[0m[32m.[0m[33ms[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                          [ 99%][0m
tornado/test/wsgi_test.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                         [100%][0m

=================================== FAILURES ===================================
[31m[1m__________________________ AutoreloadTest.test_reload __________________________[0m

self = <tornado.test.autoreload_test.AutoreloadTest testMethod=test_reload>

    [0m    [94mdef[39;49;00m[90m [39;49;00m[92mtest_reload[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
            main = [33m"""[39;49;00m[33m\[39;49;00m
    [33mimport sys[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33m# In module mode, the path is set to the parent directory and we can import testapp.[39;49;00m[33m[39;49;00m
    [33mtry:[39;49;00m[33m[39;49;00m
    [33m    import testapp[39;49;00m[33m[39;49;00m
    [33mexcept ImportError:[39;49;00m[33m[39;49;00m
    [33m    print([39;49;00m[33m"[39;49;00m[33mimport testapp failed[39;49;00m[33m"[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33melse:[39;49;00m[33m[39;49;00m
    [33m    print([39;49;00m[33m"[39;49;00m[33mimport testapp succeeded[39;49;00m[33m"[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33mspec = getattr(sys.modules[__name__], [39;49;00m[33m'[39;49;00m[33m__spec__[39;49;00m[33m'[39;49;00m[33m, None)[39;49;00m[33m[39;49;00m
    [33mprint(f[39;49;00m[33m"[39;49;00m[33mStarting [39;49;00m[33m{[39;49;00m[33m__name__=}, __spec__.name=[39;49;00m[33m{[39;49;00m[33mgetattr(spec, [39;49;00m[33m'[39;49;00m[33mname[39;49;00m[33m'[39;49;00m[33m, None)}[39;49;00m[33m"[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33mexec(open([39;49;00m[33m"[39;49;00m[33mrun_twice_magic.py[39;49;00m[33m"[39;49;00m[33m, encoding=[39;49;00m[33m"[39;49;00m[33mutf-8[39;49;00m[33m"[39;49;00m[33m).read())[39;49;00m[33m[39;49;00m
    [33m"""[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
            [90m# Create temporary test application[39;49;00m[90m[39;49;00m
            [96mself[39;49;00m.write_files([90m[39;49;00m
                {[90m[39;49;00m
                    [33m"[39;49;00m[33mtestapp[39;49;00m[33m"[39;49;00m: {[90m[39;49;00m
                        [33m"[39;49;00m[33m__init__.py[39;49;00m[33m"[39;49;00m: [33m"[39;49;00m[33m"[39;49;00m,[90m[39;49;00m
                        [33m"[39;49;00m[33m__main__.py[39;49;00m[33m"[39;49;00m: main,[90m[39;49;00m
                    },[90m[39;49;00m
                }[90m[39;49;00m
            )[90m[39;49;00m
    [90m[39;49;00m
            [90m# The autoreload wrapper should support all the same modes as the python interpreter.[39;49;00m[90m[39;49;00m
            [90m# The wrapper itself should have no effect on this test so we try all modes with and[39;49;00m[90m[39;49;00m
            [90m# without it.[39;49;00m[90m[39;49;00m
            [94mfor[39;49;00m wrapper [95min[39;49;00m [[94mFalse[39;49;00m, [94mTrue[39;49;00m]:[90m[39;49;00m
                [94mwith[39;49;00m [96mself[39;49;00m.subTest(wrapper=wrapper):[90m[39;49;00m
                    [94mwith[39;49;00m [96mself[39;49;00m.subTest(mode=[33m"[39;49;00m[33mmodule[39;49;00m[33m"[39;49;00m):[90m[39;49;00m
                        [94mif[39;49;00m wrapper:[90m[39;49;00m
                            base_args = [sys.executable, [33m"[39;49;00m[33m-m[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mtornado.autoreload[39;49;00m[33m"[39;49;00m][90m[39;49;00m
                        [94melse[39;49;00m:[90m[39;49;00m
                            base_args = [sys.executable][90m[39;49;00m
                        [90m# In module mode, the path is set to the parent directory and we can import[39;49;00m[90m[39;49;00m
                        [90m# testapp. Also, the __spec__.name is set to the fully qualified module name.[39;49;00m[90m[39;49;00m
>                       out = [96mself[39;49;00m.run_subprocess(base_args + [[33m"[39;49;00m[33m-m[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mtestapp[39;49;00m[33m"[39;49;00m])[90m[39;49;00m
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtornado/test/autoreload_test.py[0m:146: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tornado.test.autoreload_test.AutoreloadTest testMethod=test_reload>
args = ['/nix/store/lmlpgmc4r9fmms2y94mc8f6h50yakil1-python3-3.11.14/bin/python3.11', '-m', 'testapp']

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mrun_subprocess[39;49;00m([96mself[39;49;00m, args):[90m[39;49;00m
        [90m# Make sure the tornado module under test is available to the test[39;49;00m[90m[39;49;00m
        [90m# application[39;49;00m[90m[39;49;00m
        parts = [os.getcwd()][90m[39;49;00m
        [94mif[39;49;00m [33m"[39;49;00m[33mPYTHONPATH[39;49;00m[33m"[39;49;00m [95min[39;49;00m os.environ:[90m[39;49;00m
            parts += [[90m[39;49;00m
                os.path.join(os.getcwd(), part)[90m[39;49;00m
                [94mfor[39;49;00m part [95min[39;49;00m os.environ[[33m"[39;49;00m[33mPYTHONPATH[39;49;00m[33m"[39;49;00m].split(os.pathsep)[90m[39;49;00m
            ][90m[39;49;00m
        pythonpath = os.pathsep.join(parts)[90m[39;49;00m
    [90m[39;49;00m
        p = Popen([90m[39;49;00m
            args,[90m[39;49;00m
            stdout=subprocess.PIPE,[90m[39;49;00m
            env=[96mdict[39;49;00m(os.environ, PYTHONPATH=pythonpath),[90m[39;49;00m
            cwd=[96mself[39;49;00m.path,[90m[39;49;00m
            universal_newlines=[94mTrue[39;49;00m,[90m[39;49;00m
            encoding=[33m"[39;49;00m[33mutf-8[39;49;00m[33m"[39;49;00m,[90m[39;49;00m
        )[90m[39;49;00m
    [90m[39;49;00m
        [90m# This timeout needs to be fairly generous for pypy due to jit[39;49;00m[90m[39;49;00m
        [90m# warmup costs.[39;49;00m[90m[39;49;00m
        [94mfor[39;49;00m i [95min[39;49;00m [96mrange[39;49;00m([94m40[39;49;00m):[90m[39;49;00m
            [94mif[39;49;00m p.poll() [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m:[90m[39;49;00m
                [94mbreak[39;49;00m[90m[39;49;00m
            time.sleep([94m0.1[39;49;00m)[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            p.kill()[90m[39;49;00m
>           [94mraise[39;49;00m [96mException[39;49;00m([33m"[39;49;00m[33msubprocess failed to terminate[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
[1m[31mE           Exception: subprocess failed to terminate[0m

[1m[31mtornado/test/autoreload_test.py[0m:101: Exception
[31m[1m_______________ AutoreloadTest.test_reload_wrapper_preservation ________________[0m

self = <tornado.test.autoreload_test.AutoreloadTest testMethod=test_reload_wrapper_preservation>

    [0m    [94mdef[39;49;00m[90m [39;49;00m[92mtest_reload_wrapper_preservation[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
            [90m# This test verifies that when `python -m tornado.autoreload`[39;49;00m[90m[39;49;00m
            [90m# is used on an application that also has an internal[39;49;00m[90m[39;49;00m
            [90m# autoreload, the reload wrapper is preserved on restart.[39;49;00m[90m[39;49;00m
            main = [33m"""[39;49;00m[33m\[39;49;00m
    [33mimport sys[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33m# This import will fail if path is not set up correctly[39;49;00m[33m[39;49;00m
    [33mimport testapp[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33mif [39;49;00m[33m'[39;49;00m[33mtornado.autoreload[39;49;00m[33m'[39;49;00m[33m not in sys.modules:[39;49;00m[33m[39;49;00m
    [33m    raise Exception([39;49;00m[33m'[39;49;00m[33mstarted without autoreload wrapper[39;49;00m[33m'[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33mprint([39;49;00m[33m'[39;49;00m[33mStarting[39;49;00m[33m'[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33mexec(open([39;49;00m[33m"[39;49;00m[33mrun_twice_magic.py[39;49;00m[33m"[39;49;00m[33m, encoding=[39;49;00m[33m"[39;49;00m[33mutf-8[39;49;00m[33m"[39;49;00m[33m).read())[39;49;00m[33m[39;49;00m
    [33m"""[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
            [96mself[39;49;00m.write_files([90m[39;49;00m
                {[90m[39;49;00m
                    [33m"[39;49;00m[33mtestapp[39;49;00m[33m"[39;49;00m: {[90m[39;49;00m
                        [33m"[39;49;00m[33m__init__.py[39;49;00m[33m"[39;49;00m: [33m"[39;49;00m[33m"[39;49;00m,[90m[39;49;00m
                        [33m"[39;49;00m[33m__main__.py[39;49;00m[33m"[39;49;00m: main,[90m[39;49;00m
                    },[90m[39;49;00m
                }[90m[39;49;00m
            )[90m[39;49;00m
    [90m[39;49;00m
>           out = [96mself[39;49;00m.run_subprocess([90m[39;49;00m
                [sys.executable, [33m"[39;49;00m[33m-m[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mtornado.autoreload[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33m-m[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mtestapp[39;49;00m[33m"[39;49;00m][90m[39;49;00m
            )[90m[39;49;00m

[1m[31mtornado/test/autoreload_test.py[0m:214: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tornado.test.autoreload_test.AutoreloadTest testMethod=test_reload_wrapper_preservation>
args = ['/nix/store/lmlpgmc4r9fmms2y94mc8f6h50yakil1-python3-3.11.14/bin/python3.11', '-m', 'tornado.autoreload', '-m', 'testapp']

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mrun_subprocess[39;49;00m([96mself[39;49;00m, args):[90m[39;49;00m
        [90m# Make sure the tornado module under test is available to the test[39;49;00m[90m[39;49;00m
        [90m# application[39;49;00m[90m[39;49;00m
        parts = [os.getcwd()][90m[39;49;00m
        [94mif[39;49;00m [33m"[39;49;00m[33mPYTHONPATH[39;49;00m[33m"[39;49;00m [95min[39;49;00m os.environ:[90m[39;49;00m
            parts += [[90m[39;49;00m
                os.path.join(os.getcwd(), part)[90m[39;49;00m
                [94mfor[39;49;00m part [95min[39;49;00m os.environ[[33m"[39;49;00m[33mPYTHONPATH[39;49;00m[33m"[39;49;00m].split(os.pathsep)[90m[39;49;00m
            ][90m[39;49;00m
        pythonpath = os.pathsep.join(parts)[90m[39;49;00m
    [90m[39;49;00m
        p = Popen([90m[39;49;00m
            args,[90m[39;49;00m
            stdout=subprocess.PIPE,[90m[39;49;00m
            env=[96mdict[39;49;00m(os.environ, PYTHONPATH=pythonpath),[90m[39;49;00m
            cwd=[96mself[39;49;00m.path,[90m[39;49;00m
            universal_newlines=[94mTrue[39;49;00m,[90m[39;49;00m
            encoding=[33m"[39;49;00m[33mutf-8[39;49;00m[33m"[39;49;00m,[90m[39;49;00m
        )[90m[39;49;00m
    [90m[39;49;00m
        [90m# This timeout needs to be fairly generous for pypy due to jit[39;49;00m[90m[39;49;00m
        [90m# warmup costs.[39;49;00m[90m[39;49;00m
        [94mfor[39;49;00m i [95min[39;49;00m [96mrange[39;49;00m([94m40[39;49;00m):[90m[39;49;00m
            [94mif[39;49;00m p.poll() [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m:[90m[39;49;00m
                [94mbreak[39;49;00m[90m[39;49;00m
            time.sleep([94m0.1[39;49;00m)[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            p.kill()[90m[39;49;00m
>           [94mraise[39;49;00m [96mException[39;49;00m([33m"[39;49;00m[33msubprocess failed to terminate[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
[1m[31mE           Exception: subprocess failed to terminate[0m

[1m[31mtornado/test/autoreload_test.py[0m:101: Exception
[31m[1m_______________ AutoreloadTest.test_reload_wrapper_until_success _______________[0m

self = <tornado.test.autoreload_test.AutoreloadTest testMethod=test_reload_wrapper_until_success>

    [0m    [94mdef[39;49;00m[90m [39;49;00m[92mtest_reload_wrapper_until_success[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
            main = [33m"""[39;49;00m[33m\[39;49;00m
    [33mimport os[39;49;00m[33m[39;49;00m
    [33mimport sys[39;49;00m[33m[39;49;00m
    [33m[39;49;00m
    [33mif [39;49;00m[33m"[39;49;00m[33mTESTAPP_STARTED[39;49;00m[33m"[39;49;00m[33m in os.environ:[39;49;00m[33m[39;49;00m
    [33m    print([39;49;00m[33m"[39;49;00m[33mexiting cleanly[39;49;00m[33m"[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33m    sys.exit(0)[39;49;00m[33m[39;49;00m
    [33melse:[39;49;00m[33m[39;49;00m
    [33m    print([39;49;00m[33m"[39;49;00m[33mreloading[39;49;00m[33m"[39;49;00m[33m)[39;49;00m[33m[39;49;00m
    [33m    exec(open([39;49;00m[33m"[39;49;00m[33mrun_twice_magic.py[39;49;00m[33m"[39;49;00m[33m, encoding=[39;49;00m[33m"[39;49;00m[33mutf-8[39;49;00m[33m"[39;49;00m[33m).read())[39;49;00m[33m[39;49;00m
    [33m"""[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
            [90m# Create temporary test application[39;49;00m[90m[39;49;00m
            [96mself[39;49;00m.write_files({[33m"[39;49;00m[33mmain.py[39;49;00m[33m"[39;49;00m: main})[90m[39;49;00m
    [90m[39;49;00m
>           out = [96mself[39;49;00m.run_subprocess([90m[39;49;00m
                [sys.executable, [33m"[39;49;00m[33m-m[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mtornado.autoreload[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33m--until-success[39;49;00m[33m"[39;49;00m, [33m"[39;49;00m[33mmain.py[39;49;00m[33m"[39;49;00m][90m[39;49;00m
            )[90m[39;49;00m

[1m[31mtornado/test/autoreload_test.py[0m:264: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tornado.test.autoreload_test.AutoreloadTest testMethod=test_reload_wrapper_until_success>
args = ['/nix/store/lmlpgmc4r9fmms2y94mc8f6h50yakil1-python3-3.11.14/bin/python3.11', '-m', 'tornado.autoreload', '--until-success', 'main.py']

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mrun_subprocess[39;49;00m([96mself[39;49;00m, args):[90m[39;49;00m
        [90m# Make sure the tornado module under test is available to the test[39;49;00m[90m[39;49;00m
        [90m# application[39;49;00m[90m[39;49;00m
        parts = [os.getcwd()][90m[39;49;00m
        [94mif[39;49;00m [33m"[39;49;00m[33mPYTHONPATH[39;49;00m[33m"[39;49;00m [95min[39;49;00m os.environ:[90m[39;49;00m
            parts += [[90m[39;49;00m
                os.path.join(os.getcwd(), part)[90m[39;49;00m
                [94mfor[39;49;00m part [95min[39;49;00m os.environ[[33m"[39;49;00m[33mPYTHONPATH[39;49;00m[33m"[39;49;00m].split(os.pathsep)[90m[39;49;00m
            ][90m[39;49;00m
        pythonpath = os.pathsep.join(parts)[90m[39;49;00m
    [90m[39;49;00m
        p = Popen([90m[39;49;00m
            args,[90m[39;49;00m
            stdout=subprocess.PIPE,[90m[39;49;00m
            env=[96mdict[39;49;00m(os.environ, PYTHONPATH=pythonpath),[90m[39;49;00m
            cwd=[96mself[39;49;00m.path,[90m[39;49;00m
            universal_newlines=[94mTrue[39;49;00m,[90m[39;49;00m
            encoding=[33m"[39;49;00m[33mutf-8[39;49;00m[33m"[39;49;00m,[90m[39;49;00m
        )[90m[39;49;00m
    [90m[39;49;00m
        [90m# This timeout needs to be fairly generous for pypy due to jit[39;49;00m[90m[39;49;00m
        [90m# warmup costs.[39;49;00m[90m[39;49;00m
        [94mfor[39;49;00m i [95min[39;49;00m [96mrange[39;49;00m([94m40[39;49;00m):[90m[39;49;00m
            [94mif[39;49;00m p.poll() [95mis[39;49;00m [95mnot[39;49;00m [94mNone[39;49;00m:[90m[39;49;00m
                [94mbreak[39;49;00m[90m[39;49;00m
            time.sleep([94m0.1[39;49;00m)[90m[39;49;00m
        [94melse[39;49;00m:[90m[39;49;00m
            p.kill()[90m[39;49;00m
>           [94mraise[39;49;00m [96mException[39;49;00m([33m"[39;49;00m[33msubprocess failed to terminate[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
[1m[31mE           Exception: subprocess failed to terminate[0m

[1m[31mtornado/test/autoreload_test.py[0m:101: Exception
[31m[1m_____________________________ RunnerGCTest.test_gc _____________________________[0m

self = <tornado.test.gen_test.RunnerGCTest testMethod=test_gc>

    [0m[37m@gen_test[39;49;00m[90m[39;49;00m
    [94mdef[39;49;00m[90m [39;49;00m[92mtest_gc[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [90m# GitHub issue 1769: Runner objects can get GCed unexpectedly[39;49;00m[90m[39;49;00m
        [90m# while their future is alive.[39;49;00m[90m[39;49;00m
        weakref_scope = [[94mNone[39;49;00m]  [90m# type: List[Optional[weakref.ReferenceType]][39;49;00m[90m[39;49;00m
    [90m[39;49;00m
        [94mdef[39;49;00m[90m [39;49;00m[92mcallback[39;49;00m():[90m[39;49;00m
            gc.collect([94m2[39;49;00m)[90m[39;49;00m
            weakref_scope[[94m0[39;49;00m]().set_result([94m123[39;49;00m)  [90m# type: ignore[39;49;00m[90m[39;49;00m
    [90m[39;49;00m
        [37m@gen[39;49;00m.coroutine[90m[39;49;00m
        [94mdef[39;49;00m[90m [39;49;00m[92mtester[39;49;00m():[90m[39;49;00m
            fut = Future()  [90m# type: Future[int][39;49;00m[90m[39;49;00m
            weakref_scope[[94m0[39;49;00m] = weakref.ref(fut)[90m[39;49;00m
            [96mself[39;49;00m.io_loop.add_callback(callback)[90m[39;49;00m
            [94myield[39;49;00m fut[90m[39;49;00m
    [90m[39;49;00m
>       [94myield[39;49;00m gen.with_timeout(datetime.timedelta(seconds=[94m0.2[39;49;00m), tester())[90m[39;49;00m

[1m[31mtornado/test/gen_test.py[0m:964: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

self = <tornado.gen.Runner object at 0x7ffff55f7b90>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mrun[39;49;00m([96mself[39;49;00m) -> [94mNone[39;49;00m:[90m[39;49;00m
    [90m    [39;49;00m[33m"""Starts or resumes the generator, running until it reaches a[39;49;00m
    [33m    yield point that is not ready.[39;49;00m
    [33m    """[39;49;00m[90m[39;49;00m
        [94mif[39;49;00m [96mself[39;49;00m.running [95mor[39;49;00m [96mself[39;49;00m.finished:[90m[39;49;00m
            [94mreturn[39;49;00m[90m[39;49;00m
        [94mtry[39;49;00m:[90m[39;49;00m
            [96mself[39;49;00m.running = [94mTrue[39;49;00m[90m[39;49;00m
            [94mwhile[39;49;00m [94mTrue[39;49;00m:[90m[39;49;00m
                future = [96mself[39;49;00m.future[90m[39;49;00m
                [94mif[39;49;00m future [95mis[39;49;00m [94mNone[39;49;00m:[90m[39;49;00m
                    [94mraise[39;49;00m [96mException[39;49;00m([33m"[39;49;00m[33mNo pending future[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
                [94mif[39;49;00m [95mnot[39;49;00m future.done():[90m[39;49;00m
                    [94mreturn[39;49;00m[90m[39;49;00m
                [96mself[39;49;00m.future = [94mNone[39;49;00m[90m[39;49;00m
                [94mtry[39;49;00m:[90m[39;49;00m
                    [94mtry[39;49;00m:[90m[39;49;00m
>                       value = future.result()[90m[39;49;00m
                                ^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE                       TimeoutError: Timeout[0m

[1m[31mtornado/gen.py[0m:783: TimeoutError
[31m[1m______________________ ParseCookieTest.test_unquote_large ______________________[0m

self = <tornado.test.httputil_test.ParseCookieTest testMethod=test_unquote_large>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_unquote_large[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
        [90m# Adapted from[39;49;00m[90m[39;49;00m
        [90m# https://github.com/python/cpython/blob/dc7a2b6522ec7af41282bc34f405bee9b306d611/Lib/test/test_http_cookies.py#L87[39;49;00m[90m[39;49;00m
        [90m# Modified from that test because we handle semicolons differently from the stdlib.[39;49;00m[90m[39;49;00m
        [90m#[39;49;00m[90m[39;49;00m
        [90m# This is a performance regression test: prior to improvements in Tornado 6.4.2, this test[39;49;00m[90m[39;49;00m
        [90m# would take over a minute with n= 100k. Now it runs in tens of milliseconds.[39;49;00m[90m[39;49;00m
        n = [94m100000[39;49;00m[90m[39;49;00m
        [94mfor[39;49;00m encoded [95min[39;49;00m [33mr[39;49;00m[33m"[39;49;00m[33m\\[39;49;00m[33m"[39;49;00m, [33mr[39;49;00m[33m"[39;49;00m[33m\[39;49;00m[33m134[39;49;00m[33m"[39;49;00m:[90m[39;49;00m
            [94mwith[39;49;00m [96mself[39;49;00m.subTest(encoded):[90m[39;49;00m
                start = time.time()[90m[39;49;00m
                data = [33m'[39;49;00m[33ma=[39;49;00m[33m"[39;49;00m[33mb=[39;49;00m[33m'[39;49;00m + encoded * n + [33m'[39;49;00m[33m"[39;49;00m[33m'[39;49;00m[90m[39;49;00m
                value = parse_cookie(data)[[33m"[39;49;00m[33ma[39;49;00m[33m"[39;49;00m][90m[39;49;00m
                end = time.time()[90m[39;49;00m
                [96mself[39;49;00m.assertEqual(value[:[94m3[39;49;00m], [33m"[39;49;00m[33mb=[39;49;00m[33m\\[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
                [96mself[39;49;00m.assertEqual(value[-[94m3[39;49;00m:], [33m"[39;49;00m[33m\\[39;49;00m[33m\\[39;49;00m[33m\\[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
                [96mself[39;49;00m.assertEqual([96mlen[39;49;00m(value), n + [94m2[39;49;00m)[90m[39;49;00m
    [90m[39;49;00m
                [90m# Very loose performance check to avoid false positives[39;49;00m[90m[39;49;00m
>               [96mself[39;49;00m.assertLess(end - start, [94m1[39;49;00m, [33m"[39;49;00m[33mTest took too long[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
[1m[31mE               AssertionError: 1.3265295028686523 not less than 1 : Test took too long[0m

[1m[31mtornado/test/httputil_test.py[0m:670: AssertionError
[33m=============================== warnings summary ===============================[0m
tornado/test/tcpclient_test.py:40
  /build/source/tornado/test/tcpclient_test.py:40: PytestCollectionWarning: cannot collect test class 'TestTCPServer' because it has a __init__ constructor (from: tornado/test/tcpclient_test.py)
    class TestTCPServer(TCPServer):

tornado/test/util_test.py:43
  /build/source/tornado/test/util_test.py:43: PytestCollectionWarning: cannot collect test class 'TestConfigurable' because it has a __new__ constructor (from: tornado/test/util_test.py)
    class TestConfigurable(Configurable):

tornado/test/util_test.py:53
  /build/source/tornado/test/util_test.py:53: PytestCollectionWarning: cannot collect test class 'TestConfig1' because it has a __new__ constructor (from: tornado/test/util_test.py)
    class TestConfig1(TestConfigurable):

tornado/test/util_test.py:59
  /build/source/tornado/test/util_test.py:59: PytestCollectionWarning: cannot collect test class 'TestConfig2' because it has a __new__ constructor (from: tornado/test/util_test.py)
    class TestConfig2(TestConfigurable):

tornado/test/util_test.py:65
  /build/source/tornado/test/util_test.py:65: PytestCollectionWarning: cannot collect test class 'TestConfig3' because it has a __new__ constructor (from: tornado/test/util_test.py)
    class TestConfig3(TestConfigurable):

tornado/test/util_test.py:76
  /build/source/tornado/test/util_test.py:76: PytestCollectionWarning: cannot collect test class 'TestConfig3A' because it has a __new__ constructor (from: tornado/test/util_test.py)
    class TestConfig3A(TestConfig3):

tornado/test/util_test.py:81
  /build/source/tornado/test/util_test.py:81: PytestCollectionWarning: cannot collect test class 'TestConfig3B' because it has a __new__ constructor (from: tornado/test/util_test.py)
    class TestConfig3B(TestConfig3):

tornado/test/websocket_test.py:46
  /build/source/tornado/test/websocket_test.py:46: PytestCollectionWarning: cannot collect test class 'TestWebSocketHandler' because it has a __init__ constructor (from: tornado/test/websocket_test.py)
    class TestWebSocketHandler(WebSocketHandler):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m tornado/test/autoreload_test.py::[1mAutoreloadTest::test_reload[0m - Exception: subprocess failed to terminate
[31mFAILED[0m tornado/test/autoreload_test.py::[1mAutoreloadTest::test_reload_wrapper_preservation[0m - Exception: subprocess failed to terminate
[31mFAILED[0m tornado/test/autoreload_test.py::[1mAutoreloadTest::test_reload_wrapper_until_success[0m - Exception: subprocess failed to terminate
[31mFAILED[0m tornado/test/gen_test.py::[1mRunnerGCTest::test_gc[0m - TimeoutError: Timeout
[31mFAILED[0m tornado/test/httputil_test.py::[1mParseCookieTest::test_unquote_large[0m - AssertionError: 1.3265295028686523 not less than 1 : Test took too long
[31m===== [31m[1m5 failed[0m, [32m1151 passed[0m, [33m150 skipped[0m, [33m8 warnings[0m[31m in 171.95s (0:02:51)[0m[31m ======[0m
```
Linux, x86_64

The issue seems to be timeouts, just as described in #451233 - this PR doesn't disable these checks. I'm also not sure we should, but maybe there is a way to increase the timeout?
