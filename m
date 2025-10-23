From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.lua: 0.10.26 -> 0.10.28
Date: Thu, 23 Oct 2025 16:46:29 +0000
Message-ID: <454960.c3438052540@nixpkgs.nixlore.dev>
In-Reply-To: <454960@nixpkgs.nixlore.dev>
References: <454960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454960#issuecomment-3438052540
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454960`
Commit: [`9c85cc0401659d8a4d8e0c28d0c8ed268dfc47b8`](https://github.com/NixOS/nixpkgs/commit/9c85cc0401659d8a4d8e0c28d0c8ed268dfc47b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c85cc0401659d8a4d8e0c28d0c8ed268dfc47b8..pull/454960/head))
Merge: [`f9ef8e3bafd4f409936a2ceec01fd3bc5f58018e`](https://github.com/NixOS/nixpkgs/commit/f9ef8e3bafd4f409936a2ceec01fd3bc5f58018e)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/18755374892

---
### `x86_64-linux`

  :x: 1 package failed to build:

- emiluaPlugins.tdlib

  :white_check_mark: 19 packages built:

- emilua (emiluaPlugins.emilua)
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.botan
- emiluaPlugins.qt5
- emiluaPlugins.qt6
- emiluaPlugins.secp256k1
- emiluaPlugins.this-thread
- lua51Packages.lua-resty-core
- lua51Packages.lua-resty-lrucache
- luaPackages.lua-resty-core (lua52Packages.lua-resty-core)
- luaPackages.lua-resty-lrucache (lua52Packages.lua-resty-lrucache)
- lua53Packages.lua-resty-core
- lua53Packages.lua-resty-lrucache
- lua54Packages.lua-resty-core
- lua54Packages.lua-resty-lrucache
- luajitPackages.lua-resty-core
- luajitPackages.lua-resty-lrucache
- luajit_openresty

---

Error logs: `x86_64-linux`

emiluaPlugins.tdlib
<pre>unpacking source archive /nix/store/cl4bx0yw8im36r7zy52qjbd8v1s9bdci-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/share/doc/emilua-tdlib -DCMAKE_INSTALL_INFODIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/sk3g44dvszm1fqshjib37qas91f9mqig-emilua-tdlib-1.0.4
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- emiluaPlugins.tdlib

  :white_check_mark: 19 packages built:

- emilua (emiluaPlugins.emilua)
- emiluaPlugins.beast
- emiluaPlugins.bech32
- emiluaPlugins.botan
- emiluaPlugins.qt5
- emiluaPlugins.qt6
- emiluaPlugins.secp256k1
- emiluaPlugins.this-thread
- lua51Packages.lua-resty-core
- lua51Packages.lua-resty-lrucache
- luaPackages.lua-resty-core (lua52Packages.lua-resty-core)
- luaPackages.lua-resty-lrucache (lua52Packages.lua-resty-lrucache)
- lua53Packages.lua-resty-core
- lua53Packages.lua-resty-lrucache
- lua54Packages.lua-resty-core
- lua54Packages.lua-resty-lrucache
- luajitPackages.lua-resty-core
- luajitPackages.lua-resty-lrucache
- luajit_openresty

---

Error logs: `aarch64-linux`

emiluaPlugins.tdlib
<pre>unpacking source archive /nix/store/cl4bx0yw8im36r7zy52qjbd8v1s9bdci-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/share/doc/emilua-tdlib -DCMAKE_INSTALL_INFODIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fprh2grrg208j422rh141959ljdll1m2-emilua-tdlib-1.0.4
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- lua51Packages.lua-resty-core
- lua51Packages.lua-resty-lrucache
- luaPackages.lua-resty-core (lua52Packages.lua-resty-core)
- luaPackages.lua-resty-lrucache (lua52Packages.lua-resty-lrucache)
- lua53Packages.lua-resty-core
- lua53Packages.lua-resty-lrucache
- lua54Packages.lua-resty-core
- lua54Packages.lua-resty-lrucache
- luajitPackages.lua-resty-core
- luajitPackages.lua-resty-lrucache
- luajit_openresty

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 11 packages built:

- lua51Packages.lua-resty-core
- lua51Packages.lua-resty-lrucache
- luaPackages.lua-resty-core (lua52Packages.lua-resty-core)
- luaPackages.lua-resty-lrucache (lua52Packages.lua-resty-lrucache)
- lua53Packages.lua-resty-core
- lua53Packages.lua-resty-lrucache
- lua54Packages.lua-resty-core
- lua54Packages.lua-resty-lrucache
- luajitPackages.lua-resty-core
- luajitPackages.lua-resty-lrucache
- luajit_openresty
