From: "ldare373" <ldare373@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_18.bcachefs
Date: Sat, 21 Nov 2026 19:52:11 +0000
Message-ID: <591440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591440
X-GitHub-Login: ldare373
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

```sh
nix build github:NixOS/nixpkgs/nixos-26.05#linuxKernel.packages.linux_6_18.bcachefs
```
`nixos-unstable` gives the same error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/354227427

### Relevant log output

```console
structuredAttrs is enabled
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lbq011b1c7p0ry5f0rz8y5wk7pxx079y-bcachefs-tools-1.39.7-dkms
source root is bcachefs-tools-1.39.7-dkms
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/8favl12dxjfxwzgqq5jh53k2kjn19nn9-bash-5.3p9/bin/bash CC=/nix/store/pkb2bibhgwnnnjcngk6h95db9mjfy7k0-gcc-15.3.0/bin/gcc LD=/nix/store/3zv0slhf2ppzi3c26152d14mac395ga4-binutils-2.46/bin/ld AR=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/ar NM=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/nm STRIP=/nix/store/3zv0slhf2ppzi3c26152d14mac395ga4-binutils-2.46/bin/strip OBJCOPY=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/objcopy OBJDUMP=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/objdump READELF=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/readelf HOSTCC=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/cc HOSTCXX=/nix/store/1pin5ppvqb4k98yms7xw7xpwb88gilwh-gcc-wrapper-15.3.0/bin/c++ HOSTAR=/nix/store/7npg499d1xbb604shcwfzvx7gv3s1mcp-binutils-wrapper-2.46/bin/ar HOSTLD=/nix/store/7npg499d1xbb604shcwfzvx7gv3s1mcp-binutils-wrapper-2.46/bin/ld ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/build KDIR=/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/build INSTALL_MOD_PATH=/nix/store/7yqr7vy3wx636vs155p5il6rk4gks1wj-bcachefs-6.18.64-1.39.7 RUST_LIB_SRC=/nix/store/r8hyq4mkr0adw3lbz4jc3szjz3dn3p27-rust-lib-src
make -C /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/build M=$PWD modules
make[1]: Entering directory '/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/build'
make[2]: Entering directory '/build/bcachefs-tools-1.39.7-dkms'
bcachefs: no prebuilt module — building locally (no modinfo to verify the module)
  CC [M]  src/fs/bcachefs/alloc/accounting.o
  CC [M]  src/fs/bcachefs/alloc/background.o
  CC [M]  src/fs/bcachefs/alloc/backpointers.o
  CC [M]  src/fs/bcachefs/alloc/buckets.o
  CC [M]  src/fs/bcachefs/alloc/check.o
  CC [M]  src/fs/bcachefs/alloc/check_data.o
  CC [M]  src/fs/bcachefs/alloc/discard.o
  CC [M]  src/fs/bcachefs/alloc/disk_groups.o
  CC [M]  src/fs/bcachefs/alloc/foreground.o
  CC [M]  src/fs/bcachefs/alloc/lru.o
  CC [M]  src/fs/bcachefs/alloc/replicas.o
  CC [M]  src/fs/bcachefs/btree/bkey.o
  CC [M]  src/fs/bcachefs/btree/bkey_methods.o
  CC [M]  src/fs/bcachefs/btree/bset.o
  CC [M]  src/fs/bcachefs/btree/cache.o
  CC [M]  src/fs/bcachefs/btree/check.o
  CC [M]  src/fs/bcachefs/btree/commit.o
  CC [M]  src/fs/bcachefs/btree/init.o
  CC [M]  src/fs/bcachefs/btree/interior.o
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
  CC [M]  src/fs/bcachefs/data/ec/create.o
  CC [M]  src/fs/bcachefs/data/ec/init.o
  CC [M]  src/fs/bcachefs/data/ec/io.o
  CC [M]  src/fs/bcachefs/data/ec/trigger.o
  CC [M]  src/fs/bcachefs/data/extents.o
  CC [M]  src/fs/bcachefs/data/extents_sb.o
  CC [M]  src/fs/bcachefs/data/extent_update.o
  CC [M]  src/fs/bcachefs/data/io_misc.o
  CC [M]  src/fs/bcachefs/data/keylist.o
  CC [M]  src/fs/bcachefs/data/migrate.o
  CC [M]  src/fs/bcachefs/data/move.o
  CC [M]  src/fs/bcachefs/data/nocow_locking.o
  CC [M]  src/fs/bcachefs/data/read.o
  CC [M]  src/fs/bcachefs/data/reconcile/check.o
  CC [M]  src/fs/bcachefs/data/reconcile/trigger.o
  CC [M]  src/fs/bcachefs/data/reconcile/work.o
  CC [M]  src/fs/bcachefs/data/reflink.o
  CC [M]  src/fs/bcachefs/data/update.o
  CC [M]  src/fs/bcachefs/data/write.o
  CC [M]  src/fs/bcachefs/debug/debug.o
  CC [M]  src/fs/bcachefs/debug/sysfs.o
  CC [M]  src/fs/bcachefs/debug/trace.o
  CC [M]  src/fs/bcachefs/errcode.o
  CC [M]  src/fs/bcachefs/fs/acl.o
  CC [M]  src/fs/bcachefs/fs/check.o
  CC [M]  src/fs/bcachefs/fs/check_dir_structure.o
  CC [M]  src/fs/bcachefs/fs/check_extents.o
  CC [M]  src/fs/bcachefs/fs/check_nlinks.o
In file included from src/fs/bcachefs/fs/acl.c:62:
src/fs/bcachefs/vfs/fs.h:17:24: warning: conflicting types for 'inode_state_read' due to enum/integer mismatch; have 'unsigned int(struct inode *)' [-Wenum-int-mismatch]
   17 | static inline unsigned inode_state_read(struct inode *inode)
      |                        ^~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:17:24: error: redefinition of 'inode_state_read'
In file included from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/highmem.h:5,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/bvec.h:10,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/blk_types.h:10,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/bio.h:10,
                 from src/fs/bcachefs/bcachefs.h:38,
                 from src/fs/bcachefs/fs/acl.c:3:
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:917:43: note: previous definition of 'inode_state_read' with type 'enum inode_state_flags_enum(struct inode *)'
  917 | static inline enum inode_state_flags_enum inode_state_read(struct inode *inode)
      |                                           ^~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:22:24: warning: conflicting types for 'inode_state_read_once' due to enum/integer mismatch; have 'unsigned int(struct inode *)' [-Wenum-int-mismatch]
   22 | static inline unsigned inode_state_read_once(struct inode *inode)
      |                        ^~~~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:22:24: error: redefinition of 'inode_state_read_once'
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:912:43: note: previous definition of 'inode_state_read_once' with type 'enum inode_state_flags_enum(struct inode *)'
  912 | static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
      |                                           ^~~~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:27:20: warning: conflicting types for 'inode_state_set_raw' due to enum/integer mismatch; have 'void(struct inode *, unsigned int)' [-Wenum-int-mismatch]
   27 | static inline void inode_state_set_raw(struct inode *inode, unsigned flags)
      |                    ^~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:27:20: error: redefinition of 'inode_state_set_raw'
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:923:20: note: previous definition of 'inode_state_set_raw' with type 'void(struct inode *, enum inode_state_flags_enum)'
  923 | static inline void inode_state_set_raw(struct inode *inode,
      |                    ^~~~~~~~~~~~~~~~~~~
  CC [M]  src/fs/bcachefs/fs/inode.o
make[5]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/scripts/Makefile.build:287: src/fs/bcachefs/fs/acl.o] Error 1
make[5]: *** Waiting for unfinished jobs....
In file included from src/fs/bcachefs/fs/check.c:24:
src/fs/bcachefs/vfs/fs.h:17:24: warning: conflicting types for 'inode_state_read' due to enum/integer mismatch; have 'unsigned int(struct inode *)' [-Wenum-int-mismatch]
   17 | static inline unsigned inode_state_read(struct inode *inode)
      |                        ^~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:17:24: error: redefinition of 'inode_state_read'
In file included from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/highmem.h:5,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/bvec.h:10,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/blk_types.h:10,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/bio.h:10,
                 from src/fs/bcachefs/bcachefs.h:38,
                 from src/fs/bcachefs/fs/check.c:2:
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:917:43: note: previous definition of 'inode_state_read' with type 'enum inode_state_flags_enum(struct inode *)'
  917 | static inline enum inode_state_flags_enum inode_state_read(struct inode *inode)
      |                                           ^~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:22:24: warning: conflicting types for 'inode_state_read_once' due to enum/integer mismatch; have 'unsigned int(struct inode *)' [-Wenum-int-mismatch]
   22 | static inline unsigned inode_state_read_once(struct inode *inode)
      |                        ^~~~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:22:24: error: redefinition of 'inode_state_read_once'
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:912:43: note: previous definition of 'inode_state_read_once' with type 'enum inode_state_flags_enum(struct inode *)'
  912 | static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
      |                                           ^~~~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:27:20: warning: conflicting types for 'inode_state_set_raw' due to enum/integer mismatch; have 'void(struct inode *, unsigned int)' [-Wenum-int-mismatch]
   27 | static inline void inode_state_set_raw(struct inode *inode, unsigned flags)
      |                    ^~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:27:20: error: redefinition of 'inode_state_set_raw'
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:923:20: note: previous definition of 'inode_state_set_raw' with type 'void(struct inode *, enum inode_state_flags_enum)'
  923 | static inline void inode_state_set_raw(struct inode *inode,
      |                    ^~~~~~~~~~~~~~~~~~~
make[5]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/scripts/Makefile.build:287: src/fs/bcachefs/fs/check.o] Error 1
In file included from src/fs/bcachefs/fs/inode.c:26:
src/fs/bcachefs/vfs/fs.h:17:24: warning: conflicting types for 'inode_state_read' due to enum/integer mismatch; have 'unsigned int(struct inode *)' [-Wenum-int-mismatch]
   17 | static inline unsigned inode_state_read(struct inode *inode)
      |                        ^~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:17:24: error: redefinition of 'inode_state_read'
In file included from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/highmem.h:5,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/bvec.h:10,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/blk_types.h:10,
                 from /nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/bio.h:10,
                 from src/fs/bcachefs/bcachefs.h:38,
                 from src/fs/bcachefs/fs/inode.c:3:
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:917:43: note: previous definition of 'inode_state_read' with type 'enum inode_state_flags_enum(struct inode *)'
  917 | static inline enum inode_state_flags_enum inode_state_read(struct inode *inode)
      |                                           ^~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:22:24: warning: conflicting types for 'inode_state_read_once' due to enum/integer mismatch; have 'unsigned int(struct inode *)' [-Wenum-int-mismatch]
   22 | static inline unsigned inode_state_read_once(struct inode *inode)
      |                        ^~~~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:22:24: error: redefinition of 'inode_state_read_once'
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:912:43: note: previous definition of 'inode_state_read_once' with type 'enum inode_state_flags_enum(struct inode *)'
  912 | static inline enum inode_state_flags_enum inode_state_read_once(struct inode *inode)
      |                                           ^~~~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:27:20: warning: conflicting types for 'inode_state_set_raw' due to enum/integer mismatch; have 'void(struct inode *, unsigned int)' [-Wenum-int-mismatch]
   27 | static inline void inode_state_set_raw(struct inode *inode, unsigned flags)
      |                    ^~~~~~~~~~~~~~~~~~~
src/fs/bcachefs/vfs/fs.h:27:20: error: redefinition of 'inode_state_set_raw'
/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/include/linux/fs.h:923:20: note: previous definition of 'inode_state_set_raw' with type 'void(struct inode *, enum inode_state_flags_enum)'
  923 | static inline void inode_state_set_raw(struct inode *inode,
      |                    ^~~~~~~~~~~~~~~~~~~
make[5]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/scripts/Makefile.build:287: src/fs/bcachefs/fs/inode.o] Error 1
make[4]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/scripts/Makefile.build:544: src/fs/bcachefs] Error 2
make[3]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/Makefile:2051: .] Error 2
make[2]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/bcachefs-tools-1.39.7-dkms'
make[1]: *** [/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/mmlxfvykc2mx7avm8n2azacri8qnxm71-linux-6.18.64-dev/lib/modules/6.18.64/build'
make: *** [Makefile:24: default] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.54, NixOS, 26.05 (Yarara), 26.05.20260928.7fc6f2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/v1052drfs67i0xvmkbvnvzzw75grs3kh-source`

### Notify maintainers

@davidak  @JohnRTitor 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/591440
