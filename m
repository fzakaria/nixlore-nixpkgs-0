From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: viber: error while loading shared libraries: libxshmfence.so.1
Date: Thu, 06 Aug 2026 19:35:47 +0000
Message-ID: <549968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549968
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Binary fails to run:

```console
[nix-shell:~]$ viber
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory
```

### Steps to reproduce

```bash
nix-shell -p viber
viber
```

### Expected behaviour

Binary should not fail with a `cannot open shared object file` error. Duh

### Screenshots

_No response_

### Relevant log output

```console
[user@system:~]$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p viber
this derivation will be built:
  /nix/store/82dgcyjs602491ivs9zlbv0176g9wq7d-viber-27.3.0.2.drv
this path will be fetched (128.4 KiB download, 599.7 KiB unpacked):
  /nix/store/djlzfylri0xhx6q2f6v9x2ykmbwdjb4d-tslib-1.24
copying path '/nix/store/djlzfylri0xhx6q2f6v9x2ykmbwdjb4d-tslib-1.24' from 'https://cache.nixos.org'...
building '/nix/store/82dgcyjs602491ivs9zlbv0176g9wq7d-viber-27.3.0.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/xcxcxr30fiiz11i5hz2k5v2bk4wvhc7v-viber.deb
source root is root
setting SOURCE_DATE_EPOCH to timestamp 1771504959 of file "root/opt/viber/qml/QtWebEngine/libqtwebenginequickplugin.so"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
patchelf: cannot find section '.interp'. The input file is most likely statically linked
Running phase: fixupPhase
checking for references to /build/ in /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2...
patching script interpreter paths in /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2

[nix-shell:~]$ viber
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory

[nix-shell:~]$ ldd /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libxml2.so.2: no version information available (required by /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineCore.so.6)
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libxml2.so.2: no version information available (required by /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineCore.so.6)
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libxml2.so.2: no version information available (required by /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineCore.so.6)
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libxml2.so.2: no version information available (required by /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineCore.so.6)
/nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/Viber: /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libxml2.so.2: no version information available (required by /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineCore.so.6)
	linux-vdso.so.1 (0x000073b420d30000)
	libXss.so.1 => /nix/store/mgilpndnwz54gc6b8izrm0wyjww8klf4-libxscrnsaver-1.2.5/lib/libXss.so.1 (0x000073b420d1f000)
	libGL.so.1 => /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libGL.so.1 (0x000073b420c92000)
	libXext.so.6 => /nix/store/kv43m4wf4wiw63pgvfz4cawg1aazlpqf-libxext-1.3.7/lib/libXext.so.6 (0x000073b420c7b000)
	libX11.so.6 => /nix/store/6f2h1w0lr8kvj442cj3m756dgh323h06-libx11-1.8.13/lib/libX11.so.6 (0x000073b420b2b000)
	libQt6StateMachine.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6StateMachine.so.6 (0x000073b420abc000)
	libQt6Sql.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Sql.so.6 (0x000073b420a57000)
	libQt6Multimedia.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Multimedia.so.6 (0x000073b420860000)
	libQt6WebSockets.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebSockets.so.6 (0x000073b420819000)
	libQt6WebEngineQuick.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineQuick.so.6 (0x000073b42072b000)
	libicui18n.so.60 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libicui18n.so.60 (0x000073b420000000)
	libicuuc.so.60 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libicuuc.so.60 (0x000073b41fa00000)
	libdl.so.2 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libdl.so.2 (0x000073b420726000)
	libicudata.so.60 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libicudata.so.60 (0x000073b41de00000)
	libthorvg.so.1 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libthorvg.so.1 (0x000073b41fe53000)
	libxkbcommon.so.0 => /nix/store/f7dllvig9i72z13kzxczwq7wy8a1jpgg-libxkbcommon-1.13.2/lib/libxkbcommon.so.0 (0x000073b4206c4000)
	libQt6QuickTemplates2.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6QuickTemplates2.so.6 (0x000073b41da00000)
	libQt6Concurrent.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Concurrent.so.6 (0x000073b4206b7000)
	libQt6WebEngineCore.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebEngineCore.so.6 (0x000073b412800000)
	libQt6WebChannelQuick.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebChannelQuick.so.6 (0x000073b4206a2000)
	libQt6WebChannel.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6WebChannel.so.6 (0x000073b420659000)
	libpthread.so.0 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libpthread.so.0 (0x000073b420654000)
	libQt6Quick.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Quick.so.6 (0x000073b411e00000)
	libQt6OpenGL.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6OpenGL.so.6 (0x000073b41dd39000)
	libQt6Gui.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Gui.so.6 (0x000073b411200000)
	libQt6DBus.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6DBus.so.6 (0x000073b412711000)
	libGLX.so.0 => /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libGLX.so.0 (0x000073b42061e000)
	libOpenGL.so.0 => /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libOpenGL.so.0 (0x000073b4205f1000)
	libQt6QmlMeta.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6QmlMeta.so.6 (0x000073b4205b8000)
	libQt6QmlModels.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6QmlModels.so.6 (0x000073b4110bc000)
	libQt6QmlWorkerScript.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6QmlWorkerScript.so.6 (0x000073b41fe37000)
	libQt6Qml.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Qml.so.6 (0x000073b410800000)
	libQt6Network.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Network.so.6 (0x000073b410400000)
	libQt6Core.so.6 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libQt6Core.so.6 (0x000073b40fc00000)
	libstdc++.so.6 => /nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib/libstdc++.so.6 (0x000073b40f800000)
	libm.so.6 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libm.so.6 (0x000073b410fc4000)
	libgcc_s.so.1 => /nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib/libgcc_s.so.1 (0x000073b41f9d3000)
	libc.so.6 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libc.so.6 (0x000073b40f400000)
	/nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/ld-linux-x86-64.so.2 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib64/ld-linux-x86-64.so.2 (0x000073b420d32000)
	libGLdispatch.so.0 => /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libGLdispatch.so.0 (0x000073b41d947000)
	libxcb.so.1 => /nix/store/im7lyg00c4g3fh0pm6gamlyhr374634d-libxcb-1.17.0/lib/libxcb.so.1 (0x000073b41dd0d000)
	libpulse.so.0 => /nix/store/c90fysvnhkyjwbyjxgbfz8lqq1alps76-libpulseaudio-17.0/lib/libpulse.so.0 (0x000073b4126bd000)
	libpng16.so.16 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libpng16.so.16 (0x000073b40f000000)
	libwebp.so.7 => /nix/store/fxlqhiw76bia54wmg4k3q55a41qcv0g0-libwebp-1.6.0/lib/libwebp.so.7 (0x000073b410f11000)
	libgomp.so.1 => /nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib/libgomp.so.1 (0x000073b41266b000)
	libatomic.so.1 => /nix/store/w2nk3f7prwzpm6h13rfxh8lh46yfdysj-gcc-15.3.0-lib/lib/libatomic.so.1 (0x000073b42059f000)
	librt.so.1 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/librt.so.1 (0x000073b41fe32000)
	libxcb-dri3.so.0 => /nix/store/im7lyg00c4g3fh0pm6gamlyhr374634d-libxcb-1.17.0/lib/libxcb-dri3.so.0 (0x000073b41fe2b000)
	libsmime3.so => /nix/store/cq1l9q4gpj6nqyalg2jjdays4z8hwypm-nss-3.112.5/lib/libsmime3.so (0x000073b41d918000)
	libnss3.so => /nix/store/cq1l9q4gpj6nqyalg2jjdays4z8hwypm-nss-3.112.5/lib/libnss3.so (0x000073b4106bc000)
	libnssutil3.so => /nix/store/cq1l9q4gpj6nqyalg2jjdays4z8hwypm-nss-3.112.5/lib/libnssutil3.so (0x000073b411dcb000)
	libplds4.so => /nix/store/qbq5fji8v4sz1aqzpj8839nxyp2jl3bz-nspr-4.39/lib/libplds4.so (0x000073b41fe24000)
	libplc4.so => /nix/store/qbq5fji8v4sz1aqzpj8839nxyp2jl3bz-nspr-4.39/lib/libplc4.so (0x000073b41fe1d000)
	libnspr4.so => /nix/store/qbq5fji8v4sz1aqzpj8839nxyp2jl3bz-nspr-4.39/lib/libnspr4.so (0x000073b411d86000)
	libgio-2.0.so.0 => /nix/store/wjvib527dhnf4w04m1axnjv05yr60jn3-glib-2.88.1/lib/libgio-2.0.so.0 (0x000073b40ec00000)
	libgobject-2.0.so.0 => /nix/store/wjvib527dhnf4w04m1axnjv05yr60jn3-glib-2.88.1/lib/libgobject-2.0.so.0 (0x000073b410657000)
	libglib-2.0.so.0 => /nix/store/wjvib527dhnf4w04m1axnjv05yr60jn3-glib-2.88.1/lib/libglib-2.0.so.0 (0x000073b40fa9e000)
	libz.so.1 => /nix/store/fkcbg2c1w29jr5yp9awai9w3v1wvxdk9-zlib-1.3.2/lib/libz.so.1 (0x000073b41f9b4000)
	libresolv.so.2 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libresolv.so.2 (0x000073b411d74000)
	libopus.so.0 => /nix/store/qx470axrcikywh1xb4v5pw5h3ir4nb5f-libopus-1.6.1/lib/libopus.so.0 (0x000073b41038a000)
	libXcomposite.so.1 => /nix/store/9v11p48vig7zjhzhyp0rmyqfv86mrrs9-libxcomposite-0.4.7/lib/libXcomposite.so.1 (0x000073b41fe14000)
	libXdamage.so.1 => /nix/store/arhkkww0nrlqasvzfz84s107y71rif5h-libxdamage-1.1.7/lib/libXdamage.so.1 (0x000073b41f9af000)
	libXfixes.so.3 => /nix/store/jspw8kvrc52gbj14awvcy0x40qfk60n5-libxfixes-6.0.2/lib/libXfixes.so.3 (0x000073b41dd05000)
	libXrandr.so.2 => /nix/store/hcn3biyg529b5wq9mqhlhdr5awiiwyc7-libxrandr-1.5.5/lib/libXrandr.so.2 (0x000073b41265e000)
	libXrender.so.1 => /nix/store/vipia49afaix6ll31p90wvc774wl2n97-libxrender-0.9.12/lib/libXrender.so.1 (0x000073b410f05000)
	libXtst.so.6 => /nix/store/p4aa19whijf61p32a6xsczvwv1rrhd20-libxtst-1.2.5/lib/libXtst.so.6 (0x000073b410efd000)
	libgbm.so.1 => /nix/store/m2r2yjknh4grrafd39j016c75rqlkp54-mesa-libgbm-26.1.3/lib/libgbm.so.1 (0x000073b410ef6000)
	libEGL.so.1 => /nix/store/bcm3mwyfja8rd2y995vcnzq06b341nnz-libglvnd-1.7.0/lib/libEGL.so.1 (0x000073b410ee0000)
	libdrm.so.2 => /nix/store/yn0rhgsnnkx8rfn6lmnnb179j6h2mmp1-libdrm-2.4.134/lib/libdrm.so.2 (0x000073b40fa85000)
	libdbus-1.so.3 => /nix/store/m32vbnhl394m9q8x73y8p1zppxsb3ipi-dbus-1.16.2-lib/lib/libdbus-1.so.3 (0x000073b40f7a6000)
	libfontconfig.so.1 => /nix/store/06xhsrgnf0ffca8zklbhwx1hmxajasdb-fontconfig-2.18.2-lib/lib/libfontconfig.so.1 (0x000073b40f72e000)
	libfreetype.so.6 => /nix/store/m3fklrivqli4arqqc600m4iv6ialc091-freetype-2.14.3/lib/libfreetype.so.6 (0x000073b40f647000)
	libexpat.so.1 => /nix/store/91hg1nrgzxci4bbiwjnqw7x8lgwqy1n0-expat-2.8.2/lib/libexpat.so.1 (0x000073b40f618000)
	libwebpmux.so.3 => /nix/store/fxlqhiw76bia54wmg4k3q55a41qcv0g0-libwebp-1.6.0/lib/libwebpmux.so.3 (0x000073b410ed2000)
	libwebpdemux.so.2 => /nix/store/fxlqhiw76bia54wmg4k3q55a41qcv0g0-libwebp-1.6.0/lib/libwebpdemux.so.2 (0x000073b410650000)
	libXi.so.6 => /nix/store/cpjf2fhl82lxjsi2n7kkzk77kpkxvw58-libxi-1.8.3/lib/libXi.so.6 (0x000073b410376000)
	libasound.so.2 => /nix/store/71ng8shgss15xpxmjs935cjdxsq2jwxd-alsa-lib-1.2.16.1/lib/libasound.so.2 (0x000073b40f2d1000)
	libsnappy.so.1 => /nix/store/f63skmx2b4nimc9hmky5hqvbbkgh02bs-snappy-1.2.2/lib/libsnappy.so.1 (0x000073b40f609000)
	libudev.so.1 => /nix/store/hz2c9dgirq57csa0v0laas9cah5h49dl-systemd-minimal-libs-261.1/lib/libudev.so.1 (0x000073b40ee6a000)
	libminizip.so.1 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libminizip.so.1 (0x000073b40e800000)
	libxshmfence.so.1 => not found
	libxml2.so.2 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libxml2.so.2 (0x000073b40eab9000)
	libxslt.so.1 => /nix/store/by4qzqvyca7fqbzzf996hzdv99yv7kd1-libxslt-1.1.45/lib/libxslt.so.1 (0x000073b40f290000)
	libxkbfile.so.1 => /nix/store/w428qpsw6xpvkrmairs54g7s4a3n4szy-libxkbfile-1.2.0/lib/libxkbfile.so.1 (0x000073b40f268000)
	libgthread-2.0.so.0 => /nix/store/wjvib527dhnf4w04m1axnjv05yr60jn3-glib-2.88.1/lib/libgthread-2.0.so.0 (0x000073b411d6f000)
	libzstd.so.1 => /nix/store/9nizcmvz2699nkrbzxx8xsp5d8jp686w-zstd-1.5.7/lib/libzstd.so.1 (0x000073b40e72b000)
	libgssapi_krb5.so.2 => /nix/store/qiwg67zp9w898zwr57g2lnhmhk0bifxa-krb5-1.22.2-lib/lib/libgssapi_krb5.so.2 (0x000073b40ea62000)
	libbrotlidec.so.1 => /nix/store/kv6x4rhvmmxcymnmvn868vb49sra14i1-brotli-1.2.0-lib/lib/libbrotlidec.so.1 (0x000073b40f259000)
	libssl.so.3 => /nix/store/39jzpf9ray7mxjnlmqbrxlyz0dsz0448-openssl-3.6.3/lib/libssl.so.3 (0x000073b40e611000)
	libcrypto.so.3 => /nix/store/39jzpf9ray7mxjnlmqbrxlyz0dsz0448-openssl-3.6.3/lib/libcrypto.so.3 (0x000073b40de00000)
	libdouble-conversion.so.3 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libdouble-conversion.so.3 (0x000073b40da00000)
	libb2.so.1 => /nix/store/84c03lshiz7sf4zah0fpl849zkvmb9g6-viber-27.3.0.2/opt/viber/lib/libb2.so.1 (0x000073b40d600000)
	libXau.so.6 => /nix/store/nmrcjbyy3rwhki4k97r39lzfa8vzpwmm-libxau-1.0.12/lib/libXau.so.6 (0x000073b410647000)
	libXdmcp.so.6 => /nix/store/pd1p9jb28bglgskbhx2b8m0rj9za6app-libxdmcp-1.1.5/lib/libXdmcp.so.6 (0x000073b40f251000)
	libpulsecommon-17.0.so => /nix/store/c90fysvnhkyjwbyjxgbfz8lqq1alps76-libpulseaudio-17.0/lib/pulseaudio/libpulsecommon-17.0.so (0x000073b40e58c000)
	libsharpyuv.so.0 => /nix/store/fxlqhiw76bia54wmg4k3q55a41qcv0g0-libwebp-1.6.0/lib/libsharpyuv.so.0 (0x000073b40f247000)
	libgmodule-2.0.so.0 => /nix/store/wjvib527dhnf4w04m1axnjv05yr60jn3-glib-2.88.1/lib/libgmodule-2.0.so.0 (0x000073b40f240000)
	libmount.so.1 => /nix/store/kd1vr354d8kgcyi7cvwcxrv9pgds17i6-util-linux-minimal-2.42.2-lib/lib/libmount.so.1 (0x000073b40e50c000)
	libselinux.so.1 => /nix/store/27cx0d02va19bz1l1wj3x67n7hg7j3f8-libselinux-3.10/lib/libselinux.so.1 (0x000073b40ee34000)
	libffi.so.8 => /nix/store/9f9kydhbnmsxi8w5wh1x91xjzg757vjl-libffi-3.7.1/lib/libffi.so.8 (0x000073b40ee1f000)
	libpcre2-8.so.0 => /nix/store/gvn2w8kxsxdjh1nsw88gp9fjyrcxwmkj-pcre2-10.47/lib/libpcre2-8.so.0 (0x000073b40dd51000)
	libsystemd.so.0 => /nix/store/qbi7rklwwrfqims0h05rdv0585cr0xa6-systemd-minimal-261.1/lib/libsystemd.so.0 (0x000073b40d200000)
	libbz2.so.1 => /nix/store/5ip9nvln2q56cqwxc4ijmpvnmj5vfxlb-bzip2-1.0.8/lib/libbz2.so.1 (0x000073b40ea4d000)
	libkrb5.so.3 => /nix/store/qiwg67zp9w898zwr57g2lnhmhk0bifxa-krb5-1.22.2-lib/lib/libkrb5.so.3 (0x000073b40dc76000)
	libk5crypto.so.3 => /nix/store/qiwg67zp9w898zwr57g2lnhmhk0bifxa-krb5-1.22.2-lib/lib/libk5crypto.so.3 (0x000073b40ea1d000)
	libcom_err.so.3 => /nix/store/qiwg67zp9w898zwr57g2lnhmhk0bifxa-krb5-1.22.2-lib/lib/libcom_err.so.3 (0x000073b40f23a000)
	libkrb5support.so.0 => /nix/store/qiwg67zp9w898zwr57g2lnhmhk0bifxa-krb5-1.22.2-lib/lib/libkrb5support.so.0 (0x000073b40ea0f000)
	libkeyutils.so.1 => /nix/store/116ggk05qjp9v0wprwag1mw7g13ara96-keyutils-1.6.3-lib/lib/libkeyutils.so.1 (0x000073b40ee18000)
	libbrotlicommon.so.1 => /nix/store/kv6x4rhvmmxcymnmvn868vb49sra14i1-brotli-1.2.0-lib/lib/libbrotlicommon.so.1 (0x000073b40e4e9000)
	libsndfile.so.1 => /nix/store/g1wsridnxsfm52i7klwibh80x7ripzis-libsndfile-1.2.2/lib/libsndfile.so.1 (0x000073b40d96a000)
	libblkid.so.1 => /nix/store/kd1vr354d8kgcyi7cvwcxrv9pgds17i6-util-linux-minimal-2.42.2-lib/lib/libblkid.so.1 (0x000073b40e485000)
	libFLAC.so.14 => /nix/store/7jb1issv1yb0r75v55ijgx6isyvf0fs0-flac-1.5.0/lib/libFLAC.so.14 (0x000073b40d8e1000)
	libvorbis.so.0 => /nix/store/jgq86hmm9jv6c62ja0p6fd596d3ap0aw-libvorbis-1.3.7/lib/libvorbis.so.0 (0x000073b40dc39000)
	libvorbisenc.so.2 => /nix/store/jgq86hmm9jv6c62ja0p6fd596d3ap0aw-libvorbis-1.3.7/lib/libvorbisenc.so.2 (0x000073b40d835000)
	libogg.so.0 => /nix/store/a5z68qrqk6mw26a0pw9slpn0nh3f3gxw-libogg-1.3.6/lib/libogg.so.0 (0x000073b40dc2e000)
	libmpg123.so.0 => /nix/store/imgbg1bq9rzqsb0gqjf2f322r0yx89x1-libmpg123-1.33.6/lib/libmpg123.so.0 (0x000073b40d59f000)
	libmp3lame.so.0 => /nix/store/g2mf7rdgddlz3cigy21brw894jbbxpnq-lame-3.100-lib/lib/libmp3lame.so.0 (0x000073b40d522000)
	libmvec.so.1 => /nix/store/qqiqd3ah10x8hzsif4j1y4xc1miw23nx-glibc-2.42-67/lib/libmvec.so.1 (0x000073b40d427000)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.6, NixOS, 26.11 (Zokor), 26.11.20260805.b7c2ada`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/1dffznc7fgw6xnzssy1h4waxz63i11qa-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549968
