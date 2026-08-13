From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312: 3.12.13 -> 3.12.14
Date: Thu, 13 Aug 2026 18:41:53 +0000
Message-ID: <552296.c5284938858@nixpkgs.nixlore.dev>
In-Reply-To: <552296@nixpkgs.nixlore.dev>
References: <552296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552296#issuecomment-5284938858
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552296`
Commit: `937cdf10634cb59d21698638e7bc510ad529273c`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- odoo19
- snapmaker-luban

  :x: 51 packages failed to build:

- age-plugin-se
- angr-management
- ao3downloader
- apostrophe
- brutalmaze
- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- cgtcalc
- cockpit
- coconut
- coq-kernel
- dart_frog_cli
- discourse
- discourseAllPlugins
- jaspr_cli
- katawa-shoujo-re-engineered
- kohighlights
- libtorrent-rasterbar-1_2_x
- macs2
- mono_repo
- napari
- netexec
- odoo18
- patray
- playonlinux
- protoc-gen-swift
- qemu_full
- reno
- renpy
- renpyMinimal
- rucio
- sambaFull (samba4Full)
- sccmhunter
- sl1-to-photon
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- spoolman
- swift (swiftPackages.swift)
- swiftPackages.Dispatch (swift-corelibs-libdispatch)
- swift-format (swiftPackages.swift-format)
- swiftPackages.Foundation
- swiftPackages.XCTest
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swiftNoSwiftDriver
- swiftpm (swiftPackages.swiftpm)
- swiftformat
- tribler
- tuliprox
- voicevox
- webdev

  :white_check_mark: 119 packages built:

- abracadabra
- adw-gtk3
- ags
- akkoma-admin-fe
- almo
- ardopc
- ardour
- ardour_8
- aubio
- bazarr
- bitfocus-companion
- bitwarden-desktop
- cosmic-settings-daemon
- cubicsdr
- dart (dart-source)
- dart-sass
- denemo
- direwolf
- direwolf-unstable
- domine
- dump1090-fa
- dumphfdl
- envoy
- fldigi
- flutterPackages-source.v3_32
- freedv
- fvm
- gitbutler
- gitlab
- gitlab-ee
- gnat13Packages.gnatcoll-python3
- gnat14Packages.gnatcoll-python3
- gnatPackages.gnatcoll-python3 (gnat15Packages.gnatcoll-python3)
- gnat16Packages.gnatcoll-python3
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.osmosdr
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-server
- gqrx
- gqrx-gr-audio
- gqrx-portaudio
- gr-dect2
- grig
- hamlib (hamlib_3)
- hamlib_4
- homer
- j2cli
- jekyll
- js8call
- jsonnet
- jtdx
- klog
- knobkraft-orm
- mealie
- melos
- misskey
- n8n
- nextpnr-xilinx
- nipap-cli
- pana
- peertube
- performous
- pflotran
- protoc-gen-dart
- python311
- python312
- python313Packages.soapysdr-with-plugins
- python314Packages.soapysdr-with-plugins
- qlog
- qradiolink
- qsstv
- qtractor
- quarkdown
- quarto
- quartoMinimal
- r2modman
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rtl_433
- rustdesk-flutter
- sapling
- sdrangel
- sdrpp
- serverpod_cli
- servo
- shopware-cli
- sigdigger
- soapyaudio
- soapysdr-with-plugins
- sonic-pi
- srsran
- suscan
- swiften
- tlf
- trunk-recorder
- tulip
- unsure
- vanguards
- vaultwarden-webvault
- vikunja
- vikunja-desktop
- vscode-runner
- waagent
- welle-io
- windmill
- wsjtx
- wsjtz
- xlog
- yadm
- yadmMinimal
- zammad

---

Error logs: `x86_64-linux`

dart_frog_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/l7089whs9yzijv4rkcghj1va45ary60s-source
source root is source/packages/dart_frog_cli
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

jaspr_cli
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/289hnn056izfa6bb58pa1rm3jqykarfl-source
source root is source/packages/jaspr_cli
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

libtorrent-rasterbar-1_2_x
<pre>  File &quot;/nix/store/kw596w2614ig8lyclw5x4iidyds7m5vr-python3.11-setuptools-83.0.0/lib/python3.11/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
  File &quot;/nix/store/kw596w2614ig8lyclw5x4iidyds7m5vr-python3.11-setuptools-83.0.0/lib/python3.11/site-packages/setuptools/_distutils/dist.py&quot;, line 1020, in run_command
    cmd_obj.run()
  File &quot;/nix/store/ndwmzp2j0ncszq2qanrxw1wcz2xhj3zm-python3-3.11.16/lib/python3.11/distutils/command/install_data.py&quot;, line 43, in run
    self.mkpath(self.install_dir)
  File &quot;/nix/store/ndwmzp2j0ncszq2qanrxw1wcz2xhj3zm-python3-3.11.16/lib/python3.11/distutils/cmd.py&quot;, line 338, in mkpath
    dir_util.mkpath(name, mode, dry_run=self.dry_run)
                                        ^^^^^^^^^^^^
  File &quot;/nix/store/ndwmzp2j0ncszq2qanrxw1wcz2xhj3zm-python3-3.11.16/lib/python3.11/distutils/cmd.py&quot;, line 99, in __getattr__
    return getattr(self.distribution, attr)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;B2Distribution&#x27; object has no attribute &#x27;dry_run&#x27;
make[3]: *** [Makefile:553: install-exec-local] Error 1
make[3]: Leaving directory &#x27;/build/source/bindings/python&#x27;
make[2]: *** [Makefile:438: install-am] Error 2
make[2]: Leaving directory &#x27;/build/source/bindings/python&#x27;
make[1]: *** [Makefile:414: install-recursive] Error 1
make[1]: Leaving directory &#x27;/build/source/bindings&#x27;
make: *** [Makefile:670: install-recursive] Error 1</pre>

mono_repo
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/f314rh41s9g3xgvazkc4fz9jfakiczwq-source
source root is source/mono_repo
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>

swiftPackages.swift-unwrapped
<pre>-- Looking for VQ_VERYLOWDISK
-- Looking for VQ_VERYLOWDISK - not found
-- Looking for VQ_FREE_SPACE_CHANGE
-- Looking for VQ_FREE_SPACE_CHANGE - not found
-- Looking for program_invocation_name
-- Looking for program_invocation_name - found
-- Looking for __printflike
-- Looking for __printflike - not found
-- Performing Test C_SUPPORTS_OMIT_LEAF_FRAME_POINTER
-- Performing Test C_SUPPORTS_OMIT_LEAF_FRAME_POINTER - Success
-- Configuring done (14.0s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_ANDROID_ARCH_ABI

-- Build files have been written to: /build/build/swift/libdispatch-linux-x86_64-prefix/src/libdispatch-linux-x86_64-build
ninja: build stopped: subcommand failed.</pre>

tuliprox
<pre>
warning: struct `PlaylistAssistantContext` is never constructed
 --&gt; frontend/src/app/components/playlist/assistant/playlist_assistant_context.rs:4:12
  |
4 | pub struct PlaylistAssistantContext {
  |            ^^^^^^^^^^^^^^^^^^^^^^^^

warning: `frontend` (lib) generated 2 warnings
    Finished `release` profile [optimized] target(s) in 4m 17s
[parse exception: duplicate export name (at 0:23331)]
Fatal: error parsing wasm (try --debug for more info)
2026-08-13T15:03:08.798710Z ERROR error
error from build pipeline

Caused by:
    0: HTML build pipeline failed (1 errors), showing first
    1: error from asset pipeline
    2: running wasm-opt
    3: wasm-opt call to executable &#x27;/nix/store/0hkn0k9bq0brr6wbx2xs3glligf020zp-binaryen-131/bin/wasm-opt&#x27; with args: &#x27;[&quot;--output=/build/source/target/wasm-opt/release/frontend_bg.wasm&quot;, &quot;-O&quot;, &quot;/build/source/frontend/dist/.stage/frontend-2637345138ee9bbb_bg.wasm&quot;, &quot;--all-features&quot;]&#x27; returned a bad status: exit status: 1
2026-08-13T15:03:08.798749Z ERROR error from build pipeline</pre>

webdev
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/s39nc1p2ijs78f7f78wci9hlmky3lcj1-source
source root is source/webdev
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
ln: failed to create symbolic link &#x27;pubspec.lock&#x27; -&gt; &#x27;&#x27;: No such file or directory</pre>
