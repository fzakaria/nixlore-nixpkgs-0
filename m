From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rtl-sdr-*: add dev output
Date: Thu, 28 Aug 2025 03:09:32 +0000
Message-ID: <437733.c3231628064@nixpkgs.nixlore.dev>
In-Reply-To: <437733@nixpkgs.nixlore.dev>
References: <437733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437733#issuecomment-3231628064
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437733`

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/17282483789

---
### `x86_64-linux` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 3 packages failed to build:

- rng-tools
- urh
- urh.dist

  :white_check_mark: 50 packages built:

- abracadabra
- cubicsdr
- dabtools
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- guglielmo
- haskellPackages.rtlsdr
- haskellPackages.rtlsdr.doc
- kalibrate-rtl
- nrsc5
- openwebrx
- openwebrx.dist
- pothos
- python312Packages.pyrtlsdr
- python312Packages.pyrtlsdr.dist
- python312Packages.soapysdr-with-plugins
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- python313Packages.soapysdr-with-plugins
- qradiolink
- readsb
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- rtl_433
- satdump
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- svxlink
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- trunk-recorder
- welle-io

---

Error logs: `x86_64-linux`

rng-tools
<pre># TOTAL: 3
# PASS:  2
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log for debugging.
Some test(s) failed.  Please report this to Neil Horman <nhorman@tuxdriver.com>,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:529: test-suite.log] Error 1
make[3]: Leaving directory '/build/source/tests'
make[2]: *** [Makefile:664: check-TESTS] Error 2
make[2]: Leaving directory '/build/source/tests'
make[1]: *** [Makefile:751: check-am] Error 2
make[1]: Leaving directory '/build/source/tests'
make: *** [Makefile:1035: check-recursive] Error 1</pre>

urh
<pre>           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zg70iz40mx8k33g553zf62wq7101c6k0-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 171, in <module>
  File "<string>", line 128, in get_extensions
  File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/zqgk2yd7prv5lfhgn390kac0a396d304-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1298, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: src/urh/dev/native/lib/hackrf.pyx

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `aarch64-linux` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 2 packages failed to build:

- urh
- urh.dist

  :white_check_mark: 50 packages built:

- abracadabra
- cubicsdr
- dabtools
- dump1090-fa
- dumphfdl
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- guglielmo
- haskellPackages.rtlsdr
- haskellPackages.rtlsdr.doc
- kalibrate-rtl
- nrsc5
- openwebrx
- openwebrx.dist
- pothos
- python312Packages.pyrtlsdr
- python312Packages.pyrtlsdr.dist
- python312Packages.soapysdr-with-plugins
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- python313Packages.soapysdr-with-plugins
- qradiolink
- readsb
- rng-tools
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- rtl_433
- satdump
- sdrangel
- sdrpp
- sigdigger
- soapyrtlsdr
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- svxlink
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
- trunk-recorder

---

Error logs: `aarch64-linux`

urh
<pre>           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 301, in _get_build_requires
    self.run_setup()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 512, in run_setup
    super().run_setup(setup_script=setup_script)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lh4w2z1zwk9xxlb89r3ckrnxk4fd45iy-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/build_meta.py", line 317, in run_setup
    exec(code, locals())
    ~~~~^^^^^^^^^^^^^^^^
  File "<string>", line 171, in <module>
  File "<string>", line 128, in get_extensions
  File "/nix/store/27jc2ngsh56ci34k67cp8blcqsw3v3nj-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize
    cythonize_one(*args)
    ~~~~~~~~~~~~~^^^^^^^
  File "/nix/store/27jc2ngsh56ci34k67cp8blcqsw3v3nj-python3.13-cython-3.1.2/lib/python3.13/site-packages/Cython/Build/Dependencies.py", line 1298, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: src/urh/dev/native/lib/hackrf.pyx

ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>

---
### `x86_64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 19 packages failed to build:

- cubicsdr
- dump1090-fa
- gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- suscan
- trunk-recorder
- urh
- urh.dist
- welle-io

  :white_check_mark: 14 packages built:

- kalibrate-rtl
- python312Packages.pyrtlsdr
- python312Packages.pyrtlsdr.dist
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- soapyrtlsdr
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 19 packages failed to build:

- cubicsdr
- dump1090-fa
- gnuradio
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- suscan
- trunk-recorder
- urh
- urh.dist
- welle-io

  :white_check_mark: 14 packages built:

- kalibrate-rtl
- python312Packages.pyrtlsdr
- python312Packages.pyrtlsdr.dist
- python313Packages.pyrtlsdr
- python313Packages.pyrtlsdr.dist
- rtl-ais
- rtl-sdr (rtl-sdr-blog)
- rtl-sdr.dev (rtl-sdr-blog.dev)
- rtl-sdr-librtlsdr
- rtl-sdr-librtlsdr.dev
- rtl-sdr-osmocom
- rtl-sdr-osmocom.dev
- soapyrtlsdr
- tests.pkg-config.defaultPkgConfigPackages.librtlsdr
