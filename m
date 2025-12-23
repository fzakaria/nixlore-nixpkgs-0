From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rtl8723ds driver: remove chuangzhu as maintainer (inactive)
Date: Tue, 23 Dec 2025 20:52:20 +0000
Message-ID: <473670.patch.c7f06f08ac53@nixpkgs.nixlore.dev>
In-Reply-To: <473670@nixpkgs.nixlore.dev>
References: <473670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473670/commits/c7f06f08ac539e3073b82776a18b4a629b298523
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8723ds/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl8723ds/default.nix b/pkgs/os-specific/linux/rtl8723ds/default.nix
index 4b385f69b261..aad89d5d6ce5 100644
--- a/pkgs/os-specific/linux/rtl8723ds/default.nix
+++ b/pkgs/os-specific/linux/rtl8723ds/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     homepage = "https://github.com/lwfinger/rtl8723ds";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = [ ];
     broken = kernel.kernelAtLeast "6.17";
   };
 }
