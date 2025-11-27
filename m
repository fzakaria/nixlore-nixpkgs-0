From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_29: fix darwin build
Date: Thu, 27 Nov 2025 21:50:50 +0000
Message-ID: <465362.c3587353736@nixpkgs.nixlore.dev>
In-Reply-To: <465362@nixpkgs.nixlore.dev>
References: <465362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465362#issuecomment-3587353736
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 465362`
Commit: `a1318763c21a8d55115adec427ca74e6b5346fbb`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.temporalio
- python312Packages.temporalio.dist
- python313Packages.temporalio
- python313Packages.temporalio.dist

  :white_check_mark: 31 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- dash-mpd-cli
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- protobuf_29
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.protobuf5
- python312Packages.protobuf5.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.protobuf5
- python313Packages.protobuf5.dist
- shaka-packager

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.temporalio
- python312Packages.temporalio.dist
- python313Packages.temporalio
- python313Packages.temporalio.dist

  :white_check_mark: 31 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- dash-mpd-cli
- interactive-html-bom
- interactive-html-bom.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- protobuf_29
- python312Packages.kicad
- python312Packages.kicadcliwrapper
- python312Packages.kicadcliwrapper.dist
- python312Packages.pcbnewtransition
- python312Packages.pcbnewtransition.dist
- python312Packages.protobuf5
- python312Packages.protobuf5.dist
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper.dist
- python313Packages.pcbnewtransition
- python313Packages.pcbnewtransition.dist
- python313Packages.protobuf5
- python313Packages.protobuf5.dist
- shaka-packager

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.temporalio
- python312Packages.temporalio.dist
- python313Packages.temporalio
- python313Packages.temporalio.dist

  :white_check_mark: 7 packages built:

- dash-mpd-cli
- protobuf_29
- python312Packages.protobuf5
- python312Packages.protobuf5.dist
- python313Packages.protobuf5
- python313Packages.protobuf5.dist
- shaka-packager

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.temporalio
- python312Packages.temporalio.dist
- python313Packages.temporalio
- python313Packages.temporalio.dist

  :white_check_mark: 7 packages built:

- dash-mpd-cli
- protobuf_29
- python312Packages.protobuf5
- python312Packages.protobuf5.dist
- python313Packages.protobuf5
- python313Packages.protobuf5.dist
- shaka-packager

---

Error logs: `x86_64-linux`

python312Packages.temporalio
<pre>102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/build/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 4m 29s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/temporalio-1.19.0-cp310-abi3-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 4 minutes 31 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-linux_x86_64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>

python313Packages.temporalio
<pre>102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/build/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 4m 29s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_x86_64.
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/temporalio-1.19.0-cp310-abi3-linux_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 4 minutes 33 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-linux_x86_64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>

---

Error logs: `aarch64-linux`

python312Packages.temporalio
<pre>    |
102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/build/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 10m 01s
🚉 Overriding platform tag from _PYTHON_HOST_PLATFORM environment variable as linux_aarch64.
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /build/source/dist/temporalio-1.19.0-cp310-abi3-linux_aarch64.whl
Finished maturinBuildHook
buildPhase completed in 10 minutes 5 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-linux_aarch64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>

---

Error logs: `x86_64-darwin`

python312Packages.temporalio
<pre>   --&gt; sdk-core/core/src/worker/workflow/mod.rs:102:1
    |
102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/nix/var/nix/builds/nix-59525-4058398061/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 8m 14s
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /nix/var/nix/builds/nix-59525-4058398061/source/dist/temporalio-1.19.0-cp310-abi3-macosx_14_0_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 10 minutes 33 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-macosx_14_0_x86_64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>

python313Packages.temporalio
<pre>   --&gt; sdk-core/core/src/worker/workflow/mod.rs:102:1
    |
102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/nix/var/nix/builds/nix-70820-1807000747/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 7m 28s
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /nix/var/nix/builds/nix-70820-1807000747/source/dist/temporalio-1.19.0-cp310-abi3-macosx_14_0_x86_64.whl
Finished maturinBuildHook
buildPhase completed in 8 minutes 36 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-macosx_14_0_x86_64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>

---

Error logs: `aarch64-darwin`

python312Packages.temporalio
<pre>   --&gt; sdk-core/core/src/worker/workflow/mod.rs:102:1
    |
102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/nix/var/nix/builds/nix-51402-3414762691/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 6m 40s
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /nix/var/nix/builds/nix-51402-3414762691/source/dist/temporalio-1.19.0-cp310-abi3-macosx_14_0_arm64.whl
Finished maturinBuildHook
buildPhase completed in 8 minutes 29 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-macosx_14_0_arm64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>

python313Packages.temporalio
<pre>   --&gt; sdk-core/core/src/worker/workflow/mod.rs:102:1
    |
102 | pub const LEGACY_QUERY_ID: &amp;str = &quot;legacy_query&quot;;
    | ---^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    | |
    | help: consider restricting its visibility: `pub(crate)`
    |
    = help: or consider exporting it for use by other crates

warning: `temporal-sdk-core` (lib) generated 3 warnings (run `cargo fix --lib -p temporal-sdk-core` to apply 3 suggestions)
   Compiling temporal-sdk-bridge v0.1.0 (/nix/var/nix/builds/nix-65065-1348311134/source/temporalio/bridge)
    Finished `release` profile [optimized] target(s) in 8m 12s
📦 Including files matching &quot;LICENSE&quot;
📦 Built wheel for abi3 Python ≥ 3.10 to /nix/var/nix/builds/nix-65065-1348311134/source/dist/temporalio-1.19.0-cp310-abi3-macosx_14_0_arm64.whl
Finished maturinBuildHook
buildPhase completed in 9 minutes 30 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for temporalio-1.19.0-cp310-abi3-macosx_14_0_arm64.whl
  - nexus-rpc==1.1.0 not satisfied by version 1.2.0</pre>
