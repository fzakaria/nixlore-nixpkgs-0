From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-protobuf: 6.32.1.20251105 -> 6.32.1.20251210
Date: Mon, 19 Jan 2026 19:36:28 +0000
Message-ID: <470433.c3769833817@nixpkgs.nixlore.dev>
In-Reply-To: <470433@nixpkgs.nixlore.dev>
References: <470433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470433#issuecomment-3769833817
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470433`
Commit: `ac3caf6bd74c234579770e4e60af62f5940b802a`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.ortools (python314Packages.ortools.python)
- python314Packages.temporalio
- python314Packages.temporalio.dist

  :white_check_mark: 94 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- home-assistant
- home-assistant-custom-components.dreo
- home-assistant-custom-components.elegoo_printer
- home-assistant-custom-components.frigate
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- home-assistant-custom-components.thewatchman
- home-assistant-custom-components.yandex-station
- home-assistant.dist
- mypy-protobuf (python313Packages.mypy-protobuf)
- mypy-protobuf.dist (python313Packages.mypy-protobuf.dist)
- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python-matter-server
- python-matter-server.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.home-assistant-chip-clusters
- python313Packages.home-assistant-chip-clusters.dist
- python313Packages.home-assistant-chip-core
- python313Packages.home-assistant-chip-core.dist
- python313Packages.home-assistant-chip-wheels
- python313Packages.homeassistant-stubs
- python313Packages.homeassistant-stubs.dist
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist
- python313Packages.python-matter-server
- python313Packages.python-matter-server.dist
- python313Packages.temporalio
- python313Packages.temporalio.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.types-protobuf
- python313Packages.types-protobuf.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.home-assistant-chip-clusters
- python314Packages.home-assistant-chip-clusters.dist
- python314Packages.home-assistant-chip-core
- python314Packages.home-assistant-chip-core.dist
- python314Packages.home-assistant-chip-wheels
- python314Packages.kicad-python
- python314Packages.kicad-python.dist
- python314Packages.mypy-protobuf
- python314Packages.mypy-protobuf.dist
- python314Packages.protoletariat
- python314Packages.protoletariat.dist
- python314Packages.python-matter-server
- python314Packages.python-matter-server.dist
- python314Packages.types-protobuf
- python314Packages.types-protobuf.dist
- tests.home-assistant-component-tests.alexa
- tests.home-assistant-component-tests.august
- tests.home-assistant-component-tests.automation
- tests.home-assistant-component-tests.cast
- tests.home-assistant-component-tests.cloud
- tests.home-assistant-component-tests.default_config
- tests.home-assistant-component-tests.google_assistant
- tests.home-assistant-component-tests.http
- tests.home-assistant-component-tests.loqed
- tests.home-assistant-component-tests.matter
- tests.home-assistant-component-tests.miele
- tests.home-assistant-component-tests.mobile_app
- tests.home-assistant-component-tests.netatmo
- tests.home-assistant-component-tests.onedrive
- tests.home-assistant-component-tests.overseerr
- tests.home-assistant-component-tests.owntracks
- tests.home-assistant-component-tests.plaato
- tests.home-assistant-component-tests.rachio
- tests.home-assistant-component-tests.recovery_mode
- tests.home-assistant-component-tests.script
- tests.home-assistant-component-tests.toon
- tests.home-assistant-component-tests.withings
- tests.home-assistant-component-tests.yale
- tests.home-assistant-component-tests.yolink

---

Error logs: `x86_64-linux`

python314Packages.temporalio
<pre>   Compiling ringbuf v0.4.8
   Compiling pid v4.0.0
   Compiling enum_dispatch v0.3.13
   Compiling lru v0.16.0
   Compiling sysinfo v0.37.0
   Compiling siphasher v1.0.1
   Compiling pyo3-async-runtimes v0.25.0
   Compiling pythonize v0.25.0
   Compiling zstd v0.13.3
   Compiling zip v4.6.1
   Compiling temporalio-client v0.1.0 (/build/source/temporalio/bridge/sdk-core/crates/client)
   Compiling temporalio-sdk-core v0.1.0 (/build/source/temporalio/bridge/sdk-core/crates/sdk-core)
   Compiling temporal-sdk-bridge v0.1.0 (/build/source/temporalio/bridge)
error: could not compile `temporal-sdk-bridge` (lib)

Caused by:
  process didn&#x27;t exit successfully: `rustc --crate-name temporal_sdk_bridge --edition=2021 src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type cdylib --emit=dep-info,link -C opt-level=3 -C lto --check-cfg &#x27;cfg(docsrs,test)&#x27; --check-cfg &#x27;cfg(feature, values())&#x27; -C metadata=73138b9df356029f --out-dir /build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps --target x86_64-unknown-linux-gnu -C linker=/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc -C strip=debuginfo -L dependency=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps -L dependency=/build/source/temporalio/bridge/target/release/deps --extern anyhow=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libanyhow-169465aedc9a8c62.rlib --extern async_trait=/build/source/temporalio/bridge/target/release/deps/libasync_trait-f900d8645968b029.so --extern futures=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libfutures-e3b63775c16113d3.rlib --extern prost=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libprost-5e30de9f09be209c.rlib --extern pyo3=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libpyo3-fa5fe9bb5aaeb259.rlib --extern pyo3_async_runtimes=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libpyo3_async_runtimes-b1e947a1f2dba57c.rlib --extern pythonize=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libpythonize-a402049cca830d0f.rlib --extern temporalio_client=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtemporalio_client-431a811c14f8cca7.rlib --extern temporalio_common=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtemporalio_common-6c88be33d2526fbb.rlib --extern temporalio_sdk_core=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtemporalio_sdk_core-607a2ae8d9f94a25.rlib --extern tokio=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtokio-92ac4b3b691aec83.rlib --extern tokio_stream=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtokio_stream-2f855eda3ea1449c.rlib --extern tonic=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtonic-f054198be5672e7a.rlib --extern tracing=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/libtracing-06644ccb4024dff2.rlib --extern url=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/deps/liburl-d8f3bec534276061.rlib -C strip=symbols -Cforce-frame-pointers=yes -L native=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/build/ring-6e2f223b5ff29bd7/out -L native=/build/source/temporalio/bridge/target/x86_64-unknown-linux-gnu/release/build/zstd-sys-cb4519496440a796/out` (signal: 9, SIGKILL: kill)
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;8&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/temporalio/bridge/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
