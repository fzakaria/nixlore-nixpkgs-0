From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ioquake3: fix riscv cross-compiation
Date: Sat, 15 Aug 2026 11:28:45 +0000
Message-ID: <550737.c5302017517@nixpkgs.nixlore.dev>
In-Reply-To: <550737@nixpkgs.nixlore.dev>
References: <550737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550737#issuecomment-5302017517
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550737`
Commit: `5252590203eca927b74d473481b94db0a8efeb97`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ioq3-scion
- quake3arena
- quake3arena-hires

  :white_check_mark: 3 packages built:

- ioquake3
- quake3demo
- quake3demo-hires

---

ioq3-scion
<pre>structuredAttrs is enabled
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p1k03anfc6x7hcgl3pw0qynhhb1l8ggi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/share/doc/ioq3-scion -DCMAKE_INSTALL_INFODIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/lib -DCMAKE_STRIP=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/ranlib -DCMAKE_AR=/nix/store/3d1c302vw7kc8a5vknhmn34c0pd7zm6m-gcc-wrapper-15.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14 -DCMAKE_INSTALL_PREFIX=/nix/store/7plgds1ikjgsmxc7sip3zxvcwwgzs0cf-ioq3-scion-unstable-2024-12-14/share/ioquake3 -DUSE_INTERNAL_LIBS:BOOL=TRUE
CMake Warning:
  Ignoring extra path from command line:

   &quot;..&quot;

CMake Error: The source directory &quot;/build/source&quot; does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.</pre>
