From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scspell: enable tests, fix license
Date: Mon, 23 Feb 2026 22:03:38 +0000
Message-ID: <478873.c3947578019@nixpkgs.nixlore.dev>
In-Reply-To: <478873@nixpkgs.nixlore.dev>
References: <478873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478873#issuecomment-3947578019
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures should be unrelated to this change.

## `nixpkgs-review` result for [#478873](https://github.com/NixOS/nixpkgs/pull/478873)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 478873`
Commit: [`c2c1bbb9f2eb868c1f6459e6b1659a299479ecd3`](https://github.com/NixOS/nixpkgs/commit/c2c1bbb9f2eb868c1f6459e6b1659a299479ecd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2c1bbb9f2eb868c1f6459e6b1659a299479ecd3..pull/478873/head))
Merge: [`7876ab1d49943f48d6bcaa33a13e420c0cb21507`](https://github.com/NixOS/nixpkgs/commit/7876ab1d49943f48d6bcaa33a13e420c0cb21507)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/22326291717

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 88 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- scspell (python313Packages.scspell)
- scspell.dist (python313Packages.scspell.dist)
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist
- python314Packages.scspell
- python314Packages.scspell.dist

---

Error logs: `x86_64-linux`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 23.13s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 23.74s =========================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 88 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- scspell (python313Packages.scspell)
- scspell.dist (python313Packages.scspell.dist)
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist
- python314Packages.scspell
- python314Packages.scspell.dist

---

Error logs: `aarch64-linux`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 23.06s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 22.93s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 88 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- scspell (python313Packages.scspell)
- scspell.dist (python313Packages.scspell.dist)
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist
- python314Packages.scspell
- python314Packages.scspell.dist

---

Error logs: `aarch64-darwin`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///nix/build/nix-4394-688737963/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-4394-688737963/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-4394-688737963/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/nix/build/nix-4394-688737963/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///nix/build/nix-4394-688737963/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///nix/build/nix-4394-688737963/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/nix/build/nix-4394-688737963/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/nix/build/nix-4394-688737963/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/nix/build/nix-4394-688737963/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/nix/build/nix-4394-688737963/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 27.97s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///nix/build/nix-4394-688737984/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-4394-688737984/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-4394-688737984/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/nix/build/nix-4394-688737984/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///nix/build/nix-4394-688737984/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///nix/build/nix-4394-688737984/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/nix/build/nix-4394-688737984/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/nix/build/nix-4394-688737984/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/nix/build/nix-4394-688737984/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/nix/build/nix-4394-688737984/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 25.72s =========================</pre>
