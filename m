From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsolv: 0.7.36 -> 0.7.37
Date: Thu, 21 May 2026 17:39:06 +0000
Message-ID: <522674.c4510925698@nixpkgs.nixlore.dev>
In-Reply-To: <522674@nixpkgs.nixlore.dev>
References: <522674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522674#issuecomment-4510925698
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522674](https://github.com/NixOS/nixpkgs/pull/522674)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522674`
Commit: [`eef4f285d2675899e1be0079149225ab38b7af07`](https://github.com/NixOS/nixpkgs/commit/eef4f285d2675899e1be0079149225ab38b7af07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eef4f285d2675899e1be0079149225ab38b7af07..pull/522674/head))
Merge: [`427afad99e46bb2d41bc078f25e6252ee6a77eb1`](https://github.com/NixOS/nixpkgs/commit/427afad99e46bb2d41bc078f25e6252ee6a77eb1)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26232693701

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

  :white_check_mark: 29 packages built:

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
In file included from /nix/store/js9am9k26yhv887r63ka93d8xaxk0if3-python3.13-pybind11-3.0.4/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/js9am9k26yhv887r63ka93d8xaxk0if3-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/js9am9k26yhv887r63ka93d8xaxk0if3-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/js9am9k26yhv887r63ka93d8xaxk0if3-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.libmambapy
<pre>/build/source/libmambapy/bindings/specs.cpp:348:48: note: there are 19 candidates
In file included from /nix/store/c466yb2lm50fm9aiz0msp9yffs6abg36-python3.14-pybind11-3.0.4/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/c466yb2lm50fm9aiz0msp9yffs6abg36-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/c466yb2lm50fm9aiz0msp9yffs6abg36-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/c466yb2lm50fm9aiz0msp9yffs6abg36-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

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

  :white_check_mark: 29 packages built:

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
In file included from /nix/store/nmzb8i608l376kamkyriv09fgq2cr2rz-python3.13-pybind11-3.0.4/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/nmzb8i608l376kamkyriv09fgq2cr2rz-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/nmzb8i608l376kamkyriv09fgq2cr2rz-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/nmzb8i608l376kamkyriv09fgq2cr2rz-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.libmambapy
<pre>/build/source/libmambapy/bindings/specs.cpp:348:48: note: there are 19 candidates
In file included from /nix/store/m17zv6nf2w9v6grzgsx7x7qb6227nc0q-python3.14-pybind11-3.0.4/include/pybind11/operators.h:12,
                 from /build/source/libmambapy/bindings/specs.cpp:7:
/nix/store/m17zv6nf2w9v6grzgsx7x7qb6227nc0q-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate 1: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) &amp;&amp;, const Extra&amp; ...) [with Return = std::__cxx11::basic_string&lt;char&gt;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/m17zv6nf2w9v6grzgsx7x7qb6227nc0q-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate 2: ‘pybind11::cpp_function::cpp_function(Return (Class::*)(Arg ...) const &amp;, const Extra&amp; ...) [with Return = const std::__cxx11::basic_string&lt;char&gt;&amp;; Class = mamba::specs::UnresolvedChannel; Arg = {}; Extra = {}]’
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^~~~~~~~~~~~
/nix/store/m17zv6nf2w9v6grzgsx7x7qb6227nc0q-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:2590:65: note: initializing argument 2 of ‘pybind11::class_&lt;type_, options&gt;&amp; pybind11::class_&lt;type_, options&gt;::def_property_readonly(const char*, const pybind11::cpp_function&amp;, const Extra&amp; ...) [with Extra = {}; type_ = mamba::specs::UnresolvedChannel; options = {}]’
 2590 |     def_property_readonly(const char *name, const cpp_function &amp;fget, const Extra &amp;...extra) {
      |                                             ~~~~~~~~~~~~~~~~~~~~^~~~

[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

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

  :white_check_mark: 5 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba

---

Error logs: `x86_64-darwin`

python313Packages.libmambapy
<pre>      |     ^
/nix/build/nix-5590-85528210/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/falnpbfdwg211ysibglca95wld709zk9-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/falnpbfdwg211ysibglca95wld709zk9-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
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
/nix/build/nix-5590-85528211/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/023a2xjv3237x5zqm5zam7cxsjmsg44p-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/023a2xjv3237x5zqm5zam7cxsjmsg44p-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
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

  :white_check_mark: 5 packages built:

- fido2-manage
- libmamba
- libsolv
- mamba-cpp
- micromamba

---

Error logs: `aarch64-darwin`

python313Packages.libmambapy
<pre>      |     ^
/nix/build/nix-5411-2688215515/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/xgfrhmxxjxgpmq1qn6qlhbymzn6a5hs4-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/xgfrhmxxjxgpmq1qn6qlhbymzn6a5hs4-python3.13-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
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
/nix/build/nix-5411-2688215513/source/libmambapy/bindings/specs.cpp:349:56: error: conversion from &#x27;&lt;overloaded function type&gt;&#x27; to &#x27;const cpp_function&#x27; is ambiguous
  349 |             .def_property_readonly(&quot;platform_filters&quot;, &amp;UnresolvedChannel::platform_filters);
      |                                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/q8xmgvmns2kaqh5alq16dfyzgwqx79ac-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:365:5: note: candidate constructor [with Return = const mamba::util::flat_set&lt;std::string&gt; &amp;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  365 |     cpp_function(Return (Class::*f)(Arg...) const &amp;, const Extra &amp;...extra) {
      |     ^
/nix/store/q8xmgvmns2kaqh5alq16dfyzgwqx79ac-python3.14-pybind11-3.0.4/include/pybind11/pybind11.h:375:5: note: candidate constructor [with Return = mamba::util::flat_set&lt;std::string&gt;, Class = mamba::specs::UnresolvedChannel, Arg = &lt;&gt;, Extra = &lt;&gt;]
  375 |     cpp_function(Return (Class::*f)(Arg...) &amp;&amp;, const Extra &amp;...extra) {
      |     ^
2 errors generated.

[4/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver_libsolv.cpp.o
[5/7] Building CXX object CMakeFiles/bindings.dir/bindings/solver.cpp.o
[6/7] Building CXX object CMakeFiles/bindings.dir/bindings/legacy.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
