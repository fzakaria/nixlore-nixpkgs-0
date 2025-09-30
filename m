From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: fix build on Darwin
Date: Tue, 30 Sep 2025 08:08:35 +0000
Message-ID: <447351.c3350547945@nixpkgs.nixlore.dev>
In-Reply-To: <447351@nixpkgs.nixlore.dev>
References: <447351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447351#issuecomment-3350547945
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447351`
Commit: [`35eb4bc001483266f917485a6fc3ee32d5f7938b`](https://github.com/NixOS/nixpkgs/commit/35eb4bc001483266f917485a6fc3ee32d5f7938b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35eb4bc001483266f917485a6fc3ee32d5f7938b..pull/447351/head))
Merge: [`e5e92ad2f2a09e3fe27fbd6d6ccf6588fc4f69d9`](https://github.com/NixOS/nixpkgs/commit/e5e92ad2f2a09e3fe27fbd6d6ccf6588fc4f69d9)

Logs: https://github.com/yapxuan/nixpkgs-review-gha/actions/runs/18122860063

---
### `x86_64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

- cubicsdr
- dump1090-fa
- gnuradio
- gnuradioMinimal
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- libad9361
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapyplutosdr
- soapysdr-with-plugins
- suscan
- trunk-recorder
- urh
- urh.dist
- welle-io

  :white_check_mark: 5 packages built:

- libiio
- libiio.dev
- libiio.lib
- libiio.python (python313Packages.libiio, python313Packages.libiio.dev, python313Packages.libiio.lib, python313Packages.libiio.python)
- python312Packages.libiio (python312Packages.libiio.dev, python312Packages.libiio.lib, python312Packages.libiio.python)

---
### `aarch64-darwin` (sandbox = true)

  :x: 24 packages failed to build:

- cubicsdr
- dump1090-fa
- gnuradio
- gnuradioMinimal
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- libad9361
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- sdrangel
- sdrpp
- sigdigger
- soapyplutosdr
- soapysdr-with-plugins
- suscan
- trunk-recorder
- urh
- urh.dist
- welle-io

  :white_check_mark: 5 packages built:

- libiio
- libiio.dev
- libiio.lib
- libiio.python (python313Packages.libiio, python313Packages.libiio.dev, python313Packages.libiio.lib, python313Packages.libiio.python)
- python312Packages.libiio (python312Packages.libiio.dev, python312Packages.libiio.lib, python312Packages.libiio.python)

---

Error logs: `aarch64-darwin`

libad9361
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation libad9361-0.3: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;test/auto_rate_test_hw.c&#x27;)
substituteStream() in derivation libad9361-0.3: WARNING: pattern iio/iio.h doesn&#x27;t match anything in file &#x27;test/filter_designer_test.c&#x27;
substituteStream() in derivation libad9361-0.3: WARNING: pattern iio/iio.h doesn&#x27;t match anything in file &#x27;test/gen_rates_test.c&#x27;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/share/doc/ad9361 -DCMAKE_INSTALL_INFODIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/strip -DCMAKE_RANLIB=/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/ranlib -DCMAKE_AR=/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/305mf0y21gibsfjbcmlyladlqjmbj04p-libad9361-0.3
CMake Deprecation Warning at CMakeLists.txt:13 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

</pre>
