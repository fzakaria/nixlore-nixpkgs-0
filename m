From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.110 -> 0.0.115
Date: Thu, 26 Nov 2026 23:36:48 +0000
Message-ID: <593841.c7205694491@nixpkgs.nixlore.dev>
In-Reply-To: <593841@nixpkgs.nixlore.dev>
References: <593841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593841#issuecomment-7205694491
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593841`
Commit: `147f128f8b1dc8b230581feeec341681818438a1`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.ouster-sdk
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- nixos-test-driver
- python314Packages.rosbags
- python314Packages.ty
- python314Packages.declinate
- python313Packages.ty
- python313Packages.declinate
- python313Packages.rosbags
- ty
- vscode-extensions.astral-sh.ty
- ouster-cli
- python314Packages.ouster-sdk
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.ouster-sdk
- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- nixos-test-driver
- python314Packages.ty
- python314Packages.declinate
- python314Packages.rosbags
- python313Packages.ty
- ty
- python313Packages.declinate
- python313Packages.rosbags
- vscode-extensions.astral-sh.ty
- ouster-cli
- python314Packages.ouster-sdk
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.ouster-sdk

  ✅ 9 packages built:

- ty
- python314Packages.ty
- python314Packages.declinate
- vscode-extensions.astral-sh.ty
- python313Packages.ty
- python313Packages.declinate
- python313Packages.rosbags
- python314Packages.rosbags
- nixos-test-driver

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

Error logs: `aarch64-darwin`

python314Packages.ouster-sdk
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

ouster-cli
<pre>copying src/ouster/sdk/examples/zone_monitor_emulation_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/osf.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/pcap.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/__init__.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/core.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/open3d_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/zone_monitor_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/colormaps.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/cluster_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/reference.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/viz_image_events.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/lidar_frame.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/viz.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
copying src/ouster/sdk/examples/zone_monitor_zone_states_example.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/examples
creating build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/sensor
copying src/ouster/sdk/sensor/__init__.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/sensor
creating build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/perception
copying src/ouster/sdk/perception/__init__.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/perception
copying src/ouster/sdk/perception/create_config.py -&gt; build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/perception
creating build/lib.macosx-14.0-arm64-cpython-314/ouster/sdk/bag</pre>

python313Packages.ouster-sdk
<pre>allow_reuse = True

    def _reserve_socket(allow_reuse: bool) -&gt; socket.socket:
        &quot;&quot;&quot;Create a UDP socket bound to localhost, optionally allowing reuse.&quot;&quot;&quot;
        sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
        if allow_reuse:
            sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
            if hasattr(socket, &quot;SO_REUSEPORT&quot;):
                try:
                    sock.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
                except OSError:
                    pass
&gt;       sock.bind((&quot;127.0.0.1&quot;, 0))
E       PermissionError: [Errno 1] Operation not permitted

tests/test_core.py:36: PermissionError
_______________________ test_sensor_port_in_use_no_reuse _______________________

default_meta = &lt;ouster.sdk.client.SensorInfo OS-1-64 0 UNKNOWN 1024x10&gt;
</pre>
