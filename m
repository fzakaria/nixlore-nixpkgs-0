From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: avoid builtin libraries where possible
Date: Thu, 18 Sep 2025 18:04:11 +0000
Message-ID: <444063.c3308866006@nixpkgs.nixlore.dev>
In-Reply-To: <444063@nixpkgs.nixlore.dev>
References: <444063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444063#issuecomment-3308866006
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444063`
Commit: `612d5801e2e47925d538ab99689aba0e057aa53d`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- find-billy
- godot (godotPackages.godot, godotPackages_4.godot, godotPackages_4_5.godot, godot_4, godot_4_5)
- godot-mono (godotPackages.godot-mono, godotPackages_4.godot-mono, godotPackages_4_5.godot-mono, godot_4-mono, godot_4_5-mono)
- godot-mono.debug (godotPackages.godot-mono.debug, godotPackages_4.godot-mono.debug, godotPackages_4_5.godot-mono.debug, godot_4-mono.debug, godot_4_5-mono.debug)
- godot-mono.man (godotPackages.godot-mono.man, godotPackages_4.godot-mono.man, godotPackages_4_5.godot-mono.man, godot_4-mono.man, godot_4_5-mono.man)
- godot.debug (godotPackages.godot.debug, godotPackages_4.godot.debug, godotPackages_4_5.godot.debug, godot_4.debug, godot_4_5.debug)
- godot.man (godotPackages.godot.man, godotPackages_4.godot.man, godotPackages_4_5.godot.man, godot_4.man, godot_4_5.man)
- godotPackages.export-template (godotPackages_4.export-template, godotPackages_4_5.export-template)
- godotPackages.export-template-mono (godotPackages_4.export-template-mono, godotPackages_4_5.export-template-mono)
- godotPackages.export-template-mono.debug (godotPackages_4.export-template-mono.debug, godotPackages_4_5.export-template-mono.debug)
- godotPackages.export-template.debug (godotPackages_4.export-template.debug, godotPackages_4_5.export-template.debug)

  :white_check_mark: 23 packages built:

- arrow
- godotPackages_4_3.export-template
- godotPackages_4_3.export-template-mono
- godotPackages_4_3.export-template-mono.debug
- godotPackages_4_3.export-template.debug
- godot_4_3 (godotPackages_4_3.godot)
- godot_4_3-mono (godotPackages_4_3.godot-mono)
- godot_4_3-mono.debug (godotPackages_4_3.godot-mono.debug)
- godot_4_3-mono.man (godotPackages_4_3.godot-mono.man)
- godot_4_3.debug (godotPackages_4_3.godot.debug)
- godot_4_3.man (godotPackages_4_3.godot.man)
- godotPackages_4_4.export-template
- godotPackages_4_4.export-template-mono
- godotPackages_4_4.export-template-mono.debug
- godotPackages_4_4.export-template.debug
- godot_4_4 (godotPackages_4_4.godot)
- godot_4_4-mono (godotPackages_4_4.godot-mono)
- godot_4_4-mono.debug (godotPackages_4_4.godot-mono.debug)
- godot_4_4-mono.man (godotPackages_4_4.godot-mono.man)
- godot_4_4.debug (godotPackages_4_4.godot.debug)
- godot_4_4.man (godotPackages_4_4.godot.man)
- opengamepadui
- pixelorama

---

Error logs: `x86_64-linux`

godot
<pre>Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwMath.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwMemPool.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwPostEffect.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRaster.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRenderer.cpp ...
Linking Static Library bin/obj/modules/libmodule_fbx.linuxbsd.editor.x86_64.a ...
Ranlib Library bin/obj/modules/libmodule_fbx.linuxbsd.editor.x86_64.a ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRle.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwShape.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwStroke.cpp ...
Compiling thirdparty/thorvg/src/loaders/external_webp/tvgWebpLoader.cpp ...
Compiling thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.cpp ...
Compiling modules/theora/register_types.cpp ...
thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.cpp:24:10: fatal error: turbojpeg.h: No such file or directory
   24 | #include &lt;turbojpeg.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
scons: *** [bin/obj/thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.linuxbsd.editor.x86_64.o] Error 1
scons: building terminated because of errors.
INFO: Time elapsed: 00:00:17.94</pre>

godotPackages.export-template
<pre>Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwImage.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwMath.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwMemPool.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwPostEffect.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRaster.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRenderer.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRle.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwShape.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwStroke.cpp ...
Compiling thirdparty/thorvg/src/loaders/external_webp/tvgWebpLoader.cpp ...
Compiling thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.cpp ...
Compiling modules/theora/register_types.cpp ...
Compiling modules/theora/video_stream_theora.cpp ...
thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.cpp:24:10: fatal error: turbojpeg.h: No such file or directory
   24 | #include &lt;turbojpeg.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
scons: *** [bin/obj/thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.linuxbsd.template_release.x86_64.o] Error 1
scons: building terminated because of errors.
INFO: Time elapsed: 00:00:47.37</pre>

godotPackages.export-template-mono
<pre>Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwMath.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwMemPool.cpp ...
Linking Static Library bin/obj/modules/libmodule_fbx.linuxbsd.template_release.x86_64.a ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwPostEffect.cpp ...
Ranlib Library bin/obj/modules/libmodule_fbx.linuxbsd.template_release.x86_64.a ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRaster.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRenderer.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwRle.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwShape.cpp ...
Compiling thirdparty/thorvg/src/renderer/sw_engine/tvgSwStroke.cpp ...
Compiling thirdparty/thorvg/src/loaders/external_webp/tvgWebpLoader.cpp ...
Compiling thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.cpp ...
thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.cpp:24:10: fatal error: turbojpeg.h: No such file or directory
   24 | #include &lt;turbojpeg.h&gt;
      |          ^~~~~~~~~~~~~
compilation terminated.
Compiling modules/theora/register_types.cpp ...
scons: *** [bin/obj/thirdparty/thorvg/src/loaders/external_jpg/tvgJpgLoader.linuxbsd.template_release.x86_64.o] Error 1
scons: building terminated because of errors.
INFO: Time elapsed: 00:00:19.77</pre>
