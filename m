From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.110 -> 0.0.115
Date: Mon, 30 Nov 2026 21:48:55 +0000
Message-ID: <593841.c7292937025@nixpkgs.nixlore.dev>
In-Reply-To: <593841@nixpkgs.nixlore.dev>
References: <593841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593841#issuecomment-7292937025
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593841`
Commit: `b8d038f212db41e4f16da4f2073418a6972b48fb`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.ouster-sdk
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- python313Packages.declinate
- python314Packages.rosbags
- python314Packages.ty
- python313Packages.rosbags
- python313Packages.ty
- python314Packages.declinate
- nixos-test-driver
- ty
- vscode-extensions.astral-sh.ty
- ouster-cli
- python314Packages.ouster-sdk
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.ouster-sdk
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- nixos-test-driver
- python313Packages.rosbags
- ty
- vscode-extensions.astral-sh.ty
- python313Packages.declinate
- python313Packages.ty
- python314Packages.ty
- python314Packages.declinate
- python314Packages.rosbags
- python314Packages.ouster-sdk
- ouster-cli
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- ouster-cli
- python314Packages.ouster-sdk
- python313Packages.ouster-sdk

  ✅ 9 packages built:

- python314Packages.ty
- nixos-test-driver
- python313Packages.ty
- python313Packages.declinate
- ty
- vscode-extensions.astral-sh.ty
- python314Packages.declinate
- python314Packages.rosbags
- python313Packages.rosbags

---

python313Packages.ouster-sdk
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

---

python313Packages.ouster-sdk
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

---

ouster-cli
<pre>  Duration: 0.09815600000000001 seconds
  First Sensor Time: 1462.55946169 (1970-01-01 00:24:22.559462 UTC)
  Last Sensor Time: 1462.65932674 (1970-01-01 00:24:22.659327 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 0, 0 missing objects in frame sets, 0 missing objects in frames, 0 missing lidar packets, 0 missing lidar columns
Frame Statistics:
  Count: 6
  Packet Count: 152
  Sensors: 2
  Sizes: 1024x128
  First Receive Time: 0.0 (1970-01-01 00:00:00.000000 UTC)
  Last Receive Time: 1729199805.67918 (2024-10-17 21:16:45.679180 UTC)
  Duration: 1729199805.67918 seconds
  First Sensor Time: 991.58736452 (1970-01-01 00:16:31.587365 UTC)
  Last Sensor Time: 1651329893.7948358 (2022-04-30 14:44:53.794836 UTC)
  Objects in Frame Sets: 0
  Objects in Frames: 0
  Incomplete Frames: 1, 0 missing objects in frame sets, 0 missing objects in frames, 40 missing lidar packets, 640 missing lidar columns
Notice: Rerun using `stats -v` for more details about incomplete frames.</pre>

python313Packages.ouster-sdk
<pre>copying src/ouster/sdk/examples/lidar_scan.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/zone_monitor_emulation_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/osf.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/pcap.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/__init__.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/core.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/open3d_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/zone_monitor_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/colormaps.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/cluster_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/reference.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/viz_image_events.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/lidar_frame.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/viz.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
copying src/ouster/sdk/examples/zone_monitor_zone_states_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/examples
creating build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/sensor
copying src/ouster/sdk/sensor/__init__.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/sensor
creating build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/perception
copying src/ouster/sdk/perception/__init__.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/perception
copying src/ouster/sdk/perception/create_config.py -&gt; build/lib.macosx-14.0-arm64-cpython-313/ouster/sdk/perce</pre>
