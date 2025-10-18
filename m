From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scalp: fix build
Date: Sat, 18 Oct 2025 19:10:28 +0000
Message-ID: <453184.c3418748878@nixpkgs.nixlore.dev>
In-Reply-To: <453184@nixpkgs.nixlore.dev>
References: <453184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453184#issuecomment-3418748878
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453184`
Commit: [`ffe15944c924482d6de70380b4be200b4136214f`](https://github.com/NixOS/nixpkgs/commit/ffe15944c924482d6de70380b4be200b4136214f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffe15944c924482d6de70380b4be200b4136214f..pull/453184/head))
Merge: [`f1c6709cd539418aa4d29cb588027cb59cd367b8`](https://github.com/NixOS/nixpkgs/commit/f1c6709cd539418aa4d29cb588027cb59cd367b8)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18619616840

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- flopoco
- pagsuite

  :white_check_mark: 1 package built:

- scalp

---

Error logs: `x86_64-linux`

flopoco
<pre>-- Check for working C compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Trying to build FloPoCo on Linux, compiler is /nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/gcc
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

pagsuite
<pre>Hunk #3 succeeded at 509 (offset -5 lines).
Hunk #4 succeeded at 554 (offset -6 lines).
Hunk #5 succeeded at 608 (offset -6 lines).
Hunk #6 succeeded at 623 (offset -6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/share/doc/pagsuite -DCMAKE_INSTALL_INFODIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/include -DCMAKE_INSTALL_SBINDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/7gv7yycfxk42m8cpv819r4qp3nyynzp5-pagsuite-1.80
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

- flopoco
- pagsuite

  :white_check_mark: 1 package built:

- scalp

---

Error logs: `aarch64-linux`

flopoco
<pre>-- Check for working C compiler: /nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Trying to build FloPoCo on Linux, compiler is /nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/gcc
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

pagsuite
<pre>Hunk #3 succeeded at 509 (offset -5 lines).
Hunk #4 succeeded at 554 (offset -6 lines).
Hunk #5 succeeded at 608 (offset -6 lines).
Hunk #6 succeeded at 623 (offset -6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/share/doc/pagsuite -DCMAKE_INSTALL_INFODIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/include -DCMAKE_INSTALL_SBINDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/45f26cfa26rk1r2mwcss7hq563hazcrr-pagsuite-1.80
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- flopoco
- pagsuite
- shogun
- shogun.dev
- shogun.doc

  :white_check_mark: 2 packages built:

- lp_solve
- scalp

---

Error logs: `x86_64-darwin`

flopoco
<pre>-- Check for working C compiler: /nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Trying to build FloPoCo on Darwin, compiler is /nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/clang
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

pagsuite
<pre>Hunk #1 succeeded at 426 (offset -5 lines).
Hunk #2 succeeded at 469 (offset -5 lines).
Hunk #3 succeeded at 509 (offset -5 lines).
Hunk #4 succeeded at 554 (offset -6 lines).
Hunk #5 succeeded at 608 (offset -6 lines).
Hunk #6 succeeded at 623 (offset -6 lines).
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/share/doc/pagsuite -DCMAKE_INSTALL_INFODIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/include -DCMAKE_INSTALL_SBINDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/ccv5nh6psa3ppigr0grs5rxjbzmmxwz1-pagsuite-1.80
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

shogun
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/lm587kamzj0dkk3118i5gncn2jwl4rab-clang-wrapper-21.1.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:28 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- flopoco
- pagsuite
- shogun
- shogun.dev
- shogun.doc

  :white_check_mark: 2 packages built:

- lp_solve
- scalp

---

Error logs: `aarch64-darwin`

flopoco
<pre>-- Check for working C compiler: /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
Trying to build FloPoCo on Darwin, compiler is /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang
CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

pagsuite
<pre>Hunk #3 succeeded at 509 (offset -5 lines).
Hunk #4 succeeded at 554 (offset -6 lines).
Hunk #5 succeeded at 608 (offset -6 lines).
Hunk #6 succeeded at 623 (offset -6 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/share/doc/pagsuite -DCMAKE_INSTALL_INFODIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/include -DCMAKE_INSTALL_SBINDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/strip -DCMAKE_RANLIB=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ranlib -DCMAKE_AR=/nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/94wvfnp8px564948chja9as3jwwmxpk8-pagsuite-1.80
CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

shogun
<pre>-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/l58v977vq4qy58m1bw60bzrpkywizz2b-clang-wrapper-21.1.1/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Error at CMakeLists.txt:28 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>
