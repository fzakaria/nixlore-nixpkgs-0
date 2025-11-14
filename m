From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move cmake into nativeBuildInputs
Date: Fri, 14 Nov 2025 22:06:37 +0000
Message-ID: <461718.c3534833472@nixpkgs.nixlore.dev>
In-Reply-To: <461718@nixpkgs.nixlore.dev>
References: <461718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461718#issuecomment-3534833472
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461718`
Commit: `dfa5556f24c625c2e7dc0a19bc31fe15a77f4ef5`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dune3d

  :white_check_mark: 4 packages built:

- dynein
- enzyme
- mission-center
- papilo

---

Error logs: `x86_64-linux`

dune3d
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ds8agvn95q9hgq39kimwmgm2cd60dc33-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/share/doc/dune3d -DCMAKE_INSTALL_INFODIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0/lib -DCMAKE_STRIP=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/5p2dqjgwgl6wi5yak5wfa21rmz29iv5k-dune3d-1.3.0
CMake Warning:
  Ignoring extra path from command line:

   &quot;..&quot;

CMake Error: The source directory &quot;/build/source&quot; does not appear to contain CMakeLists.txt.
Specify --help for usage, or press the help button on the CMake GUI.</pre>
