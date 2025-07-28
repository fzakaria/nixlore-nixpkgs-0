From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/proxmox-image: make filename consistent with package name
Date: Mon, 28 Jul 2025 20:05:26 +0000
Message-ID: <429178.patch.4b4b4f9423fe@nixpkgs.nixlore.dev>
In-Reply-To: <429178@nixpkgs.nixlore.dev>
References: <429178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429178/commits/4b4b4f9423fe09812513877661443ee6934adbac
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 9f94738d32f6..a0aea2a321d1 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -289,7 +289,7 @@ with lib;
           echo "file vma $out/${config.image.fileName}" > $out/nix-support/hydra-build-products
         '';
       pveBaseConfigs = {
-        name = "proxmox-${cfg.filenameSuffix}";
+        name = config.image.baseName;
         baseName = config.image.baseName;
         inherit (cfg) partitionTableType;
         inherit (cfg.qemuConf) additionalSpace bootSize;
