From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf5: 5.2.18.0 -> 5.4.1.0
Date: Wed, 13 May 2026 07:57:04 +0000
Message-ID: <510848.c4438674079@nixpkgs.nixlore.dev>
In-Reply-To: <510848@nixpkgs.nixlore.dev>
References: <510848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510848#issuecomment-4438674079
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510848`
Commit: [`ce0681e47b5acd307234e3fc539b9fd0dcd99bda`](https://github.com/NixOS/nixpkgs/commit/ce0681e47b5acd307234e3fc539b9fd0dcd99bda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce0681e47b5acd307234e3fc539b9fd0dcd99bda..pull/510848/head))
Merge: [`3e655957c3177bb7488d0a960cb307e86b29b98a`](https://github.com/NixOS/nixpkgs/commit/3e655957c3177bb7488d0a960cb307e86b29b98a)

Logs: https://github.com/katexochen/nixpkgs-review-gha/actions/runs/25784469796

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.conda.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

  :white_check_mark: 30 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libpkgmanifest
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

---

Error logs: `x86_64-linux`

python313Packages.libmambapy
<pre>/build/source/libmambapy/bindings/specs.cpp:348:48: note: there are 19 candidates
In file included from /nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/aywmcb0lm1m49chkhln6q9n9h8x6lmi4-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.libmambapy
<pre>In file included from /nix/store/7aiswqmmb88lggbbgr7zmai5mm4j0gwz-python3.14-pybind11-3.0.3/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/7aiswqmmb88lggbbgr7zmai5mm4j0gwz-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/7aiswqmmb88lggbbgr7zmai5mm4j0gwz-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/7aiswqmmb88lggbbgr7zmai5mm4j0gwz-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[4/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver_libsolv.cpp.o
[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.conda.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

  :white_check_mark: 30 packages built:

- dnf-plugins-core (python313Packages.dnf-plugins-core)
- dnf-plugins-core.man (python313Packages.dnf-plugins-core.man)
- dnf4
- dnf4.man
- dnf4.py
- dnf5
- dnf5.man
- libdnf
- libdnf.dev
- libdnf.py (python313Packages.libdnf, python313Packages.libdnf.dev, python313Packages.libdnf.py)
- libmamba
- libpkgmanifest
- libsolv
- mamba-cpp
- microdnf
- micromamba
- python313Packages.dnf4
- python313Packages.dnf4.man
- python313Packages.dnf4.py
- python314Packages.dnf-plugins-core
- python314Packages.dnf-plugins-core.man
- python314Packages.dnf4
- python314Packages.dnf4.man
- python314Packages.dnf4.py
- python314Packages.libdnf (python314Packages.libdnf.dev, python314Packages.libdnf.py)
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- tdnf

---

Error logs: `aarch64-linux`

python313Packages.libmambapy
<pre>/build/source/libmambapy/bindings/specs.cpp:348:48: note: there are 19 candidates
In file included from /nix/store/mqp8pr49022808rv6svqwlvpk46c4aym-python3.13-pybind11-3.0.3/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/mqp8pr49022808rv6svqwlvpk46c4aym-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/mqp8pr49022808rv6svqwlvpk46c4aym-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/mqp8pr49022808rv6svqwlvpk46c4aym-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.libmambapy
<pre>/build/source/libmambapy/bindings/specs.cpp:348:48: note: there are 19 candidates
In file included from /nix/store/a6m0ivpm1lk743mpgcilnxjn3caph85j-python3.14-pybind11-3.0.3/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/a6m0ivpm1lk743mpgcilnxjn3caph85j-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/a6m0ivpm1lk743mpgcilnxjn3caph85j-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/a6m0ivpm1lk743mpgcilnxjn3caph85j-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 13 packages failed to build:

- libpkgmanifest
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.conda.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

  :white_check_mark: 5 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba

---

Error logs: `x86_64-darwin`

libpkgmanifest
<pre>[  2%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/repository.cpp.o
[  3%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/repositories.cpp.o
[  5%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/version.cpp.o
[  6%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o
In file included from /nix/build/nix-4564-2890929388/source/src/api/common/repositories.cpp:1:
/nix/build/nix-4564-2890929388/source/src/api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:93: src/CMakeFiles/libpkgmanifest.dir/api/common/repositories.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/build/nix-4564-2890929388/source/src/api/input/input.cpp:1:
In file included from /nix/build/nix-4564-2890929388/source/src/api/input/input_impl.hpp:9:
/nix/build/nix-4564-2890929388/source/src/./api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:135: src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:217: src/CMakeFiles/libpkgmanifest.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python313Packages.libmambapy
<pre>      |     ^
/nix/build/nix-4564-2890929394/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/w022kdb1mnmbarblps78706kzbd0ndhy-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/w022kdb1mnmbarblps78706kzbd0ndhy-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^
2 errors generated.

[4/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver_libsolv.cpp.o
[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.libmambapy
<pre>      |     ^
/nix/build/nix-4564-2890929395/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/z6lw08mn809a9a69arr5m32z228yi223-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/z6lw08mn809a9a69arr5m32z228yi223-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^
2 errors generated.

[4/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver_libsolv.cpp.o
[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 13 packages failed to build:

- libpkgmanifest
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.conda-libmamba-solver.dist
- python313Packages.conda.dist
- python313Packages.libmambapy
- python313Packages.libmambapy.dist
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver.dist
- python314Packages.conda.dist
- python314Packages.libmambapy
- python314Packages.libmambapy.dist

  :white_check_mark: 5 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba

---

Error logs: `aarch64-darwin`

libpkgmanifest
<pre>[  2%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/exception.cpp.o
[  3%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/repository.cpp.o
[  5%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/common/version.cpp.o
[  6%] Building CXX object src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o
In file included from /nix/build/nix-23342-3012849024/source/src/api/common/repositories.cpp:1:
/nix/build/nix-23342-3012849024/source/src/api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:93: src/CMakeFiles/libpkgmanifest.dir/api/common/repositories.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
In file included from /nix/build/nix-23342-3012849024/source/src/api/input/input.cpp:1:
In file included from /nix/build/nix-23342-3012849024/source/src/api/input/input_impl.hpp:9:
/nix/build/nix-23342-3012849024/source/src/./api/common/repositories_impl.hpp:37:20: error: private field &#x27;repositories&#x27; is not used [-Werror,-Wunused-private-field]
   37 |     Repositories * repositories;
      |                    ^
1 error generated.
make[2]: *** [src/CMakeFiles/libpkgmanifest.dir/build.make:135: src/CMakeFiles/libpkgmanifest.dir/api/input/input.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:217: src/CMakeFiles/libpkgmanifest.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python313Packages.libmambapy
<pre>      |     ^
/nix/build/nix-23342-3012849030/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/vv4zw4cc2crpnbsgfpm8d10srbmpr0zz-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/vv4zw4cc2crpnbsgfpm8d10srbmpr0zz-python3.13-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^
2 errors generated.

[4/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver_libsolv.cpp.o
[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.libmambapy
<pre>      |     ^
/nix/build/nix-23342-3012849028/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/rab2bmwqpgjb8362mbb7xdmp34xp7mnr-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/rab2bmwqpgjb8362mbb7xdmp34xp7mnr-python3.14-pybind11-3.0.3/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^
2 errors generated.

[4/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver_libsolv.cpp.o
[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
