From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_knightos-{genkfs,_kcc,_kimg,_kpack,_mktiupgrade?= =?utf-8?q?,_patchrom,_scas,_z80e}:_fix=E2=80=A6?=
Date: Tue, 21 Oct 2025 17:35:20 +0000
Message-ID: <454262.c3428145828@nixpkgs.nixlore.dev>
In-Reply-To: <454262@nixpkgs.nixlore.dev>
References: <454262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454262#issuecomment-3428145828
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454262`
Commit: [`7f7d45e2646ec6498c52f8e86b3afaf5c5f05897`](https://github.com/NixOS/nixpkgs/commit/7f7d45e2646ec6498c52f8e86b3afaf5c5f05897) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f7d45e2646ec6498c52f8e86b3afaf5c5f05897..pull/454262/head))
Merge: [`9f6e99e14d950331abf3ddde8ae3dbf2a2d4eee4`](https://github.com/NixOS/nixpkgs/commit/9f6e99e14d950331abf3ddde8ae3dbf2a2d4eee4)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18692215459

---
### `x86_64-linux`

  :x: 1 package failed to build:

- knightos-z80e

  :white_check_mark: 7 packages built:

- knightos-genkfs
- knightos-kcc
- knightos-kimg
- knightos-kpack
- knightos-mktiupgrade
- knightos-patchrom
- knightos-scas

---

Error logs: `x86_64-linux`

knightos-z80e
<pre>unpacking source archive /nix/store/5dx9v1hn3rd06cp2b5bn5bnsd9lfwffq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/share/doc/z80e -DCMAKE_INSTALL_INFODIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/2p2xq3zf8p2pgah1kdmx7jmlhhsy4zhw-z80e-0.5.3 -Denable-sdl=YES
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

- knightos-z80e

  :white_check_mark: 7 packages built:

- knightos-genkfs
- knightos-kcc
- knightos-kimg
- knightos-kpack
- knightos-mktiupgrade
- knightos-patchrom
- knightos-scas

---

Error logs: `aarch64-linux`

knightos-z80e
<pre>unpacking source archive /nix/store/5dx9v1hn3rd06cp2b5bn5bnsd9lfwffq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/share/doc/z80e -DCMAKE_INSTALL_INFODIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/2nbrvmd8qmj2rlrh42z7dka6rg1syl0a-z80e-0.5.3 -Denable-sdl=YES
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- knightos-z80e

  :white_check_mark: 7 packages built:

- knightos-genkfs
- knightos-kcc
- knightos-kimg
- knightos-kpack
- knightos-mktiupgrade
- knightos-patchrom
- knightos-scas

---

Error logs: `x86_64-darwin`

knightos-z80e
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5dx9v1hn3rd06cp2b5bn5bnsd9lfwffq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/share/doc/z80e -DCMAKE_INSTALL_INFODIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/1hvg0x86ns3ay7mp5z5l4j6i0qqqrg5n-z80e-0.5.3 -Denable-sdl=YES
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- knightos-z80e

  :white_check_mark: 7 packages built:

- knightos-genkfs
- knightos-kcc
- knightos-kimg
- knightos-kpack
- knightos-mktiupgrade
- knightos-patchrom
- knightos-scas

---

Error logs: `aarch64-darwin`

knightos-z80e
<pre>unpacking source archive /nix/store/5dx9v1hn3rd06cp2b5bn5bnsd9lfwffq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/share/doc/z80e -DCMAKE_INSTALL_INFODIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/kypvbr9p19j2i0pvy6zcvzf7xlxqamz7-z80e-0.5.3 -Denable-sdl=YES
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
