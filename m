From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsplist, plistcpp: fix build with cmake4
Date: Thu, 23 Oct 2025 21:06:35 +0000
Message-ID: <455004.c3439185102@nixpkgs.nixlore.dev>
In-Reply-To: <455004@nixpkgs.nixlore.dev>
References: <455004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455004#issuecomment-3439185102
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455004`
Commit: [`02c87eac98bba58ae5cebad7821fc530ab482f4e`](https://github.com/NixOS/nixpkgs/commit/02c87eac98bba58ae5cebad7821fc530ab482f4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02c87eac98bba58ae5cebad7821fc530ab482f4e..pull/455004/head))
Merge: [`3a87dfa23b64f031734063d53394acf55bb8374d`](https://github.com/NixOS/nixpkgs/commit/3a87dfa23b64f031734063d53394acf55bb8374d)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18761698074

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- plistcpp
- xib2nib

  :white_check_mark: 1 package built:

- nsplist

---

Error logs: `x86_64-linux`

plistcpp
<pre>unpacking source archive /nix/store/ky77z2kp4kvaa9rlrba8wz0956v0dxv4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/share/doc/Plist -DCMAKE_INSTALL_INFODIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/5blh2xsnqwni2rgm6k68dw9isfc69lxr-plistcpp-0-unstable-2017-04-11
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- plistcpp
- xib2nib

  :white_check_mark: 1 package built:

- nsplist

---

Error logs: `aarch64-linux`

plistcpp
<pre>unpacking source archive /nix/store/ky77z2kp4kvaa9rlrba8wz0956v0dxv4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/share/doc/Plist -DCMAKE_INSTALL_INFODIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/m4m5v61fzkcbdx5acxfp6cbk1vy4wwgr-plistcpp-0-unstable-2017-04-11
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- plistcpp
- xib2nib

  :white_check_mark: 1 package built:

- nsplist

---

Error logs: `x86_64-darwin`

plistcpp
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/ky77z2kp4kvaa9rlrba8wz0956v0dxv4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/share/doc/Plist -DCMAKE_INSTALL_INFODIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/z4f29ic4magmc3qxc4icivqiqnwmw4ma-plistcpp-0-unstable-2017-04-11
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- plistcpp
- xib2nib

  :white_check_mark: 1 package built:

- nsplist

---

Error logs: `aarch64-darwin`

plistcpp
<pre>unpacking source archive /nix/store/ky77z2kp4kvaa9rlrba8wz0956v0dxv4-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/share/doc/Plist -DCMAKE_INSTALL_INFODIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/include -DCMAKE_INSTALL_SBINDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/123vs5q3kiyxk46lzpfkplr2r0mhhcp9-plistcpp-0-unstable-2017-04-11
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
