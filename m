From: "Peritia" <peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nbtexplorer: better meta formatting
Date: Wed, 01 Oct 2025 06:40:35 +0000
Message-ID: <447651.patch.4690a101195a@nixpkgs.nixlore.dev>
In-Reply-To: <447651@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651/commits/4690a101195a5a5b2463dd624fa8890114e12df5
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip again :) really appreciate it

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/nb/nbtexplorer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nb/nbtexplorer/package.nix b/pkgs/by-name/nb/nbtexplorer/package.nix
index e052136644cb..697c7314125f 100644
--- a/pkgs/by-name/nb/nbtexplorer/package.nix
+++ b/pkgs/by-name/nb/nbtexplorer/package.nix
@@ -47,11 +47,11 @@ stdenv.mkDerivation rec {
       --prefix LD_LIBRARY_PATH : "${gtk2}/lib"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "NBT editor for Minecraft game data";
     homepage = "https://github.com/jaquadro/NBTExplorer";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [peritia];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ peritia ];
   };
 }
