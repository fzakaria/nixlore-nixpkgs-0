From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Fri, 17 Oct 2025 23:28:06 +0000
Message-ID: <452963.c3417506648@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3417506648
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452963`
Commit: `ab638847058fd2a70e6b7aaa6d0a1576bb198686`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- cubicsdr
- dumphfdl
- openwebrx
- openwebrx.dist
- pothos

  :white_check_mark: 22 packages built:

- abracadabra
- dump1090-fa
- gnss-sdr
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- qradiolink
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapysdr-with-plugins
- srsran
- srsran.dev
- suscan
- trunk-recorder
- welle-io

---

Error logs: `x86_64-linux`

cubicsdr
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/h0winyjri026ddvsgid50v0xjhv5zvfj-0e3a785bd2af56d18ff06b56579197b3e89b34ab.patch
patching file src/process/SpectrumVisualProcessor.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/share/doc/CubicSDR -DCMAKE_INSTALL_INFODIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/include -DCMAKE_INSTALL_SBINDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/mfvcr661zjik36ygsba3lcmd6qs7iqdn-cubicsdr-0.2.7 -DUSE_HAMLIB=ON
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

pothos
<pre>patching file blocks/file/BinaryFileSink.cpp
patching file blocks/file/BinaryFileSource.cpp
patching file blocks/file/TextFileSink.cpp
patching file soapy/DemoController.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/share/doc/Pothos -DCMAKE_INSTALL_INFODIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/iwhx9h7c8ky463x3q4svyka4s9pqwqf8-pothos-0.7.1
CMake Error at CMakeLists.txt:4 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
