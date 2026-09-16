From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] nixos: fix final newlines in new markdown docs
Date: Wed, 16 Sep 2026 20:23:51 +0000
Message-ID: <564014.patch.0e8f022402c8@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/0e8f022402c82be4bee4b6d0098a700ee985557b
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 | 12 ++++++------
 nixos/modules/system/service/init-backends.md |  2 +-
 pkgs/build-support/foreign-packages/README.md |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 45fa67c249b4..05ad4a57808c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1964,8 +1964,6 @@
   ./services/x11/xfs.nix
   ./services/x11/xscreensaver.nix
   ./services/x11/xserver.nix
-  ./system/alternatives.nix
-  ./system/foreign-packages.nix
   ./system/activation/activatable-system.nix
   ./system/activation/activation-script.nix
   ./system/activation/bootspec.nix
@@ -1974,6 +1972,7 @@
   ./system/activation/specialisation.nix
   ./system/activation/switchable-system.nix
   ./system/activation/top-level.nix
+  ./system/alternatives.nix
   ./system/boot/binfmt.nix
   ./system/boot/clevis-luks-askpass.nix
   ./system/boot/clevis.nix
@@ -2039,14 +2038,15 @@
   ./system/boot/zram-as-tmp.nix
   ./system/boot/zswap.nix
   ./system/etc/etc-activation.nix
-  ./system/service/init-system.nix
-  ./system/service/systemd/system.nix
-  ./system/service/systemd/user.nix
+  ./system/foreign-packages.nix
   ./system/service/dinit/system.nix
+  ./system/service/freebsd/rc-d/system.nix
+  ./system/service/init-system.nix
   ./system/service/runit/system.nix
   ./system/service/s6/system.nix
   ./system/service/systemd-compat.nix
-  ./system/service/freebsd/rc-d/system.nix
+  ./system/service/systemd/system.nix
+  ./system/service/systemd/user.nix
   ./tasks/auto-upgrade.nix
   ./tasks/bcache.nix
   ./tasks/cpu-freq.nix
diff --git a/nixos/modules/system/service/init-backends.md b/nixos/modules/system/service/init-backends.md
index af51e4c5cede..0bfe3aad0d50 100644
--- a/nixos/modules/system/service/init-backends.md
+++ b/nixos/modules/system/service/init-backends.md
@@ -183,4 +183,4 @@ alongside a migration shim (step 5) that intercepts systemd-facing calls.
   gardendevd, bubblewrap, doas, doas-sudo-shim, eudev, busybox, util-linux
 - Needs testing: dinit as PID 1 under NixOS stage-2, runit service-tree
   generation, s6-rc database generation, gardendevd/mdevd as udev
-  replacement
\ No newline at end of file
+  replacement
diff --git a/pkgs/build-support/foreign-packages/README.md b/pkgs/build-support/foreign-packages/README.md
index b07764f10b89..a40cdb7f8212 100644
--- a/pkgs/build-support/foreign-packages/README.md
+++ b/pkgs/build-support/foreign-packages/README.md
@@ -39,4 +39,4 @@ AUR note: pass a *built* AUR package URL (pkg.tar.zst). AUR snapshots
 (PKGBUILD + sources) require an Arch build environment and cannot be built
 offline inside a Nix derivation.
 
-For offline tests, `src` can be passed instead of `url`/`hash`.
\ No newline at end of file
+For offline tests, `src` can be passed instead of `url`/`hash`.
