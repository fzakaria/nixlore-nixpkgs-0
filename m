From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fuse removal blocked by ntfs3g
Date: Fri, 22 May 2026 10:47:55 +0000
Message-ID: <522984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522984
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ntfs3g` depends on fuse (fuse2), which is being dropped in #521536. It is unmaintained, but has a few consumers in nixpkgs. 

cc @xiorcale @liberodark @JohnAZoidberg @bjornfor @symphorien @Ratakor @kyehn @dsferruzza @ryand56 

One of the packages you maintain depends on `ntfs3g`. Could you check for me whether it can be updated to depend on something else, or whether you're okay with dropping it? 

 $`rg ntfs3g -l `
```
pkgs/tools/system/testdisk/default.nix
pkgs/kde/gear/kpmcore/default.nix
pkgs/by-name/ve/ventoy/package.nix
pkgs/by-name/ve/veracrypt/package.nix
nixos/modules/virtualisation/vmware-host.nix
nixos/modules/tasks/filesystems/ntfs.nix
pkgs/by-name/wi/wipefreespace/package.nix
pkgs/by-name/wi/wimlib/package.nix
pkgs/development/python-modules/blivet/default.nix
pkgs/by-name/gp/gparted/package.nix
pkgs/by-name/pa/partclone/package.nix
pkgs/by-name/pm/pmount/package.nix
pkgs/by-name/os/os-prober/package.nix
pkgs/by-name/wo/woeusb/package.nix
pkgs/by-name/ud/udisks/package.nix
pkgs/by-name/tp/tparted/package.nix
pkgs/by-name/fo/formatter/package.nix
```
Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522984
