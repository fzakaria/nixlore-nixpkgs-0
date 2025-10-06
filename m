From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slop: 7.6 -> 7.7
Date: Mon, 06 Oct 2025 22:38:39 +0000
Message-ID: <446251.c3374501266@nixpkgs.nixlore.dev>
In-Reply-To: <446251@nixpkgs.nixlore.dev>
References: <446251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446251#issuecomment-3374501266
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446251`
Commit: `9caf4d051cc1b1fe21e641ca9f35e6343ee06dbb`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- maim
- pb_cli
- rofi-screenshot
- yaxg

  :white_check_mark: 8 packages built:

- capture
- giph
- gscreenshot
- gscreenshot.dist
- recapp
- screenkey
- screenkey.dist
- slop

---

Error logs: `aarch64-linux`

maim
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/bv6v0vjzqzimnfhrswilrnfc8j3yvlrr-maim-c++-17.patch
patching file CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/share/doc/maim -DCMAKE_INSTALL_INFODIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jyi211yxqaw7xsr9mdahbb5jiyrzp7vj-maim-5.8.0
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
