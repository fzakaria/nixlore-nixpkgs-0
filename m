From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix build for musl
Date: Sat, 02 Aug 2025 08:49:59 +0000
Message-ID: <429585.c3146371088@nixpkgs.nixlore.dev>
In-Reply-To: <429585@nixpkgs.nixlore.dev>
References: <429585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429585#issuecomment-3146371088
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429585 --package e2fsprogs --package pkgsStatic.e2fsprogs --package pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs`
Commit: `cfb8ec72c8b922503cc31e67b7852788bc9cc680`

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- e2fsprogs
- e2fsprogs.bin (e2fsprogs.bin.bin, e2fsprogs.bin.dev, e2fsprogs.bin.fuse2fs, e2fsprogs.bin.info, e2fsprogs.bin.man)
- e2fsprogs.dev (e2fsprogs.dev.bin, e2fsprogs.dev.dev, e2fsprogs.dev.fuse2fs, e2fsprogs.dev.info, e2fsprogs.dev.man)
- e2fsprogs.fuse2fs (e2fsprogs.fuse2fs.bin, e2fsprogs.fuse2fs.dev, e2fsprogs.fuse2fs.fuse2fs, e2fsprogs.fuse2fs.info, e2fsprogs.fuse2fs.man)
- e2fsprogs.info (e2fsprogs.info.bin, e2fsprogs.info.dev, e2fsprogs.info.fuse2fs, e2fsprogs.info.info, e2fsprogs.info.man)
- e2fsprogs.man (e2fsprogs.man.bin, e2fsprogs.man.dev, e2fsprogs.man.fuse2fs, e2fsprogs.man.info, e2fsprogs.man.man)
- pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs
- pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.bin (pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.bin.bin, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.bin.dev, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.bin.fuse2fs, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.bin.info, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.bin.man)
- pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.dev (pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.dev.bin, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.dev.dev, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.dev.fuse2fs, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.dev.info, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.dev.man)
- pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.fuse2fs (pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.fuse2fs.bin, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.fuse2fs.dev, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.fuse2fs.fuse2fs, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.fuse2fs.info, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.fuse2fs.man)
- pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.info (pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.info.bin, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.info.dev, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.info.fuse2fs, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.info.info, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.info.man)
- pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.man (pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.man.bin, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.man.dev, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.man.fuse2fs, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.man.info, pkgsCross.aarch64-multiplatform.pkgsStatic.e2fsprogs.man.man)
- pkgsStatic.e2fsprogs
- pkgsStatic.e2fsprogs.bin (pkgsStatic.e2fsprogs.bin.bin, pkgsStatic.e2fsprogs.bin.dev, pkgsStatic.e2fsprogs.bin.fuse2fs, pkgsStatic.e2fsprogs.bin.info, pkgsStatic.e2fsprogs.bin.man)
- pkgsStatic.e2fsprogs.dev (pkgsStatic.e2fsprogs.dev.bin, pkgsStatic.e2fsprogs.dev.dev, pkgsStatic.e2fsprogs.dev.fuse2fs, pkgsStatic.e2fsprogs.dev.info, pkgsStatic.e2fsprogs.dev.man)
- pkgsStatic.e2fsprogs.fuse2fs (pkgsStatic.e2fsprogs.fuse2fs.bin, pkgsStatic.e2fsprogs.fuse2fs.dev, pkgsStatic.e2fsprogs.fuse2fs.fuse2fs, pkgsStatic.e2fsprogs.fuse2fs.info, pkgsStatic.e2fsprogs.fuse2fs.man)
- pkgsStatic.e2fsprogs.info (pkgsStatic.e2fsprogs.info.bin, pkgsStatic.e2fsprogs.info.dev, pkgsStatic.e2fsprogs.info.fuse2fs, pkgsStatic.e2fsprogs.info.info, pkgsStatic.e2fsprogs.info.man)
- pkgsStatic.e2fsprogs.man (pkgsStatic.e2fsprogs.man.bin, pkgsStatic.e2fsprogs.man.dev, pkgsStatic.e2fsprogs.man.fuse2fs, pkgsStatic.e2fsprogs.man.info, pkgsStatic.e2fsprogs.man.man)
