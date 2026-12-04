From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [26.11] ty: 0.0.99 -> 1.1.0
Date: Fri, 04 Dec 2026 16:34:29 +0000
Message-ID: <597478.c7417630934@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478#issuecomment-7417630934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597478`
Commit: `b9a0eb0dc49bd89736b90e10f543a02d60edfaa8`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 2 packages failed to build:

- nixosTests.simple-container
- python313Packages.ouster-sdk

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 15 packages built:

- python313Packages.rosbags
- python313Packages.declinate
- python313Packages.ty
- nixos-test-driver
- python314Packages.ty
- python314Packages.rosbags
- python314Packages.declinate
- ouster-cli
- vscode-extensions.astral-sh.ty
- ty
- python314Packages.ouster-sdk
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 16 packages built:

- nixos-test-driver
- python314Packages.ty
- python314Packages.declinate
- ty
- python314Packages.rosbags
- python313Packages.ty
- python313Packages.declinate
- vscode-extensions.astral-sh.ty
- python313Packages.rosbags
- python314Packages.ouster-sdk
- ouster-cli
- python313Packages.ouster-sdk
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ❌ 3 packages failed to build:

- ouster-cli
- python314Packages.ouster-sdk
- python313Packages.ouster-sdk

  ✅ 9 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- python314Packages.declinate
- vscode-extensions.astral-sh.ty
- python313Packages.declinate
- python314Packages.rosbags
- python313Packages.rosbags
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
