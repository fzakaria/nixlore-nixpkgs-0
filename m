From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu-guest: Add virtiofs
Date: Wed, 15 Apr 2026 09:36:11 +0000
Message-ID: <510241.patch.a665508586a2@nixpkgs.nixlore.dev>
In-Reply-To: <510241@nixpkgs.nixlore.dev>
References: <510241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510241/commits/a665508586a2b94d89294de130bf4fa37596d555
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/qemu-guest.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/qemu-guest.nix b/nixos/modules/profiles/qemu-guest.nix
index d0290d661cce..d1ebfd10bc99 100644
--- a/nixos/modules/profiles/qemu-guest.nix
+++ b/nixos/modules/profiles/qemu-guest.nix
@@ -12,6 +12,7 @@
     "virtio_scsi"
     "9p"
     "9pnet_virtio"
+    "virtiofs"
   ];
   boot.initrd.kernelModules = [
     "virtio_balloon"
