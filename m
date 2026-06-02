From: "HungryJoe" <HungryJoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Tue, 02 Jun 2026 18:42:58 +0000
Message-ID: <527249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527249
X-GitHub-Login: HungryJoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix shell nixpkgs#diffoscope

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/330620516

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
unpacking source archive /nix/store/va6hz1ghpralvmz3akgqqz46iz5pwgkp-diffoscope-318.tar.bz2
source root is diffoscope-318
setting SOURCE_DATE_EPOCH to timestamp 1777666244 of file "diffoscope-318/tests/utils/versions.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/k3rsi5di3hg85jkachv8fbkmdjvdkjix-ignore_links.patch
patching file diffoscope/comparators/directory.py
Hunk #1 succeeded at 60 (offset -17 lines).
Hunk #2 succeeded at 70 (offset -17 lines).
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
* Getting build dependencies for wheel...
/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating diffoscope.egg-info
writing diffoscope.egg-info/PKG-INFO
writing dependency_links to diffoscope.egg-info/dependency_links.txt
writing entry points to diffoscope.egg-info/entry_points.txt
writing requirements to diffoscope.egg-info/requires.txt
writing top-level names to diffoscope.egg-info/top_level.txt
writing manifest file 'diffoscope.egg-info/SOURCES.txt'
reading manifest file 'diffoscope.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'diffoscope.egg-info/SOURCES.txt'
* Building wheel...
/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
creating build/lib/diffoscope
copying diffoscope/logging.py -> build/lib/diffoscope
copying diffoscope/changes.py -> build/lib/diffoscope
copying diffoscope/config.py -> build/lib/diffoscope
copying diffoscope/tempfiles.py -> build/lib/diffoscope
copying diffoscope/difference.py -> build/lib/diffoscope
copying diffoscope/external_tools.py -> build/lib/diffoscope
copying diffoscope/tools.py -> build/lib/diffoscope
copying diffoscope/feeders.py -> build/lib/diffoscope
copying diffoscope/__init__.py -> build/lib/diffoscope
copying diffoscope/exc.py -> build/lib/diffoscope
copying diffoscope/utils.py -> build/lib/diffoscope
copying diffoscope/excludes.py -> build/lib/diffoscope
copying diffoscope/diff.py -> build/lib/diffoscope
copying diffoscope/progress.py -> build/lib/diffoscope
copying diffoscope/main.py -> build/lib/diffoscope
copying diffoscope/path.py -> build/lib/diffoscope
copying diffoscope/profiling.py -> build/lib/diffoscope
copying diffoscope/environ.py -> build/lib/diffoscope
creating build/lib/diffoscope/comparators
copying diffoscope/comparators/ogg.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ppu.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/openssh.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/cbfs.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/lzma.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/binwalk.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/java.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/sphinx.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gzip.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/binary.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/macho.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/docx.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/vmlinuz.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/openssl.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/mono.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/git.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pgp.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ocaml.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fit.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/sevenz.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gettext.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/symlink.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/squashfs.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ffprobe.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/lz4.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/uimage.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pcap.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/arsc.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/device.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/deb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/tar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rpm_fallback.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/uki.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/berkeley_db.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/hdf.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/kbx.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gif.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/bzip2.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/apk.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/html.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/dtb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/zst.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xml.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/__init__.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/odt.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pdf.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fsimage.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/icc.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/gnumeric.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/sqlite.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/llvm.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/zip.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/png.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/iso9660.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/debian_fallback.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xmlb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/cpio.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/asar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/android.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/lzip.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/wasm.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/dex.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/debian.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/decompile.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/text.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ps.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/elf.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/python.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ar.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xz.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rpm.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/directory.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fontconfig.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/missing_file.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/ipk.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/haskell.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/fonts.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/socket_or_fifo.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/javascript.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/pe32.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/json.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/image.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/xsb.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rdata.py -> build/lib/diffoscope/comparators
copying diffoscope/comparators/rust.py -> build/lib/diffoscope/comparators
creating build/lib/diffoscope/presenters
copying diffoscope/presenters/icon.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/__init__.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/utils.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/markdown.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/formats.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/text.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/restructuredtext.py -> build/lib/diffoscope/presenters
copying diffoscope/presenters/json.py -> build/lib/diffoscope/presenters
creating build/lib/diffoscope/readers
copying diffoscope/readers/__init__.py -> build/lib/diffoscope/readers
copying diffoscope/readers/utils.py -> build/lib/diffoscope/readers
copying diffoscope/readers/json.py -> build/lib/diffoscope/readers
creating build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/libarchive.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/fuzzy.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/command.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/__init__.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/operation.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/container.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/file.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/archive.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/specialize.py -> build/lib/diffoscope/comparators/utils
copying diffoscope/comparators/utils/compare.py -> build/lib/diffoscope/comparators/utils
creating build/lib/diffoscope/presenters/html
copying diffoscope/presenters/html/html.py -> build/lib/diffoscope/presenters/html
copying diffoscope/presenters/html/__init__.py -> build/lib/diffoscope/presenters/html
copying diffoscope/presenters/html/templates.py -> build/lib/diffoscope/presenters/html
creating build/lib/diffoscope/scripts
copying diffoscope/scripts/extract-vmlinux -> build/lib/diffoscope/scripts
installing to build/bdist.macosx-14.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-14.0-arm64/wheel
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope
copying build/lib/diffoscope/logging.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/changes.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/config.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/tempfiles.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/difference.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/external_tools.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/tools.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope/comparators
copying build/lib/diffoscope/comparators/ogg.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ppu.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/openssh.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/cbfs.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/lzma.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/binwalk.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/java.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/sphinx.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gzip.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/binary.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/macho.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/docx.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/vmlinuz.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/openssl.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/mono.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/git.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pgp.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ocaml.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fit.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/sevenz.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gettext.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/symlink.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/squashfs.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ffprobe.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/lz4.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/uimage.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pcap.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/arsc.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/device.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/deb.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/tar.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rpm_fallback.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/uki.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/berkeley_db.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/hdf.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/kbx.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gif.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/bzip2.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/apk.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xar.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/html.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/dtb.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/zst.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xml.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/odt.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pdf.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/libarchive.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/fuzzy.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/command.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/operation.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/container.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/file.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/archive.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/specialize.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/utils/compare.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators/utils
copying build/lib/diffoscope/comparators/fsimage.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/icc.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/gnumeric.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/sqlite.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/llvm.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/zip.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/png.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/iso9660.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/debian_fallback.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xmlb.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/cpio.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/asar.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/android.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/lzip.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/wasm.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/dex.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/debian.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/decompile.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/text.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ps.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/elf.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/python.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ar.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xz.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rpm.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/directory.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fontconfig.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/missing_file.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/ipk.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/haskell.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/fonts.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/socket_or_fifo.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/javascript.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/pe32.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/json.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/image.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/xsb.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rdata.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/comparators/rust.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/comparators
copying build/lib/diffoscope/feeders.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope/presenters
copying build/lib/diffoscope/presenters/icon.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope/presenters/html
copying build/lib/diffoscope/presenters/html/html.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters/html
copying build/lib/diffoscope/presenters/html/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters/html
copying build/lib/diffoscope/presenters/html/templates.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters/html
copying build/lib/diffoscope/presenters/utils.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/markdown.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/formats.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/text.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/restructuredtext.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/presenters/json.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/presenters
copying build/lib/diffoscope/exc.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/utils.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope/scripts
copying build/lib/diffoscope/scripts/extract-vmlinux -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/scripts
copying build/lib/diffoscope/excludes.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/diff.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope/readers
copying build/lib/diffoscope/readers/__init__.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/readers
copying build/lib/diffoscope/readers/utils.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/readers
copying build/lib/diffoscope/readers/json.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope/readers
copying build/lib/diffoscope/progress.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/main.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/path.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/profiling.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
copying build/lib/diffoscope/environ.py -> build/bdist.macosx-14.0-arm64/wheel/./diffoscope
running install_egg_info
running egg_info
writing diffoscope.egg-info/PKG-INFO
writing dependency_links to diffoscope.egg-info/dependency_links.txt
writing entry points to diffoscope.egg-info/entry_points.txt
writing requirements to diffoscope.egg-info/requires.txt
writing top-level names to diffoscope.egg-info/top_level.txt
reading manifest file 'diffoscope.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'COPYING'
writing manifest file 'diffoscope.egg-info/SOURCES.txt'
Copying diffoscope.egg-info to build/bdist.macosx-14.0-arm64/wheel/./diffoscope-318-py3.13.egg-info
running install_scripts
creating build/bdist.macosx-14.0-arm64/wheel/diffoscope-318.dist-info/WHEEL
creating '/nix/var/nix/builds/nix-27908-1272029777/diffoscope-318/dist/.tmp-jy5kofey/diffoscope-318-py3-none-any.whl' and adding 'build/bdist.macosx-14.0-arm64/wheel' to it
adding 'diffoscope/__init__.py'
adding 'diffoscope/changes.py'
adding 'diffoscope/config.py'
adding 'diffoscope/diff.py'
adding 'diffoscope/difference.py'
adding 'diffoscope/environ.py'
adding 'diffoscope/exc.py'
adding 'diffoscope/excludes.py'
adding 'diffoscope/external_tools.py'
adding 'diffoscope/feeders.py'
adding 'diffoscope/logging.py'
adding 'diffoscope/main.py'
adding 'diffoscope/path.py'
adding 'diffoscope/profiling.py'
adding 'diffoscope/progress.py'
adding 'diffoscope/tempfiles.py'
adding 'diffoscope/tools.py'
adding 'diffoscope/utils.py'
adding 'diffoscope/comparators/__init__.py'
adding 'diffoscope/comparators/android.py'
adding 'diffoscope/comparators/apk.py'
adding 'diffoscope/comparators/ar.py'
adding 'diffoscope/comparators/arsc.py'
adding 'diffoscope/comparators/asar.py'
adding 'diffoscope/comparators/berkeley_db.py'
adding 'diffoscope/comparators/binary.py'
adding 'diffoscope/comparators/binwalk.py'
adding 'diffoscope/comparators/bzip2.py'
adding 'diffoscope/comparators/cbfs.py'
adding 'diffoscope/comparators/cpio.py'
adding 'diffoscope/comparators/deb.py'
adding 'diffoscope/comparators/debian.py'
adding 'diffoscope/comparators/debian_fallback.py'
adding 'diffoscope/comparators/decompile.py'
adding 'diffoscope/comparators/device.py'
adding 'diffoscope/comparators/dex.py'
adding 'diffoscope/comparators/directory.py'
adding 'diffoscope/comparators/docx.py'
adding 'diffoscope/comparators/dtb.py'
adding 'diffoscope/comparators/elf.py'
adding 'diffoscope/comparators/ffprobe.py'
adding 'diffoscope/comparators/fit.py'
adding 'diffoscope/comparators/fontconfig.py'
adding 'diffoscope/comparators/fonts.py'
adding 'diffoscope/comparators/fsimage.py'
adding 'diffoscope/comparators/gettext.py'
adding 'diffoscope/comparators/gif.py'
adding 'diffoscope/comparators/git.py'
adding 'diffoscope/comparators/gnumeric.py'
adding 'diffoscope/comparators/gzip.py'
adding 'diffoscope/comparators/haskell.py'
adding 'diffoscope/comparators/hdf.py'
adding 'diffoscope/comparators/html.py'
adding 'diffoscope/comparators/icc.py'
adding 'diffoscope/comparators/image.py'
adding 'diffoscope/comparators/ipk.py'
adding 'diffoscope/comparators/iso9660.py'
adding 'diffoscope/comparators/java.py'
adding 'diffoscope/comparators/javascript.py'
adding 'diffoscope/comparators/json.py'
adding 'diffoscope/comparators/kbx.py'
adding 'diffoscope/comparators/llvm.py'
adding 'diffoscope/comparators/lz4.py'
adding 'diffoscope/comparators/lzip.py'
adding 'diffoscope/comparators/lzma.py'
adding 'diffoscope/comparators/macho.py'
adding 'diffoscope/comparators/missing_file.py'
adding 'diffoscope/comparators/mono.py'
adding 'diffoscope/comparators/ocaml.py'
adding 'diffoscope/comparators/odt.py'
adding 'diffoscope/comparators/ogg.py'
adding 'diffoscope/comparators/openssh.py'
adding 'diffoscope/comparators/openssl.py'
adding 'diffoscope/comparators/pcap.py'
adding 'diffoscope/comparators/pdf.py'
adding 'diffoscope/comparators/pe32.py'
adding 'diffoscope/comparators/pgp.py'
adding 'diffoscope/comparators/png.py'
adding 'diffoscope/comparators/ppu.py'
adding 'diffoscope/comparators/ps.py'
adding 'diffoscope/comparators/python.py'
adding 'diffoscope/comparators/rdata.py'
adding 'diffoscope/comparators/rpm.py'
adding 'diffoscope/comparators/rpm_fallback.py'
adding 'diffoscope/comparators/rust.py'
adding 'diffoscope/comparators/sevenz.py'
adding 'diffoscope/comparators/socket_or_fifo.py'
adding 'diffoscope/comparators/sphinx.py'
adding 'diffoscope/comparators/sqlite.py'
adding 'diffoscope/comparators/squashfs.py'
adding 'diffoscope/comparators/symlink.py'
adding 'diffoscope/comparators/tar.py'
adding 'diffoscope/comparators/text.py'
adding 'diffoscope/comparators/uimage.py'
adding 'diffoscope/comparators/uki.py'
adding 'diffoscope/comparators/vmlinuz.py'
adding 'diffoscope/comparators/wasm.py'
adding 'diffoscope/comparators/xar.py'
adding 'diffoscope/comparators/xml.py'
adding 'diffoscope/comparators/xmlb.py'
adding 'diffoscope/comparators/xsb.py'
adding 'diffoscope/comparators/xz.py'
adding 'diffoscope/comparators/zip.py'
adding 'diffoscope/comparators/zst.py'
adding 'diffoscope/comparators/utils/__init__.py'
adding 'diffoscope/comparators/utils/archive.py'
adding 'diffoscope/comparators/utils/command.py'
adding 'diffoscope/comparators/utils/compare.py'
adding 'diffoscope/comparators/utils/container.py'
adding 'diffoscope/comparators/utils/file.py'
adding 'diffoscope/comparators/utils/fuzzy.py'
adding 'diffoscope/comparators/utils/libarchive.py'
adding 'diffoscope/comparators/utils/operation.py'
adding 'diffoscope/comparators/utils/specialize.py'
adding 'diffoscope/presenters/__init__.py'
adding 'diffoscope/presenters/formats.py'
adding 'diffoscope/presenters/icon.py'
adding 'diffoscope/presenters/json.py'
adding 'diffoscope/presenters/markdown.py'
adding 'diffoscope/presenters/restructuredtext.py'
adding 'diffoscope/presenters/text.py'
adding 'diffoscope/presenters/utils.py'
adding 'diffoscope/presenters/html/__init__.py'
adding 'diffoscope/presenters/html/html.py'
adding 'diffoscope/presenters/html/templates.py'
adding 'diffoscope/readers/__init__.py'
adding 'diffoscope/readers/json.py'
adding 'diffoscope/readers/utils.py'
adding 'diffoscope/scripts/extract-vmlinux'
adding 'diffoscope-318.dist-info/licenses/COPYING'
adding 'diffoscope-318.dist-info/METADATA'
adding 'diffoscope-318.dist-info/WHEEL'
adding 'diffoscope-318.dist-info/entry_points.txt'
adding 'diffoscope-318.dist-info/top_level.txt'
adding 'diffoscope-318.dist-info/RECORD'
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built diffoscope-318-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for diffoscope-318-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed diffoscope-318-py3-none-any.whl
make: Entering directory '/nix/var/nix/builds/nix-27908-1272029777/diffoscope-318/doc'
{ cat diffoscope.h2m.0; cat ../README.rst | \
  sed -e '/^\.\. raw:: /d' -e '/^\.\. image:: /d' -e '/ :target: /d' | tee out.txt | \
  rst2man -q --no-doc-title | \
  sed -e 's,^ \\- ,,' -e 's,^\[,\\[char91],g' -e 's,\.TH *"" "" "",,g' \
      -e 's,bin/diffoscope,diffoscope,g' \
      -e 's,\.SH \(.*\),[\1],g' -e 's,\[diffoscope\],[DESCRIPTION],gi'; } > "diffoscope.h2m"
help2man --version-string=$(cd .. && python3 setup.py -V) /nix/store/21a04jfgxgnr8vwp7zkgdgrg2zn22ik1-diffoscope-318/bin/diffoscope -N --include="diffoscope.h2m" | \
  sed -e '/end_of_description_header/,/positional arguments/{d}' > "diffoscope.1"
/nix/store/x9c9xlcr5ni505471kmamgq7zypg0x6q-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py:765: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: GNU General Public License v3 or later (GPLv3+)

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
make: Leaving directory '/nix/var/nix/builds/nix-27908-1272029777/diffoscope-318/doc'
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /nix/var/nix/builds/nix-27908-1272029777/ in /nix/store/21a04jfgxgnr8vwp7zkgdgrg2zn22ik1-diffoscope-318...
patching script interpreter paths in /nix/store/21a04jfgxgnr8vwp7zkgdgrg2zn22ik1-diffoscope-318
stripping (with command strip and flags -S) in  /nix/store/21a04jfgxgnr8vwp7zkgdgrg2zn22ik1-diffoscope-318/lib /nix/store/21a04jfgxgnr8vwp7zkgdgrg2zn22ik1-diffoscope-318/bin
checking for references to /nix/var/nix/builds/nix-27908-1272029777/ in /nix/store/748jksvvikqmrzdh9in42fpg1y4vmhqg-diffoscope-318-man...
gzipping man pages under /nix/store/748jksvvikqmrzdh9in42fpg1y4vmhqg-diffoscope-318-man/share/man/
patching script interpreter paths in /nix/store/748jksvvikqmrzdh9in42fpg1y4vmhqg-diffoscope-318-man
checking for references to /nix/var/nix/builds/nix-27908-1272029777/ in /nix/store/syhjny0g9sn3ci4f8spxiq21b4k808l1-diffoscope-318-dist...
patching script interpreter paths in /nix/store/syhjny0g9sn3ci4f8spxiq21b4k808l1-diffoscope-318-dist
Rewriting #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13 to #!/nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13
wrapping `/nix/store/21a04jfgxgnr8vwp7zkgdgrg2zn22ik1-diffoscope-318/bin/diffoscope'...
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
pytest flags: -m pytest --ignore-glob=tests/comparators/test_git.py --ignore-glob=tests/comparators/test_java.py --ignore-glob=tests/comparators/test_uimage.py --ignore-glob=tests/comparators/test_device.py --ignore-glob=tests/comparators/test_macho.py --ignore-glob=tests/comparators/test_sockets.py -k not\ \(test_sbin_added_to_path\)\ and\ not\ \(test_diff_meta\)\ and\ not\ \(test_diff_meta2\)\ and\ not\ \(test_item3_deflate_llvm_bitcode\)\ and\ not\ \(test_non_unicode_filename\)\ and\ not\ \(test_listing\)\ and\ not\ \(test_symlink_root\)\ and\ not\ \(test_trim_stderr_in_command\)\ and\ not\ \(test_item_rdb\)\ and\ not\ \(test_libmix_differences\) -vv
============================= test session starts ==============================
platform darwin -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0 -- /nix/store/ygxqin6ydzjfawywqpp5pal8wv6sf5bh-python3-3.13.13/bin/python3.13
cachedir: .pytest_cache
rootdir: /nix/var/nix/builds/nix-27908-1272029777/diffoscope-318
configfile: pytest.ini
collected 762 items / 15 deselected / 747 selected                             

...
=================================== FAILURES ===================================
__________________________________ test_diff ___________________________________

differences = []

    @skip_unless_tools_exist("h5dump")
    @skip_unless_module_exists("h5py")
    def test_diff(differences):
>       assert_diff(differences[0], "hdf5_expected_diff")
                    ^^^^^^^^^^^^^^
E       IndexError: list index out of range

tests/comparators/test_hdf.py:72: IndexError
__________________________ test_compare_non_existing ___________________________

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10e3aaf20>
hdf5_1 = <<class 'abc.Hdf5File'> /nix/var/nix/builds/nix-27908-1272029777/pytest-of-_nixbld1/pytest-0/test_compare_non_existing0/test1.db>

    @skip_unless_tools_exist("h5dump")
    @skip_unless_module_exists("h5py")
    def test_compare_non_existing(monkeypatch, hdf5_1):
>       assert_non_existing(monkeypatch, hdf5_1, has_null_source=False)

tests/comparators/test_hdf.py:78: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

monkeypatch = <_pytest.monkeypatch.MonkeyPatch object at 0x10e3aaf20>
fixture = <<class 'abc.Hdf5File'> /nix/var/nix/builds/nix-27908-1272029777/pytest-of-_nixbld1/pytest-0/test_compare_non_existing0/test1.db>
has_null_source = False, has_details = True

    def assert_non_existing(
        monkeypatch, fixture, has_null_source=True, has_details=True
    ):
        monkeypatch.setattr(Config(), "new_file", True)
        assert Config().new_file, "Did not get patched"
    
        difference = fixture.compare(MissingFile("/nonexisting", fixture))
    
        assert difference.source2 == "/nonexisting"
>       assert not has_details or len(difference.details) > 0
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/nonexisting.py:34: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_hdf.py::test_diff - IndexError: list index out of range
FAILED tests/comparators/test_hdf.py::test_compare_non_existing - AssertionError
===== 2 failed, 684 passed, 60 skipped, 15 deselected, 1 xpassed in 34.58s =====
```
### Additional context

The linked Hydra job timed out 6 days ago, and the one from 2026-05-25 did too; this tracks with my local attempts to build over the past few weeks. Today, however, my local build outright failed with the above logs, so I'd expect the next Hydra build to fail as well.

As an additional note, I've had to trim down the above logs as they exceeded GH's maximum of 65536 characters. I've cut out all of pytest's test progress lines (i.e. `tests/test_versions.py::test_version_eq[00-0] PASSED                     [ 99%]`), putting `...` in their place.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/fbw0wnbshbly0dssrblywq9l6dlmp58k-nixpkgs/nixpkgs`

### Notify maintainers

@danielfullmer @RaitoBezarius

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
GitHub: https://github.com/NixOS/nixpkgs/issues/527249
