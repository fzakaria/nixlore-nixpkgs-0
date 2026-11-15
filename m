From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cliff: use unversioned cmd2
Date: Sun, 15 Nov 2026 03:50:06 +0000
Message-ID: <588344.c6888780626@nixpkgs.nixlore.dev>
In-Reply-To: <588344@nixpkgs.nixlore.dev>
References: <588344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588344#issuecomment-6888780626
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · d84d7b8cb350236f9a32504d77a29bc144958f88 → 0cd281408e49f314193771db9341b960f1d3be06
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base d84d7b8cb350236f9a32504d77a29bc144958f88 --head 10d30e154d2934e7e3c94150318f5d524e182838 --patch 10d30e154d2934e7e3c96
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 2 packages
- `python313Packages.cmd2_4`
- `python314Packages.cmd2_4`

❌ → ❌ · 1 package
- `qemu_full.tests.qemu-tests`

✅ → ✅ · 37 packages (21 unique)
- `baboossh`
- `ceph-csi`
- `ceph.tests.ceph-multi-node-bluestore-cephfs` = `libceph.tests.ceph-multi-node-bluestore-cephfs` = `ceph-dev.tests.ceph-multi-node-bluestore-cephfs` = `ceph-client.tests.ceph-mu`
- `ceph.tests.ceph-multi-node-bluestore` = `libceph.tests.ceph-multi-node-bluestore` = `ceph-dev.tests.ceph-multi-node-bluestore` = `ceph-client.tests.ceph-multi-node-bluestore`
- `ceph.tests.ceph-single-node-bluestore` = `libceph.tests.ceph-single-node-bluestore` = `ceph-dev.tests.ceph-single-node-bluestore` = `ceph-client.tests.ceph-single-node-bluestor`
- `ceph` = `libceph` = `ceph-dev` = `ceph-client`
- `expliot`
- `faraday-cli`
- `nmap-parse`
- `python313Packages.angrcli`
- `python313Packages.cmd2-ext-test`
- `python313Packages.cmd2`
- `python314Packages.angrcli`
- `python314Packages.cmd2-ext-test`
- `python314Packages.cmd2`
- `qemu_full`
- `sambaFull.tests.pkg-config` = `samba4Full.tests.pkg-config`
- `sambaFull.tests.versionSambaTool` = `samba4Full.tests.versionSambaTool`
- `sambaFull.tests.version` = `samba4Full.tests.version`
- `sambaFull` = `samba4Full`
- `sccmhunter`

### `aarch64-linux`

✅ → ➖ · 2 packages
- `python313Packages.cmd2_4`
- `python314Packages.cmd2_4`

❌ → ❌ · 1 package
- `qemu_full.tests.qemu-tests`

✅ → ✅ · 29 packages (17 unique)
- `baboossh`
- `ceph-csi`
- `ceph.tests.ceph-multi-node-bluestore-cephfs` = `libceph.tests.ceph-multi-node-bluestore-cephfs` = `ceph-dev.tests.ceph-multi-node-bluestore-cephfs` = `ceph-client.tests.ceph-mu`
- `ceph.tests.ceph-multi-node-bluestore` = `libceph.tests.ceph-multi-node-bluestore` = `ceph-dev.tests.ceph-multi-node-bluestore` = `ceph-client.tests.ceph-multi-node-bluestore`
- `ceph.tests.ceph-single-node-bluestore` = `libceph.tests.ceph-single-node-bluestore` = `ceph-dev.tests.ceph-single-node-bluestore` = `ceph-client.tests.ceph-single-node-bluestor`
- `ceph` = `libceph` = `ceph-dev` = `ceph-client`
- `expliot`
- `faraday-cli`
- `nmap-parse`
- `python313Packages.angrcli`
- `python313Packages.cmd2-ext-test`
- `python313Packages.cmd2`
- `python314Packages.angrcli`
- `python314Packages.cmd2-ext-test`
- `python314Packages.cmd2`
- `qemu_full`
- `sccmhunter`

### `aarch64-darwin`

✅ → ➖ · 2 packages
- `python313Packages.cmd2_4`
- `python314Packages.cmd2_4`

✅ → ✅ · 10 packages
- `baboossh`
- `faraday-cli`
- `nmap-parse`
- `python313Packages.angrcli`
- `python313Packages.cmd2-ext-test`
- `python313Packages.cmd2`
- `python314Packages.angrcli`
- `python314Packages.cmd2-ext-test`
- `python314Packages.cmd2`
- `sccmhunter`
