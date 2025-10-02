From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorrent-rasterbar: fix pkgconfig file
Date: Thu, 02 Oct 2025 08:52:32 +0000
Message-ID: <447945.c3359954186@nixpkgs.nixlore.dev>
In-Reply-To: <447945@nixpkgs.nixlore.dev>
References: <447945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447945#issuecomment-3359954186
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447945`
Commit: `52c9840882bd0fbf76c267dbcb0efc6636eacc62`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- btfs
- deluge (deluge-2_x, deluge-gtk)
- deluge.dist (deluge-2_x.dist)
- deluged
- deluged.dist
- flexget
- flexget.dist
- libtorrent-rasterbar (libtorrent-rasterbar-2_0_x)
- libtorrent-rasterbar.dev (libtorrent-rasterbar-2_0_x.dev)
- libtorrent-rasterbar.python (libtorrent-rasterbar-2_0_x.python, python313Packages.libtorrent-rasterbar, python313Packages.libtorrent-rasterbar.dev, python313Packages.libtorrent-rasterbar.python)
- python312Packages.libtorrent-rasterbar (python312Packages.libtorrent-rasterbar.dev, python312Packages.libtorrent-rasterbar.python)
- qbittorrent
- qbittorrent-enhanced
- qbittorrent-enhanced-nox
- qbittorrent-nox
- tribler
- tribler.dist
- vlc-bittorrent

---

Error logs: `x86_64-linux`

libtorrent-rasterbar
<pre>[ 99%] Building CXX object bindings/python/CMakeFiles/python-libtorrent.dir/src/utility.cpp.o
[ 99%] Building CXX object bindings/python/CMakeFiles/python-libtorrent.dir/src/version.cpp.o
[100%] Linking CXX shared module libtorrent.cpython-313-x86_64-linux-gnu.so
[100%] Built target python-libtorrent
buildPhase completed in 48 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j64 SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash install
[ 88%] Built target torrent-rasterbar
[100%] Built target python-libtorrent
Install the project...
-- Install configuration: &quot;Release&quot;
CMake Error at torrent-rasterbar-pkgconfig/compile-settings-expanded.cmake:7:
  Parse error.  Expected a newline, got identifier with text &quot;set&quot;.
Call Stack (most recent call first):
  torrent-rasterbar-pkgconfig/generate-pkg-config.cmake:4 (include)
  cmake_install.cmake:46 (include)

make: *** [Makefile:100: install] Error 1</pre>

python312Packages.libtorrent-rasterbar
<pre>[ 99%] Building CXX object bindings/python/CMakeFiles/python-libtorrent.dir/src/utility.cpp.o
[ 99%] Building CXX object bindings/python/CMakeFiles/python-libtorrent.dir/src/version.cpp.o
[100%] Linking CXX shared module libtorrent.cpython-312-x86_64-linux-gnu.so
[100%] Built target python-libtorrent
buildPhase completed in 44 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j64 SHELL=/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash install
[ 88%] Built target torrent-rasterbar
[100%] Built target python-libtorrent
Install the project...
-- Install configuration: &quot;Release&quot;
CMake Error at torrent-rasterbar-pkgconfig/compile-settings-expanded.cmake:7:
  Parse error.  Expected a newline, got identifier with text &quot;set&quot;.
Call Stack (most recent call first):
  torrent-rasterbar-pkgconfig/generate-pkg-config.cmake:4 (include)
  cmake_install.cmake:46 (include)

make: *** [Makefile:100: install] Error 1</pre>
