From: "MylesBolton" <github@mylesbolton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/ke/keeper-desktop/package.nix
Date: Thu, 19 Feb 2026 22:51:30 +0000
Message-ID: <492287.patch.a91758975a83@nixpkgs.nixlore.dev>
In-Reply-To: <492287@nixpkgs.nixlore.dev>
References: <492287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492287/commits/a91758975a8363ee521f9d67f29597a47510bbfe
X-GitHub-Login: MylesBolton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/ke/keeper-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keeper-desktop/package.nix b/pkgs/by-name/ke/keeper-desktop/package.nix
index e129a0022232..a06208886af2 100644
--- a/pkgs/by-name/ke/keeper-desktop/package.nix
+++ b/pkgs/by-name/ke/keeper-desktop/package.nix
@@ -107,13 +107,13 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Keeper Password Manager Desktop App";
     homepage = "https://keepersecurity.com";
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     mainProgram = "keeperpasswordmanager";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ mylesbolton ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ mylesbolton ];
   };
 }
