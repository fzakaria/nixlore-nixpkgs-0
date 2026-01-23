From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pycdio
Date: Fri, 23 Jan 2026 00:04:13 +0000
Message-ID: <482857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482857
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A python3Packages.pycdio`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/319785997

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
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nr373h6lk9my9kxv3vi4p68if96cvaan-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/test/test-isocopy.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in .
./admin-tools/check-versions.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./admin-tools/make-dist.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash"
./example/cd-read.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/cdtext.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/device.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/drives.py: interpreter directive changed from "#!/usr/bin/python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/eject.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/iso1.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/iso2.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/iso3.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./example/tracks.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./setup.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./test/test-cdio.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./test/test-iso.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
./test/test-isocopy.py: interpreter directive changed from "#!/usr/bin/env python" to "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python"
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:332: InformationOnly: Normalizing '2.1.2dev.0' to '2.1.2.dev0'
  self.metadata.version = self._normalize_version(self.metadata.version)
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License (GPL)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating pycdio.egg-info
writing pycdio.egg-info/PKG-INFO
writing dependency_links to pycdio.egg-info/dependency_links.txt
writing top-level names to pycdio.egg-info/top_level.txt
writing manifest file 'pycdio.egg-info/SOURCES.txt'
file pycdio.py (for module pycdio) not found
file pyiso9660.py (for module pyiso9660) not found
reading manifest file 'pycdio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files found matching 'swig/cdtext.swg'
warning: no files found matching 'pycdio.py'
warning: no files found matching 'pyiso9660.py'
adding license file 'COPYING'
adding license file 'AUTHORS'
writing manifest file 'pycdio.egg-info/SOURCES.txt'
[1m* Building wheel...[0m
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/_distutils/dist.py:289: UserWarning: Unknown distribution option: 'test_suite'
  warnings.warn(msg)
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:332: InformationOnly: Normalizing '2.1.2dev.0' to '2.1.2.dev0'
  self.metadata.version = self._normalize_version(self.metadata.version)
/nix/store/mfx6d4xq18jlpbi0cwnfhmk9hr0gb8i3-python3.13-setuptools-80.9.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License (GPL)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
libcdio version >= 2.0.0
running build_ext
building '_pycdio' extension
swigging swig/pycdio.i to swig/pycdio_wrap.c
swig -python -outdir /build/source -o swig/pycdio_wrap.c swig/pycdio.i
creating build/temp.linux-x86_64-cpython-313/swig
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/yirplx3z6zy3zhmc0hsgd83zqladbka0-libcdio-2.3.0-dev/include -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c swig/pycdio_wrap.c -o build/temp.linux-x86_64-cpython-313/swig/pycdio_wrap.o
[01m[Kswig/pycdio_wrap.c:[m[K In function ‘[01m[K_wrap_cdtext_list_languages_v2[m[K’:
[01m[Kswig/pycdio_wrap.c:5617:54:[m[K [01;35m[Kwarning: [m[Kpassing argument 1 of ‘[01m[Kcdtext_list_languages_v2[m[K’ discards ‘[01m[Kconst[m[K’ qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
 5617 |   result = (cdtext_lang_t *)cdtext_list_languages_v2([01;35m[K(cdtext_t const *)arg1[m[K);
      |                                                      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/yirplx3z6zy3zhmc0hsgd83zqladbka0-libcdio-2.3.0-dev/include/cdio/cdio.h:59[m[K,
                 from [01m[Kswig/pycdio_wrap.c:3252[m[K:
[01m[K/nix/store/yirplx3z6zy3zhmc0hsgd83zqladbka0-libcdio-2.3.0-dev/include/cdio/cdtext.h:395:51:[m[K [01;36m[Knote: [m[Kexpected ‘[01m[K[01;32m[Kcdtext_t *[m[K’ {aka [m[K‘[01m[K[01;32m[Kstruct cdtext_s *[m[K’}[m[K but argument is of type ‘[01m[K[01;34m[Kconst cdtext_t *[m[K’ {aka [m[K‘[01m[K[01;34m[Kconst struct cdtext_s *[m[K’}[m[K
  395 | cdtext_lang_t *cdtext_list_languages_v2([01;32m[Kc[m[K[01;32m[Kd[m[K[01;32m[Kt[m[K[01;32m[Ke[m[K[01;32m[Kx[m[K[01;32m[Kt[m[K[01;32m[K_[m[K[01;32m[Kt[m[K[01;32m[K [m[K[01;32m[K*[m[K[01;32m[Kp[m[K[01;32m[K_[m[K[01;32m[Kc[m[K[01;32m[Kd[m[K[01;32m[Kt[m[K[01;32m[Ke[m[K[01;32m[Kx[m[K[01;32m[Kt[m[K);
      |                                         [01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K^[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K[01;32m[K~[m[K
[01m[Kswig/pycdio_wrap.c:[m[K In function ‘[01m[Kget_hwinfo[m[K’:
[01m[Kswig/pycdio_wrap.c:4027:5:[m[K [01;35m[Kwarning: [m[K‘[01m[K__builtin_strncpy[m[K’ output may be truncated copying 8 bytes from a string of length 8 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation]8;;[m[K]
 4027 |     [01;35m[Ks[m[Ktrncpy(vendor, hw_info.psz_vendor, CDIO_MMC_HW_VENDOR_LEN);
      |     [01;35m[K^[m[K
[01m[Kswig/pycdio_wrap.c:4028:5:[m[K [01;35m[Kwarning: [m[K‘[01m[K__builtin_strncpy[m[K’ output may be truncated copying 16 bytes from a string of length 16 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation]8;;[m[K]
 4028 |     [01;35m[Ks[m[Ktrncpy(model, hw_info.psz_model, CDIO_MMC_HW_MODEL_LEN);
      |     [01;35m[K^[m[K
[01m[Kswig/pycdio_wrap.c:4029:5:[m[K [01;35m[Kwarning: [m[K‘[01m[K__builtin_strncpy[m[K’ output may be truncated copying 4 bytes from a string of length 4 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation]8;;[m[K]
 4029 |     [01;35m[Ks[m[Ktrncpy(revision, hw_info.psz_revision, CDIO_MMC_HW_REVISION_LEN);
      |     [01;35m[K^[m[K
creating build/lib.linux-x86_64-cpython-313
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/swig/pycdio_wrap.o -L/nix/store/cga3jlwjy2ly2vm1hk3f43lfy6pxik77-libcdio-2.3.0-lib/lib -L/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib -Wl,--enable-new-dtags,-rpath,/nix/store/cga3jlwjy2ly2vm1hk3f43lfy6pxik77-libcdio-2.3.0-lib/lib -lcdio -lm -o build/lib.linux-x86_64-cpython-313/_pycdio.cpython-313-x86_64-linux-gnu.so
building '_pyiso9660' extension
swigging swig/pyiso9660.i to swig/pyiso9660_wrap.c
swig -python -outdir /build/source -o swig/pyiso9660_wrap.c swig/pyiso9660.i
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/yirplx3z6zy3zhmc0hsgd83zqladbka0-libcdio-2.3.0-dev/include -I/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/include/python3.13 -c swig/pyiso9660_wrap.c -o build/temp.linux-x86_64-cpython-313/swig/pyiso9660_wrap.o
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.84/lib -L/nix/store/r29gp232igs3m47s7lfcaalfashd82bf-tzdata-2025c/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-x86_64-cpython-313/swig/pyiso9660_wrap.o -L/nix/store/cga3jlwjy2ly2vm1hk3f43lfy6pxik77-libcdio-2.3.0-lib/lib -L/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib -Wl,--enable-new-dtags,-rpath,/nix/store/cga3jlwjy2ly2vm1hk3f43lfy6pxik77-libcdio-2.3.0-lib/lib -liso9660 -lcdio -lm -o build/lib.linux-x86_64-cpython-313/_pyiso9660.cpython-313-x86_64-linux-gnu.so
running build_py
copying cdio.py -> build/lib.linux-x86_64-cpython-313
copying iso9660.py -> build/lib.linux-x86_64-cpython-313
copying pycdio.py -> build/lib.linux-x86_64-cpython-313
copying pyiso9660.py -> build/lib.linux-x86_64-cpython-313
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64/wheel
copying build/lib.linux-x86_64-cpython-313/_pycdio.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/.
copying build/lib.linux-x86_64-cpython-313/_pyiso9660.cpython-313-x86_64-linux-gnu.so -> build/bdist.linux-x86_64/wheel/.
copying build/lib.linux-x86_64-cpython-313/cdio.py -> build/bdist.linux-x86_64/wheel/.
copying build/lib.linux-x86_64-cpython-313/iso9660.py -> build/bdist.linux-x86_64/wheel/.
copying build/lib.linux-x86_64-cpython-313/pycdio.py -> build/bdist.linux-x86_64/wheel/.
copying build/lib.linux-x86_64-cpython-313/pyiso9660.py -> build/bdist.linux-x86_64/wheel/.
running install_egg_info
running egg_info
writing pycdio.egg-info/PKG-INFO
writing dependency_links to pycdio.egg-info/dependency_links.txt
writing top-level names to pycdio.egg-info/top_level.txt
reading manifest file 'pycdio.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
adding license file 'AUTHORS'
writing manifest file 'pycdio.egg-info/SOURCES.txt'
Copying pycdio.egg-info to build/bdist.linux-x86_64/wheel/./pycdio-2.1.2.dev0-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/pycdio-2.1.2.dev0.dist-info/WHEEL
creating '/build/source/dist/.tmp-oqemdyuv/pycdio-2.1.2.dev0-cp313-cp313-linux_x86_64.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding '_pycdio.cpython-313-x86_64-linux-gnu.so'
adding '_pyiso9660.cpython-313-x86_64-linux-gnu.so'
adding 'cdio.py'
adding 'iso9660.py'
adding 'pycdio.py'
adding 'pyiso9660.py'
adding 'pycdio-2.1.2.dev0.dist-info/licenses/AUTHORS'
adding 'pycdio-2.1.2.dev0.dist-info/licenses/COPYING'
adding 'pycdio-2.1.2.dev0.dist-info/METADATA'
adding 'pycdio-2.1.2.dev0.dist-info/WHEEL'
adding 'pycdio-2.1.2.dev0.dist-info/top_level.txt'
adding 'pycdio-2.1.2.dev0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[1m[92mSuccessfully built [4mpycdio-2.1.2.dev0-cp313-cp313-linux_x86_64.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycdio-2.1.2.dev0-cp313-cp313-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed pycdio-2.1.2.dev0-cp313-cp313-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/16hh10nfwk6jrbwam6ypfqcla65lpcf5-python3.13-pycdio-2.1.1-unstable-2024-02-26
shrinking /nix/store/16hh10nfwk6jrbwam6ypfqcla65lpcf5-python3.13-pycdio-2.1.1-unstable-2024-02-26/lib/python3.13/site-packages/_pycdio.cpython-313-x86_64-linux-gnu.so
shrinking /nix/store/16hh10nfwk6jrbwam6ypfqcla65lpcf5-python3.13-pycdio-2.1.1-unstable-2024-02-26/lib/python3.13/site-packages/_pyiso9660.cpython-313-x86_64-linux-gnu.so
checking for references to /build/ in /nix/store/16hh10nfwk6jrbwam6ypfqcla65lpcf5-python3.13-pycdio-2.1.1-unstable-2024-02-26...
patching script interpreter paths in /nix/store/16hh10nfwk6jrbwam6ypfqcla65lpcf5-python3.13-pycdio-2.1.1-unstable-2024-02-26
stripping (with command strip and flags -S -p) in  /nix/store/16hh10nfwk6jrbwam6ypfqcla65lpcf5-python3.13-pycdio-2.1.1-unstable-2024-02-26/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/afy1ff3caffa7n5j7q34vfz1h2ba9r4n-python3.13-pycdio-2.1.1-unstable-2024-02-26-dist
checking for references to /build/ in /nix/store/afy1ff3caffa7n5j7q34vfz1h2ba9r4n-python3.13-pycdio-2.1.1-unstable-2024-02-26-dist...
patching script interpreter paths in /nix/store/afy1ff3caffa7n5j7q34vfz1h2ba9r4n-python3.13-pycdio-2.1.1-unstable-2024-02-26-dist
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
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest test/test-cdio.py test/test-cdtext.py test/test-iso.py test/test-isocopy.py
[1m============================= test session starts ==============================[0m
platform linux -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
[1mcollecting ... [0m[1m
collected 17 items                                                             [0m

test/test-cdio.py [31mF[0m[31mF[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31mF[0m[32m.[0m[31m                                               [ 47%][0m
test/test-cdtext.py [32m.[0m[32m.[0m[31m                                                   [ 58%][0m
test/test-iso.py [32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[32m.[0m[31m                                                  [ 94%][0m
test/test-isocopy.py [31mF[0m[31m                                                   [100%][0m

=================================== FAILURES ===================================
[31m[1m____________________________ CdioTests.test_bincue _____________________________[0m

self = <test-cdio.CdioTests testMethod=test_bincue>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_bincue[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    [90m    [39;49;00m[33m"""Test functioning of BIN/CUE image routines"""[39;49;00m[90m[39;49;00m
        cuefile=os.path.join(testdir, [33m"[39;49;00m[33mcdda.cue[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
>       device = cdio.Device(source=cuefile)[90m[39;49;00m
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test-cdio.py[0m:168: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mcdio.py[0m:393: in __init__
    [0m[96mself[39;49;00m.open(source, driver_id, access_mode)[90m[39;49;00m
[1m[31mcdio.py[0m:707: in open
    [0m[96mself[39;49;00m.cd = pycdio.open_cd(source, driver_id, access_mode)[90m[39;49;00m
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

args = ('/build/source/test/cdda.cue', 0, None)

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mopen_cd[39;49;00m(*args):[90m[39;49;00m
    [90m    [39;49;00m[33mr[39;49;00m[33m"""[39;49;00m
    [33m    open_cd(source=NULL, driver_id=None, access_mode=None)[39;49;00m
    [33m[39;49;00m
    [33m    Sets up to read from place specified by source, driver_id and[39;49;00m
    [33m    access mode. This should be called before using any other routine[39;49;00m
    [33m    except those that act on a CD-ROM drive by name.[39;49;00m
    [33m[39;49;00m
    [33m    If None is given as the source, we'll use the default driver device.[39;49;00m
    [33m    If None is given as the driver_id, we'll find a suitable device driver.[39;49;00m
    [33m[39;49;00m
    [33m    Return the a pointer than can be used in subsequent operations or[39;49;00m
    [33m    None on error or no device.[39;49;00m
    [33m    """[39;49;00m[90m[39;49;00m
>       [94mreturn[39;49;00m _pycdio.open_cd(*args)[90m[39;49;00m
               ^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE       OSError: driver I/O error.[0m

[1m[31mpycdio.py[0m:1506: OSError
----------------------------- Captured stdout call -----------------------------
++ WARN: could not retrieve file info for `/build/source/test/BOING.BIN': No such file or directory
++ WARN: init failed
[31m[1m_____________________________ CdioTests.test_cdda ______________________________[0m

self = <test-cdio.CdioTests testMethod=test_cdda>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_cdda[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    [90m    [39;49;00m[33m"""Test functioning CD-DA"""[39;49;00m[90m[39;49;00m
        [94mglobal[39;49;00m testdir[90m[39;49;00m
        device = cdio.Device()[90m[39;49;00m
        cuefile=os.path.join(testdir, [33m"[39;49;00m[33mcdda.cue[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
>       device.open(cuefile)[90m[39;49;00m

[1m[31mtest/test-cdio.py[0m:210: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mcdio.py[0m:707: in open
    [0m[96mself[39;49;00m.cd = pycdio.open_cd(source, driver_id, access_mode)[90m[39;49;00m
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

args = ('/build/source/test/cdda.cue', 0, None)

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mopen_cd[39;49;00m(*args):[90m[39;49;00m
    [90m    [39;49;00m[33mr[39;49;00m[33m"""[39;49;00m
    [33m    open_cd(source=NULL, driver_id=None, access_mode=None)[39;49;00m
    [33m[39;49;00m
    [33m    Sets up to read from place specified by source, driver_id and[39;49;00m
    [33m    access mode. This should be called before using any other routine[39;49;00m
    [33m    except those that act on a CD-ROM drive by name.[39;49;00m
    [33m[39;49;00m
    [33m    If None is given as the source, we'll use the default driver device.[39;49;00m
    [33m    If None is given as the driver_id, we'll find a suitable device driver.[39;49;00m
    [33m[39;49;00m
    [33m    Return the a pointer than can be used in subsequent operations or[39;49;00m
    [33m    None on error or no device.[39;49;00m
    [33m    """[39;49;00m[90m[39;49;00m
>       [94mreturn[39;49;00m _pycdio.open_cd(*args)[90m[39;49;00m
               ^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE       OSError: driver I/O error.[0m

[1m[31mpycdio.py[0m:1506: OSError
----------------------------- Captured stdout call -----------------------------
++ WARN: could not retrieve file info for `/build/source/test/BOING.BIN': No such file or directory
++ WARN: init failed
[31m[1m_____________________________ CdioTests.test_read ______________________________[0m

self = <test-cdio.CdioTests testMethod=test_read>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_read[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    [90m    [39;49;00m[33m"""Test functioning of read routines"""[39;49;00m[90m[39;49;00m
        [94mglobal[39;49;00m testdir[90m[39;49;00m
        cuefile=os.path.join(testdir, [33m"[39;49;00m[33misofs-m1.cue[39;49;00m[33m"[39;49;00m)[90m[39;49;00m
>       device = cdio.Device(source=cuefile)[90m[39;49;00m
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test-cdio.py[0m:156: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31mcdio.py[0m:393: in __init__
    [0m[96mself[39;49;00m.open(source, driver_id, access_mode)[90m[39;49;00m
[1m[31mcdio.py[0m:707: in open
    [0m[96mself[39;49;00m.cd = pycdio.open_cd(source, driver_id, access_mode)[90m[39;49;00m
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

args = ('/build/source/test/isofs-m1.cue', 0, None)

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mopen_cd[39;49;00m(*args):[90m[39;49;00m
    [90m    [39;49;00m[33mr[39;49;00m[33m"""[39;49;00m
    [33m    open_cd(source=NULL, driver_id=None, access_mode=None)[39;49;00m
    [33m[39;49;00m
    [33m    Sets up to read from place specified by source, driver_id and[39;49;00m
    [33m    access mode. This should be called before using any other routine[39;49;00m
    [33m    except those that act on a CD-ROM drive by name.[39;49;00m
    [33m[39;49;00m
    [33m    If None is given as the source, we'll use the default driver device.[39;49;00m
    [33m    If None is given as the driver_id, we'll find a suitable device driver.[39;49;00m
    [33m[39;49;00m
    [33m    Return the a pointer than can be used in subsequent operations or[39;49;00m
    [33m    None on error or no device.[39;49;00m
    [33m    """[39;49;00m[90m[39;49;00m
>       [94mreturn[39;49;00m _pycdio.open_cd(*args)[90m[39;49;00m
               ^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE       OSError: driver I/O error.[0m

[1m[31mpycdio.py[0m:1506: OSError
----------------------------- Captured stdout call -----------------------------
++ WARN: could not retrieve file info for `/build/source/test/ISOFS-M1.BIN': No such file or directory
++ WARN: init failed
[31m[1m_____________________________ ISO9660Tests.test_fs _____________________________[0m

self = <test-isocopy.ISO9660Tests testMethod=test_fs>

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mtest_fs[39;49;00m([96mself[39;49;00m):[90m[39;49;00m
    [90m[39;49;00m
>       cd = iso9660.ISO9660.FS(source=cd_image_fname)[90m[39;49;00m
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m

[1m[31mtest/test-isocopy.py[0m:40: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
[1m[31miso9660.py[0m:424: in __init__
    [0mcdio.Device.[92m__init__[39;49;00m([96mself[39;49;00m, source, driver_id, access_mode)[90m[39;49;00m
[1m[31mcdio.py[0m:393: in __init__
    [0m[96mself[39;49;00m.open(source, driver_id, access_mode)[90m[39;49;00m
[1m[31mcdio.py[0m:707: in open
    [0m[96mself[39;49;00m.cd = pycdio.open_cd(source, driver_id, access_mode)[90m[39;49;00m
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

args = ('/build/source/test/../data/isofs-m1.cue', 0, None)

    [0m[94mdef[39;49;00m[90m [39;49;00m[92mopen_cd[39;49;00m(*args):[90m[39;49;00m
    [90m    [39;49;00m[33mr[39;49;00m[33m"""[39;49;00m
    [33m    open_cd(source=NULL, driver_id=None, access_mode=None)[39;49;00m
    [33m[39;49;00m
    [33m    Sets up to read from place specified by source, driver_id and[39;49;00m
    [33m    access mode. This should be called before using any other routine[39;49;00m
    [33m    except those that act on a CD-ROM drive by name.[39;49;00m
    [33m[39;49;00m
    [33m    If None is given as the source, we'll use the default driver device.[39;49;00m
    [33m    If None is given as the driver_id, we'll find a suitable device driver.[39;49;00m
    [33m[39;49;00m
    [33m    Return the a pointer than can be used in subsequent operations or[39;49;00m
    [33m    None on error or no device.[39;49;00m
    [33m    """[39;49;00m[90m[39;49;00m
>       [94mreturn[39;49;00m _pycdio.open_cd(*args)[90m[39;49;00m
               ^^^^^^^^^^^^^^^^^^^^^^[90m[39;49;00m
[1m[31mE       OSError: driver I/O error.[0m

[1m[31mpycdio.py[0m:1506: OSError
----------------------------- Captured stdout call -----------------------------
++ WARN: could not retrieve file info for `/build/source/test/../data/ISOFS-M1.BIN': No such file or directory
++ WARN: init failed
[33m=============================== warnings summary ===============================[0m
<frozen importlib._bootstrap>:488
<frozen importlib._bootstrap>:488
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

<frozen importlib._bootstrap>:488
<frozen importlib._bootstrap>:488
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

<frozen importlib._bootstrap>:488
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type swigvarlink has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m test/test-cdio.py::[1mCdioTests::test_bincue[0m - OSError: driver I/O error.
[31mFAILED[0m test/test-cdio.py::[1mCdioTests::test_cdda[0m - OSError: driver I/O error.
[31mFAILED[0m test/test-cdio.py::[1mCdioTests::test_read[0m - OSError: driver I/O error.
[31mFAILED[0m test/test-isocopy.py::[1mISO9660Tests::test_fs[0m - OSError: driver I/O error.
[31m=================== [31m[1m4 failed[0m, [32m13 passed[0m, [33m5 warnings[0m[31m in 0.38s[0m[31m ===================[0m
```
### Additional context

This was caused by the `libcdio` update in #474142, and I bisected the breakage to https://github.com/libcdio/libcdio/commit/8f20cdd06c1bb64eb0762f1576fb61bd6260630b.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.0-pre20260122-dev_0453be0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/anton/.config/nix/nix.conf:/nix/store/k2zbsij8v5gzzk0m2049a4sh18by2vlb-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/anton/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/anton/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/anton/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6bnh5a84rgkbvsir767ljjif092yjh02-lix-2.95.0-pre20260122-dev_0453be0/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@Sigmanificient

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
GitHub: https://github.com/NixOS/nixpkgs/issues/482857
