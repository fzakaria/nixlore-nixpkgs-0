From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.99 -> 0.0.107
Date: Fri, 20 Nov 2026 12:25:41 +0000
Message-ID: <590785.c7039495657@nixpkgs.nixlore.dev>
In-Reply-To: <590785@nixpkgs.nixlore.dev>
References: <590785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590785#issuecomment-7039495657
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 590785`
Commit: `3aa2240d8d042d90a83366e2c26d620fdf01bc11`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- nixos-test-driver
- python313Packages.ouster-sdk
- nixosTests.simple-container
- tests.testers.nixosTest-example
- nixosTests.simple-vm
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

  ✅ 10 packages built:

- python313Packages.declinate
- python314Packages.declinate
- python313Packages.ty
- python313Packages.rosbags
- vscode-extensions.astral-sh.ty
- python314Packages.ty
- python314Packages.rosbags
- ty
- ouster-cli
- python314Packages.ouster-sdk

---
### `aarch64-linux`

  ❌ 8 packages failed to build:

- nixos-test-driver
- python313Packages.ouster-sdk
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- nixosTests.simple-vm
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- nixosTests.simple-container
- tests.testers.lycheeLinkCheck.network

  ✅ 10 packages built:

- ty
- python314Packages.ty
- vscode-extensions.astral-sh.ty
- python314Packages.declinate
- python314Packages.rosbags
- python313Packages.ty
- python313Packages.declinate
- python313Packages.rosbags
- python314Packages.ouster-sdk
- ouster-cli

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- ouster-cli
- python314Packages.ouster-sdk
- python313Packages.ouster-sdk
- nixos-test-driver

  ✅ 8 packages built:

- python314Packages.ty
- ty
- python313Packages.declinate
- python314Packages.declinate
- python314Packages.rosbags
- vscode-extensions.astral-sh.ty
- python313Packages.ty
- python313Packages.rosbags

---

nixos-test-driver
<pre>Checking ------------------------------------------------------------ 9/14 files
Checking ----------------------------------------------------------- 10/14 files
Checking ----------------------------------------------------------- 11/14 files
Checking ----------------------------------------------------------- 12/14 files
Checking ----------------------------------------------------------- 13/14 files
Checking ----------------------------------------------------------- 14/14 files
warning[renamed-rule-in-ignore-comment]: Rule `unresolved-attribute` has been renamed to `missing-attribute`
  --&gt; test_driver/polling_condition.py:80:69
   |
80 |                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
   |                                                                     ^^^^^^^^^^^^^^^^^^^^
help: Replace `unresolved-attribute` with `missing-attribute`
   |
79 |             else:
   -                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
80 +                 self.description = condition.__name__  # ty: ignore[missing-attribute]
81 |         else:
   |

Found 1 diagnostic</pre>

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

nixos-test-driver
<pre>test_driver/machine/__init__.py .........                                [ 87%]
test_driver/machine/qmp.py .                                             [ 93%]
test_driver/polling_condition.py .                                       [100%]

============================== 16 passed in 0.70s ==============================
## run ty
warning[renamed-rule-in-ignore-comment]: Rule `unresolved-attribute` has been renamed to `missing-attribute`
  --&gt; test_driver/polling_condition.py:80:69
   |
80 |                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
   |                                                                     ^^^^^^^^^^^^^^^^^^^^
help: Replace `unresolved-attribute` with `missing-attribute`
   |
79 |             else:
   -                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
80 +                 self.description = condition.__name__  # ty: ignore[missing-attribute]
81 |         else:
   |

Found 1 diagnostic</pre>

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

nixos-test-driver
<pre>test_driver/machine/__init__.py .........                                [ 87%]
test_driver/machine/qmp.py .                                             [ 93%]
test_driver/polling_condition.py .                                       [100%]

============================== 16 passed in 0.26s ==============================
## run ty
warning[renamed-rule-in-ignore-comment]: Rule `unresolved-attribute` has been renamed to `missing-attribute`
  --&gt; test_driver/polling_condition.py:80:69
   |
80 |                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
   |                                                                     ^^^^^^^^^^^^^^^^^^^^
help: Replace `unresolved-attribute` with `missing-attribute`
   |
79 |             else:
   -                 self.description = condition.__name__  # ty: ignore[unresolved-attribute]
80 +                 self.description = condition.__name__  # ty: ignore[missing-attribute]
81 |         else:
   |

Found 1 diagnostic</pre>
