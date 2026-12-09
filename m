From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-initrd: add initrd-usr-fs.target
Date: Wed, 09 Dec 2026 23:58:33 +0000
Message-ID: <600102.patch.d08eb4bb6a0e@nixpkgs.nixlore.dev>
In-Reply-To: <600102@nixpkgs.nixlore.dev>
References: <600102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600102/commits/d08eb4bb6a0ea879f6100b960b5bcc58423a6a7b
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/initrd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index b8ba4626a292..6922035d14c6 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -71,6 +71,7 @@ let
     "initrd-root-fs.target"
     "initrd-switch-root.service"
     "initrd-switch-root.target"
+    "initrd-usr-fs.target"
     "initrd.target"
     "kexec.target"
     "kmod-static-nodes.service"
