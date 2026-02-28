From: "fluxoz" <18295572+fluxoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linode-image: switch disk enumeration to label
Date: Sat, 28 Feb 2026 07:08:18 +0000
Message-ID: <495116.patch.1292b28e6138@nixpkgs.nixlore.dev>
In-Reply-To: <495116@nixpkgs.nixlore.dev>
References: <495116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495116/commits/1292b28e613897797b0ac5adca6a758e3991882f
X-GitHub-Login: fluxoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/linode-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
index a6dbe4cbb8f0..dce187bd8f9d 100644
--- a/nixos/modules/virtualisation/linode-config.nix
+++ b/nixos/modules/virtualisation/linode-config.nix
@@ -36,7 +36,7 @@ with lib;
 
   fileSystems."/" = {
     fsType = "ext4";
-    device = "/dev/sda";
+    device = "/dev/disk/by-label/nixos";
     autoResize = true;
   };
 
