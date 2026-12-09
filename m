From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.11] ty: 1.1.0 -> 1.3.0
Date: Wed, 09 Dec 2026 15:20:04 +0000
Message-ID: <599803.c7555903758@nixpkgs.nixlore.dev>
In-Reply-To: <599803@nixpkgs.nixlore.dev>
References: <599803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599803#issuecomment-7555903758
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599803`
Commit: `b9e02b74fca6a5b727b19b08e95ce9dcc9cd2ed9`

---
### `aarch64-linux`

  ✅ 2 tests built:

- nixosTests.simple-vm
- nixosTests.simple-container

  ✅ 16 packages built:

- nixos-test-driver
- python313Packages.declinate
- ouster-cli
- python313Packages.rosbags
- python313Packages.ty
- python314Packages.declinate
- python314Packages.ouster-sdk
- python314Packages.rosbags
- python314Packages.ty
- python313Packages.ouster-sdk
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- ty
- vscode-extensions.astral-sh.ty

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- ouster-cli

  ✅ 11 packages built:

- nixos-test-driver
- python313Packages.declinate
- python313Packages.rosbags
- python313Packages.ty
- python314Packages.declinate
- python314Packages.ouster-sdk
- python314Packages.rosbags
- python314Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- python313Packages.ouster-sdk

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
