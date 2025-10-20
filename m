From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bcachefs-6.18-rc2-1.31.11
Date: Mon, 20 Oct 2025 19:57:58 +0000
Message-ID: <453978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453978
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

master

### Steps to reproduce

Rebuild with `boot.kernelPackages = pkgs.linuxPackages_testing;`

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/build/310325619

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/97ddcsl989vh0w242mlp90hrb8skdab0-bcachefs-tools-1.31.11-dkms
source root is bcachefs-tools-1.31.11-dkms
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash CC=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-1>
make -C /nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build M=$PWD modules
make[1]: Entering directory '/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build'
make[2]: Entering directory '/build/bcachefs-tools-1.31.11-dkms'
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/buckets_waiting_for_journal.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/interior.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/iter.o
  CC [M]  src/fs/bcachefs/btree/journal_overlay.o
  CC [M]  src/fs/bcachefs/btree/key_cache.o
  CC [M]  src/fs/bcachefs/btree/locking.o
  CC [M]  src/fs/bcachefs/btree/node_scan.o
  CC [M]  src/fs/bcachefs/btree/read.o
  CC [M]  src/fs/bcachefs/btree/sort.o
  CC [M]  src/fs/bcachefs/btree/update.o
  CC [M]  src/fs/bcachefs/btree/write.o
  CC [M]  src/fs/bcachefs/btree/write_buffer.o
  CC [M]  src/fs/bcachefs/data/checksum.o
  CC [M]  src/fs/bcachefs/data/compress.o
  CC [M]  src/fs/bcachefs/data/copygc.o
  CC [M]  src/fs/bcachefs/data/ec.o
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/97ddcsl989vh0w242mlp90hrb8skdab0-bcachefs-tools-1.31.11-dkms
source root is bcachefs-tools-1.31.11-dkms
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash CC=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-1>
make -C /nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build M=$PWD modules
make[1]: Entering directory '/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build'
make[2]: Entering directory '/build/bcachefs-tools-1.31.11-dkms'
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/buckets_waiting_for_journal.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/interior.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/iter.o
  CC [M]  src/fs/bcachefs/btree/journal_overlay.o
  CC [M]  src/fs/bcachefs/btree/key_cache.o
  CC [M]  src/fs/bcachefs/btree/locking.o
  CC [M]  src/fs/bcachefs/btree/node_scan.o
  CC [M]  src/fs/bcachefs/btree/read.o
  CC [M]  src/fs/bcachefs/btree/sort.o
  CC [M]  src/fs/bcachefs/btree/update.o
  CC [M]  src/fs/bcachefs/btree/write.o
  CC [M]  src/fs/bcachefs/btree/write_buffer.o
  CC [M]  src/fs/bcachefs/data/checksum.o
  CC [M]  src/fs/bcachefs/data/compress.o
  CC [M]  src/fs/bcachefs/data/copygc.o
  CC [M]  src/fs/bcachefs/data/ec.o
  CC [M]  src/fs/bcachefs/data/extents.o
  CC [M]  src/fs/bcachefs/data/extent_update.o
  CC [M]  src/fs/bcachefs/data/io_misc.o
  CC [M]  src/fs/bcachefs/data/keylist.o
  CC [M]  src/fs/bcachefs/data/migrate.o
  CC [M]  src/fs/bcachefs/data/move.o
  CC [M]  src/fs/bcachefs/data/nocow_locking.o
  CC [M]  src/fs/bcachefs/data/read.o
  CC [M]  src/fs/bcachefs/data/rebalance.o
  CC [M]  src/fs/bcachefs/data/reflink.o
  CC [M]  src/fs/bcachefs/data/update.o
  CC [M]  src/fs/bcachefs/data/write.o
  CC [M]  src/fs/bcachefs/debug/async_objs.o
  CC [M]  src/fs/bcachefs/debug/debug.o
  CC [M]  src/fs/bcachefs/debug/sysfs.o
  CC [M]  src/fs/bcachefs/debug/tests.o
  CC [M]  src/fs/bcachefs/debug/trace.o
...skipping...
  CC [M]  src/fs/bcachefs/init/progress.o
  CC [M]  src/fs/bcachefs/init/recovery.o
  CC [M]  src/fs/bcachefs/init/passes.o
  CC [M]  src/fs/bcachefs/journal/init.o
  CC [M]  src/fs/bcachefs/journal/journal.o
  CC [M]  src/fs/bcachefs/journal/read.o
  CC [M]  src/fs/bcachefs/journal/reclaim.o
  CC [M]  src/fs/bcachefs/journal/sb.o
  CC [M]  src/fs/bcachefs/journal/seq_blacklist.o
  CC [M]  src/fs/bcachefs/journal/write.o
  CC [M]  src/fs/bcachefs/opts.o
  CC [M]  src/fs/bcachefs/sb/clean.o
  CC [M]  src/fs/bcachefs/sb/counters.o
  CC [M]  src/fs/bcachefs/sb/downgrade.o
  CC [M]  src/fs/bcachefs/sb/errors.o
  CC [M]  src/fs/bcachefs/sb/io.o
  CC [M]  src/fs/bcachefs/sb/members.o
  CC [M]  src/fs/bcachefs/snapshots/check_snapshots.o
  CC [M]  src/fs/bcachefs/snapshots/snapshot.o
  CC [M]  src/fs/bcachefs/snapshots/subvolume.o
  CC [M]  src/fs/bcachefs/util/clock.o
  CC [M]  src/fs/bcachefs/util/darray.o
  CC [M]  src/fs/bcachefs/util/enumerated_ref.o
  CC [M]  src/fs/bcachefs/util/eytzinger.o
  CC [M]  src/fs/bcachefs/util/fast_list.o
  CC [M]  src/fs/bcachefs/util/mean_and_variance.o
  CC [M]  src/fs/bcachefs/util/printbuf.o
  CC [M]  src/fs/bcachefs/util/rcu_pending.o
  CC [M]  src/fs/bcachefs/util/siphash.o
  CC [M]  src/fs/bcachefs/util/six.o
  CC [M]  src/fs/bcachefs/util/time_stats.o
  CC [M]  src/fs/bcachefs/util/thread_with_file.o
  CC [M]  src/fs/bcachefs/util/two_state_shared_lock.o
  CC [M]  src/fs/bcachefs/util/util.o
  CC [M]  src/fs/bcachefs/util/varint.o
  CC [M]  src/fs/bcachefs/vendor/closure.o
  CC [M]  src/fs/bcachefs/vendor/min_heap.o
  CC [M]  src/fs/bcachefs/vfs/fiemap.o
  CC [M]  src/fs/bcachefs/vfs/fs.o
  CC [M]  src/fs/bcachefs/vfs/ioctl.o
  CC [M]  src/fs/bcachefs/vfs/io.o
  CC [M]  src/fs/bcachefs/vfs/buffered.o
  CC [M]  src/fs/bcachefs/vfs/direct.o
  CC [M]  src/fs/bcachefs/vfs/pagecache.o
  LD [M]  src/fs/bcachefs/bcachefs.o
  MODPOST Module.symvers
ERROR: modpost: "bio_iov_iter_get_pages" [src/fs/bcachefs/bcachefs.ko] undefined!
make[4]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/scripts/Makefile.modpost:147: Mod>
make[3]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/Makefile:1960: modpost] Error 2
make[2]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/bcachefs-tools-1.31.11-dkms'
make[1]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build'
make: *** [Makefile:9: default] Error 2
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/97ddcsl989vh0w242mlp90hrb8skdab0-bcachefs-tools-1.31.11-dkms
source root is bcachefs-tools-1.31.11-dkms
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j20 SHELL=/nix/store/cl2gkgnh26mmpka81pc2g5bzjfrili92-bash-5.3p3/bin/bash CC=/nix/store/k6gpflj398qaxzx4bmqhnnj4l328vabk-gcc-1>
make -C /nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build M=$PWD modules
make[1]: Entering directory '/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build'
make[2]: Entering directory '/build/bcachefs-tools-1.31.11-dkms'
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/buckets_waiting_for_journal.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/interior.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/iter.o
  CC [M]  src/fs/bcachefs/btree/journal_overlay.o
  CC [M]  src/fs/bcachefs/btree/key_cache.o
  CC [M]  src/fs/bcachefs/btree/locking.o
  CC [M]  src/fs/bcachefs/btree/node_scan.o
  CC [M]  src/fs/bcachefs/btree/read.o
  CC [M]  src/fs/bcachefs/btree/sort.o
  CC [M]  src/fs/bcachefs/btree/update.o
  CC [M]  src/fs/bcachefs/btree/write.o
  CC [M]  src/fs/bcachefs/btree/write_buffer.o
  CC [M]  src/fs/bcachefs/data/checksum.o
  CC [M]  src/fs/bcachefs/data/compress.o
  CC [M]  src/fs/bcachefs/data/copygc.o
  CC [M]  src/fs/bcachefs/data/ec.o
  CC [M]  src/fs/bcachefs/data/extents.o
  CC [M]  src/fs/bcachefs/data/extent_update.o
  CC [M]  src/fs/bcachefs/data/io_misc.o
  CC [M]  src/fs/bcachefs/data/keylist.o
  CC [M]  src/fs/bcachefs/data/migrate.o
...skipping...
  CC [M]  src/fs/bcachefs/init/progress.o
  CC [M]  src/fs/bcachefs/init/recovery.o
  CC [M]  src/fs/bcachefs/init/passes.o
  CC [M]  src/fs/bcachefs/journal/init.o
  CC [M]  src/fs/bcachefs/journal/journal.o
  CC [M]  src/fs/bcachefs/journal/read.o
  CC [M]  src/fs/bcachefs/journal/reclaim.o
  CC [M]  src/fs/bcachefs/journal/sb.o
  CC [M]  src/fs/bcachefs/journal/seq_blacklist.o
  CC [M]  src/fs/bcachefs/journal/write.o
  CC [M]  src/fs/bcachefs/opts.o
  CC [M]  src/fs/bcachefs/sb/clean.o
  CC [M]  src/fs/bcachefs/sb/counters.o
  CC [M]  src/fs/bcachefs/sb/downgrade.o
  CC [M]  src/fs/bcachefs/sb/errors.o
  CC [M]  src/fs/bcachefs/sb/io.o
  CC [M]  src/fs/bcachefs/sb/members.o
  CC [M]  src/fs/bcachefs/snapshots/check_snapshots.o
  CC [M]  src/fs/bcachefs/snapshots/snapshot.o
  CC [M]  src/fs/bcachefs/snapshots/subvolume.o
  CC [M]  src/fs/bcachefs/util/clock.o
  CC [M]  src/fs/bcachefs/util/darray.o
  CC [M]  src/fs/bcachefs/util/enumerated_ref.o
  CC [M]  src/fs/bcachefs/util/eytzinger.o
  CC [M]  src/fs/bcachefs/util/fast_list.o
  CC [M]  src/fs/bcachefs/util/mean_and_variance.o
  CC [M]  src/fs/bcachefs/util/printbuf.o
  CC [M]  src/fs/bcachefs/util/rcu_pending.o
  CC [M]  src/fs/bcachefs/util/siphash.o
  CC [M]  src/fs/bcachefs/util/six.o
  CC [M]  src/fs/bcachefs/util/time_stats.o
  CC [M]  src/fs/bcachefs/util/thread_with_file.o
  CC [M]  src/fs/bcachefs/util/two_state_shared_lock.o
  CC [M]  src/fs/bcachefs/util/util.o
  CC [M]  src/fs/bcachefs/util/varint.o
  CC [M]  src/fs/bcachefs/vendor/closure.o
  CC [M]  src/fs/bcachefs/vendor/min_heap.o
  CC [M]  src/fs/bcachefs/vfs/fiemap.o
  CC [M]  src/fs/bcachefs/vfs/fs.o
  CC [M]  src/fs/bcachefs/vfs/ioctl.o
  CC [M]  src/fs/bcachefs/vfs/io.o
  CC [M]  src/fs/bcachefs/vfs/buffered.o
  CC [M]  src/fs/bcachefs/vfs/direct.o
  CC [M]  src/fs/bcachefs/vfs/pagecache.o
  LD [M]  src/fs/bcachefs/bcachefs.o
  MODPOST Module.symvers
ERROR: modpost: "bio_iov_iter_get_pages" [src/fs/bcachefs/bcachefs.ko] undefined!
make[4]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/scripts/Makefile.modpost:147: Mod>
make[3]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/Makefile:1960: modpost] Error 2
make[2]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/bcachefs-tools-1.31.11-dkms'
make[1]: *** [/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/39ygjxsra3ifm57zlsmmz8y7gzyhxran-linux-6.18-rc2-dev/lib/modules/6.18.0-rc2/build'
make: *** [Makefile:9: default] Error 2
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2, NixOS, 25.11 (Xantusia), 25.11.20251017.9fce632`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yiyu/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/yiyu/.guix-home/profile/etc/xdg/nix/nix.conf:/home/yiyu/.guix-profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yiyu/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yiyu/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yiyu/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zxl9ivn2v7xcrzlf4j036fl6av34zwv9-lix-2.93.3/share`
 - nixpkgs: `/nix/store/1hkspj3nqikzaagsm6zb5dlzsf7zahks-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453978
