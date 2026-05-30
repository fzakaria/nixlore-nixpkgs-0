From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Sat, 30 May 2026 23:16:12 +0000
Message-ID: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Quick facts

- We are [removing](https://github.com/NixOS/nixpkgs/pull/521536) the `fuse` attribute (v2.9.9 from Jan 2019), during the 26.11 release cycle, because it is unsupported upstream.
- Migrate packages to `fuse3` instead, which is the maintained continuation of the userspace fuse library.
- If your package does not support fuse 3.x
  - a) file an upstream issue with the project or
  - b) remove the package if it is unmaintained upstream.
- Link back to this issue to allow progress tracking.

### Action items

### Blocked on upstream

These will be marked broken on fuse2 removal.

- [ ] darling-dmg @Luflosi https://github.com/darlinghq/darling-dmg/pull/108 
- [ ] haskellPackages.HFuse @NixOS/haskell https://github.com/eyeinsky/hfuse/issues/17
- [ ] libguestfs @lukts30 https://github.com/libguestfs/libguestfs/issues/227
- [ ] pfsshell @makefu https://github.com/ps2homebrew/pfsshell/issues/57
- [ ] seadrive-fuse @wenbin-liu https://github.com/haiwen/seadrive-fuse/pull/30

### Resolved items

- [x] 9pfs https://github.com/NixOS/nixpkgs/pull/528469
- [x] adbfs-rootless @Aleksanaa https://github.com/NixOS/nixpkgs/pull/523025
- [x] aefs https://github.com/NixOS/nixpkgs/pull/526221
- [x] afuse https://github.com/NixOS/nixpkgs/pull/528468
- [x] apt-cacher-ng @makefu https://github.com/NixOS/nixpkgs/pull/526493
- [x] archivemount https://github.com/NixOS/nixpkgs/pull/526271
- [x] avfs https://github.com/NixOS/nixpkgs/pull/526219
- [x] boxfs https://github.com/NixOS/nixpkgs/pull/526495
- [x] bindfs https://github.com/NixOS/nixpkgs/pull/528357
- [x] casync https://github.com/NixOS/nixpkgs/pull/543627
- [x] catfs https://github.com/NixOS/nixpkgs/pull/526274
- [x] ceph @benaryorg  @nh2 https://github.com/NixOS/nixpkgs/pull/529717
- [x] chickenPackages-fuse @corngood @nagy @konst-aa https://github.com/NixOS/nixpkgs/pull/541420
- [x] chunkfs @yayayayaka https://github.com/NixOS/nixpkgs/pull/564203
- [x] ciopfs https://github.com/NixOS/nixpkgs/pull/528430
- [x] cromfs https://github.com/NixOS/nixpkgs/pull/528432
- [x] cryfs @SigmaSquadron @peterhoeg https://github.com/NixOS/nixpkgs/pull/540864
- [x] curlftpfs https://github.com/NixOS/nixpkgs/pull/528434
- [x] encfs https://github.com/NixOS/nixpkgs/pull/528462
- [x] fuse-7z-ng https://github.com/NixOS/nixpkgs/pull/528453
- [x] fuse-archive https://github.com/NixOS/nixpkgs/pull/526176
- [x] fuseiso https://github.com/NixOS/nixpkgs/pull/528450
- [x] python3Packages.fusepy https://github.com/NixOS/nixpkgs/pull/525776
- [x] glusterfs @7c6f434c https://github.com/NixOS/nixpkgs/pull/547278
- [x] gocryptfs @flokli @prusnak https://github.com/NixOS/nixpkgs/pull/527732
- [x] gphoto2fs @7c6f434c https://github.com/NixOS/nixpkgs/pull/544229
- [x] grub2 https://github.com/NixOS/nixpkgs/pull/526278
- [x] httpfs2 https://github.com/NixOS/nixpkgs/pull/526263
- [x] ifuse https://github.com/NixOS/nixpkgs/pull/526268
- [x] jmtpfs @coreyoconnor https://github.com/NixOS/nixpkgs/pull/526418
- [x] libappimage @K900 https://github.com/NixOS/nixpkgs/pull/526244
- [x] libbde @Bot-wxt1221 @eliasp https://github.com/NixOS/nixpkgs/pull/544222
- [x] libnbd @akshatagarwl https://github.com/NixOS/nixpkgs/pull/543809
- [x] libvmi @SigmaSquadron https://github.com/NixOS/nixpkgs/pull/540865
- [x] littlefs-fuse https://github.com/NixOS/nixpkgs/pull/528445
- [x] megatools https://github.com/NixOS/nixpkgs/pull/533876
- [x] mhddfs @makefu https://github.com/NixOS/nixpkgs/pull/526497
- [x] moosefs @mfossen @markuskowa https://github.com/NixOS/nixpkgs/pull/526675
- [x] mp3fs @Luflosi https://github.com/NixOS/nixpkgs/pull/526764
- [x] megacmd https://github.com/NixOS/nixpkgs/pull/526183
- [x] obexfs https://github.com/NixOS/nixpkgs/pull/526270
- [x] ocamlfuse @bennofs https://github.com/NixOS/nixpkgs/pull/544403
- [x] oku #526216
- [x] onedriver @lnk3 @massix https://github.com/NixOS/nixpkgs/pull/529241
- [x] openlist @Moraxyc https://github.com/NixOS/nixpkgs/pull/526264
- [x] python3Packages.fuse-python https://github.com/NixOS/nixpkgs/pull/525781
- [x] romdirfs https://github.com/NixOS/nixpkgs/pull/528441
- [x] rshim-user-space @thillux https://github.com/NixOS/nixpkgs/pull/526668
- [x] rustic https://github.com/NixOS/nixpkgs/pull/526170
- [x] s3fs https://github.com/NixOS/nixpkgs/pull/528431
- [x] securefs https://github.com/NixOS/nixpkgs/pull/528379
- [x] smbnetfs @7c6f434c https://github.com/NixOS/nixpkgs/pull/543793
- [x] sqlar https://github.com/NixOS/nixpkgs/pull/528353
- [x] svnfs https://github.com/NixOS/nixpkgs/pull/526692
- [x] swtpm https://github.com/NixOS/nixpkgs/pull/524592
- [x] vmfs-tools https://github.com/NixOS/nixpkgs/pull/528671
- [x] waydroid-helper https://github.com/NixOS/nixpkgs/pull/528340
- [x] wdfs https://github.com/NixOS/nixpkgs/pull/528337
- [x] wiimms-iso-tools @nilp0inter
- [X] xrootd @ShamrockLee https://github.com/NixOS/nixpkgs/pull/578924
- [x] zkfuse @ztzg https://github.com/NixOS/nixpkgs/pull/543792
- [x] fuse-ext2 @emilytrau https://github.com/NixOS/nixpkgs/pull/549722
- [x] mtpfs @qknight https://github.com/NixOS/nixpkgs/pull/549720
- [x] ext4fuse @felixalbrigtsen https://github.com/gerard/ext4fuse/issues/86 https://github.com/NixOS/nixpkgs/pull/551798
- [x] plakar @heph2 @qbit https://github.com/NixOS/nixpkgs/pull/542244
- [x] simple-mtpfs @laalsaas https://github.com/NixOS/nixpkgs/pull/547273
- [x] hpe-ltfs @redvers https://github.com/NixOS/nixpkgs/pull/578828
- [x] sbcl-cl-fuse @hraban @nagy @lukego  https://github.com/NixOS/nixpkgs/pull/578828

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526161
