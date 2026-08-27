From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: notesnook
Date: Thu, 27 Aug 2026 00:40:34 +0000
Message-ID: <556870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556870
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

nix build 'nixpkgs/4d171b2affdba9464c77e9e408b2c35520fb56f4#notesnook'

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342425593/step/2/log

### Relevant log output

```console
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}

7-Zip (z) 26.02 (arm64) : Copyright (c) 1999-2026 Igor Pavlov : 2026-06-25
 64-bit arm_v:8-A locale=en_US.UTF-8 Threads:20 OPEN_MAX:1048576, ASM

Scanning the drive for archives:
1 file, 124629110 bytes (119 MiB)

Extracting archive: /nix/store/k8w7qxansaqidpp755z3f8bh8xx147fg-notesnook_mac_arm64.dmg
--
Path = /nix/store/k8w7qxansaqidpp755z3f8bh8xx147fg-notesnook_mac_arm64.dmg
Type = Dmg
Physical Size = 124629110
Method = Copy Zero2 ZLIB CRC
Blocks = 296
Cluster Size = 1048576
Comment =
{
unpack-size: 299625472
ID: 9b06dcc3d1d043ffae7e75ea60ded0b5
master-checksum: CRC: 7FF24B35
pack-checksum: CRC: AFE3E3C3
pack-offset: 0
pack-length: 124603584
xml-offset: 124603584
xml-length: 25014
}
----
Path = 4.hfs
Size = 299585536
Packed Size = 124603172
Comment = disk image (Apple_HFS : 4)
Method = Copy Zero2 ZLIB CRC
Blocks = 289
Cluster Size = 1048576
Checksum = 8F8BAD0B
ID = 4
--
Path = 4.hfs
Type = HFS
Physical Size = 299585536
Method = HFS+
Cluster Size = 4096
Free Space = 3145728
Created = 2026-08-17 12:13:54
Modified = 2026-08-17 12:13:56

Everything is Ok

Folders: 168
Files: 168
Alternate Streams: 420
Alternate Streams Size: 843463
Size:       294432764
Compressed: 124629110
chmod: cannot access 'Notesnook.app': No such file or directory
```

### Additional context

only occurs on `aarch64-darwin`

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p9br0y2kmil5j5k85jczva3kdqy6hmnj-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556870
