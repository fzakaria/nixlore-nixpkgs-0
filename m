From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] wget: add patches for several CVEs
Date: Sat, 11 Jul 2026 21:06:05 +0000
Message-ID: <540833.r4678758576@nixpkgs.nixlore.dev>
In-Reply-To: <540833@nixpkgs.nixlore.dev>
References: <540833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540833#pullrequestreview-4678758576
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine, build failures are unrelated.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540833`
Commit: `a26dae7e713a856387f3be40b2be06abc99c44ca`

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- openrussian-cli
- python313Packages.gradio
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.smolagents
- python314Packages.txtai
- rembg

  :white_check_mark: 134 packages built:

- abcde
- aider-chat
- aider-chat-full
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-help
- aider-chat-with-playwright
- airgeddon
- alpaca
- alpine-make-rootfs
- apt-mirror
- apx
- apx-gui
- argus
- asterisk (asterisk-lts, asterisk_22)
- asterisk-ldap
- asterisk_20 (asterisk-stable)
- asterisk_23
- audiobookshelf
- auto-editor
- bochs
- boxbuddy
- bozohttpd
- bozohttpd-minimal
- cloud-init
- cloud-utils
- convertx
- dasht
- datalad (python313Packages.datalad)
- datalad-gooey (python313Packages.datalad-gooey)
- debootstrap
- dillo-plus
- distrobox
- distrobuilder
- eggnog-mapper
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffsubsync
- fwknop
- git-annex (haskellPackages.git-annex)
- git-annex-metadata-gui
- git-sim
- gruut (python313Packages.gruut)
- gtk-pipe-viewer
- hedgedoc-cli
- hyprwhspr-rs
- imagination
- imsprog
- ipfetch
- junest
- justbuild
- kdePackages.kdenlive
- kontainer
- lacus
- liquidsoap
- manim (python313Packages.manim)
- manim-slides
- markitdown-mcp
- midivisualizer
- mpvScripts.autosubsync-mpv
- navi
- newelle
- nextflow
- nf-test
- noctalia-shell
- open-webui
- pcsc-tools
- peek
- pipe-viewer
- pleroma
- podget
- pokemmo-installer
- printrun
- python313Packages.aigpy
- python313Packages.auditok
- python313Packages.datalad-next
- python313Packages.gdsfactory
- python313Packages.git-annex-adapter
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.heudiconv
- python313Packages.lacuscore
- python313Packages.manimgl
- python313Packages.markitdown
- python313Packages.moderngl-window
- python313Packages.pydub
- python313Packages.pyglet
- python313Packages.pypasser
- python313Packages.pyrender
- python313Packages.pytmx
- python313Packages.tami4edgeapi
- python313Packages.vmas
- python314Packages.aigpy
- python314Packages.auditok
- python314Packages.datalad
- python314Packages.datalad-gooey
- python314Packages.datalad-next
- python314Packages.git-annex-adapter
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.gruut
- python314Packages.heudiconv
- python314Packages.lacuscore
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.markitdown
- python314Packages.moderngl-window
- python314Packages.pydub
- python314Packages.pyglet
- python314Packages.pypasser
- python314Packages.pyrender
- python314Packages.pytmx
- python314Packages.tami4edgeapi
- restream
- rofi-screenshot
- seconlay
- simple-dlna-browser
- steamtinkerlaunch
- stylish
- tests.home-assistant-components.tami4
- tidal-dl
- tlaps
- tone
- ubports-pdk
- vmctl
- wget
- wgetpaste
- whisper-cpp
- whisper-cpp-vulkan
- wlr-layout-ui
- wsl-vpnkit
- yle-dl
- zpool-auto-expand-partitions

---

Error logs: `aarch64-linux`

openrussian-cli
<pre>applying patch /nix/store/akx533abb7j5pfm67nzs3043klv4wxdz-984e555acbadbd1aed7df17ab53e2c586a2f8f68.patch
patching file postprocess.sql
applying patch /nix/store/pxwvdsknzlnq97v7z51y1c9wcb8pn6yh-use-mawk.patch
patching file Makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/vdi1l5bd0cl7x0aj10j1wvw53yy3jy2d-bash-5.3p9/bin/bash LUA=/nix/store/za2cix7wyq76ga247f0zwd3gmyy4a13y-lua-5.3.6-env/bin/lua LUAC=/nix/store/za2cix7wyq76ga247f0zwd3gmyy4a13y-lua-5.3.6-env/bin/luac
echo &quot;#!/nix/store/za2cix7wyq76ga247f0zwd3gmyy4a13y-lua-5.3.6-env/bin/lua&quot; &gt;openrussian
/nix/store/za2cix7wyq76ga247f0zwd3gmyy4a13y-lua-5.3.6-env/bin/luac -o - openrussian.lua &gt;&gt;openrussian
chmod a+x openrussian
rm -f openrussian-sqlite3.db
unzip -p openrussian-sql.zip openrussian.sql | mawk -f ./mysql2sqlite - | sqlite3 openrussian-sqlite3.db
*** buffer overflow detected ***: terminated
sqlite3 openrussian-sqlite3.db -batch &lt;postprocess.sql
Parse error near line 3: no such table: expressions_words
Parse error near line 5: no such table: categories_words2
Parse error near line 21: no such table: conjugations
make: *** [Makefile:29: openrussian-sqlite3.db] Error 1</pre>

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 5 minutes 39 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 5 minutes 29 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>
