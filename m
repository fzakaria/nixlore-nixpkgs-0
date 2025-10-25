From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pslib: fix build
Date: Sat, 25 Oct 2025 18:59:11 +0000
Message-ID: <455608.c3447306426@nixpkgs.nixlore.dev>
In-Reply-To: <455608@nixpkgs.nixlore.dev>
References: <455608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455608#issuecomment-3447306426
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455608`
Commit: [`e4e0b934c7709594fa90c9693f4e752c77ac5869`](https://github.com/NixOS/nixpkgs/commit/e4e0b934c7709594fa90c9693f4e752c77ac5869) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e4e0b934c7709594fa90c9693f4e752c77ac5869..pull/455608/head))
Merge: [`77b1e88c74cd2aa2fc2bbdef99f1cd51c4839378`](https://github.com/NixOS/nixpkgs/commit/77b1e88c74cd2aa2fc2bbdef99f1cd51c4839378)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18807122695

---
### `x86_64-linux`

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 3 packages built:

- pslib
- pslib.dev
- pslib.doc

---

Error logs: `x86_64-linux`

gnudatalanguage
<pre>unpacking source archive /nix/store/kgriy9xz4i5gkhxaillrniq01bv9klbp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/share/doc/GDL -DCMAKE_INSTALL_INFODIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/8qj7q5g9pq1k4fg0b6s17ishl4il474b-gnudatalanguage-1.1.1 -DHDF5DIR=/nix/store/346c7sl7pl5c79xrsms54rx04gc4rn8x-hdf5-mpi-1.14.6 -DMPI=ON -DMPIDIR=/nix/store/ra82998n7gj7rk6fcn1b8gqngk92c7sv-mpich-4.3.2
CMake Error at CMakeLists.txt:10 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 3 packages built:

- pslib
- pslib.dev
- pslib.doc

---

Error logs: `aarch64-linux`

gnudatalanguage
<pre>unpacking source archive /nix/store/kgriy9xz4i5gkhxaillrniq01bv9klbp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/share/doc/GDL -DCMAKE_INSTALL_INFODIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/hl19vrjrc54fvmwzp6391252j3ygnhja-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/lyga3g45amxhjhxpw8wg0l0scasl539l-gnudatalanguage-1.1.1 -DHDF5DIR=/nix/store/018pha7zm0j66i18pbabg8r3php64brs-hdf5-mpi-1.14.6 -DMPI=ON -DMPIDIR=/nix/store/9p3197bna4i77d6wgdcb95bccqymdfdq-mpich-4.3.2
CMake Error at CMakeLists.txt:10 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 3 packages built:

- pslib
- pslib.dev
- pslib.doc

---

Error logs: `x86_64-darwin`

gnudatalanguage
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/kgriy9xz4i5gkhxaillrniq01bv9klbp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/share/doc/GDL -DCMAKE_INSTALL_INFODIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/kihcn1ppp1bi8gv7hncwkaalyjx3lzdz-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/0kxg41vxc05b31wq0ccdkdk7hg9i56ai-gnudatalanguage-1.1.1 -DHDF5DIR=/nix/store/r7rlm8vvmz56vxy73fhsv7kb8blx1plp-hdf5-mpi-1.14.6 -DGRIB=OFF -DGLPK=OFF -DMPI=ON -DMPIDIR=/nix/store/yzzyz1zj0ih580iwwq95asl3gnyj34vl-mpich-4.3.2
CMake Error at CMakeLists.txt:10 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gnudatalanguage

  :white_check_mark: 3 packages built:

- pslib
- pslib.dev
- pslib.doc

---

Error logs: `aarch64-darwin`

gnudatalanguage
<pre>unpacking source archive /nix/store/kgriy9xz4i5gkhxaillrniq01bv9klbp-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/share/doc/GDL -DCMAKE_INSTALL_INFODIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/strip -DCMAKE_RANLIB=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/ranlib -DCMAKE_AR=/nix/store/xbi504848gn164lwzv2x2rclwvjxw7w1-clang-wrapper-21.1.2/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/8rnav7f7xsrlfhiqaix13c34lixiram4-gnudatalanguage-1.1.1 -DHDF5DIR=/nix/store/id6rjb40qixsx0z9gck16k228488cj23-hdf5-mpi-1.14.6 -DGRIB=OFF -DGLPK=OFF -DMPI=ON -DMPIDIR=/nix/store/jh85h70lcnn9d4hyy7q4yhkc7bs87y0p-mpich-4.3.2
CMake Error at CMakeLists.txt:10 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
