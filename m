From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: 125-unstable-2025-07-25 -> 137-unstable-2026-03-12, enable x11 and pipewire, zed-editor: 0.226.5 -> 0.228.0
Date: Mon, 12 Jan 2026 18:08:07 +0000
Message-ID: <478907.c3739822021@nixpkgs.nixlore.dev>
In-Reply-To: <478907@nixpkgs.nixlore.dev>
References: <478907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478907#issuecomment-3739822021
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478907`
Commit: `28a9fef3416b3dde8876ff24d3f0db0822577bd9`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- livekit-libwebrtc
- livekit-libwebrtc.dev
- zed-editor
- zed-editor.remote_server

---

Error logs: `aarch64-darwin`

livekit-libwebrtc
<pre>patching file third_party/dav1d/BUILD.gn
applying patch /nix/store/lnfqqcqmgqipa4iblpv93d0gw3qf4zws-0001-shared-libraries.patch
patching file BUILD.gn
patching script interpreter paths in build/toolchain/apple/linker_driver.py
build/toolchain/apple/linker_driver.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/2z6flh9lzw7bq5z7vs8bl49qavi7p80q-python3-3.13.11-env/bin/python3&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./third_party/nasm/autoconf/helpers/config.guess
Updating Autotools / GNU config script to a newer upstream version: ./third_party/breakpad/breakpad/autotools/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
gn flags: is_debug=false rtc_include_tests=false target_os=\&quot;mac\&quot; target_cpu=\&quot;arm64\&quot; treat_warnings_as_errors=false rtc_enable_protobuf=false rtc_include_tests=false rtc_build_examples=false rtc_build_tools=false rtc_libvpx_build_vp9=true enable_libaom=true use_dummy_lastchange=true is_component_build=true enable_stripping=true rtc_use_h264=true rtc_use_h265=true use_custom_libcxx=false use_custom_libcxx_for_host=false use_llvm_libatomic=false use_libcxx_modules=false use_rtti=true mac_deployment_target=\&quot;14.0\&quot; rtc_enable_symbol_export=true rtc_enable_objc_symbol_export=true rtc_include_dav1d_in_internal_decoder_factory=true clang_use_chrome_plugins=false use_lld=false clang_base_path=\&quot;/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7\&quot;
Generating compile_commands took 45ms
Done. Made 2251 targets from 400 files in 3918ms
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j6 :default api/audio_codecs:builtin_audio_decoder_factory api/task_queue:default_task_queue_factory sdk:native_api sdk:default_codec_factory_objc pc:peer_connection sdk:videocapture_objc sdk:mac_framework_objc
ninja: error: &#x27;../../../../../../../store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/lib/clang/21/lib/darwin/libclang_rt.osx.a&#x27;, needed by &#x27;obj/third_party/protobuf/libprotoc_lib.a&#x27;, missing and no known rule to make it</pre>
