From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qemu-guest: Add virtiofs
Date: Mon, 13 Apr 2026 17:06:13 +0000
Message-ID: <509628.patch.a9f322181312@nixpkgs.nixlore.dev>
In-Reply-To: <509628@nixpkgs.nixlore.dev>
References: <509628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509628/commits/a9f322181312c3cfe5bcbde6322e6aa4a76bbd5a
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
