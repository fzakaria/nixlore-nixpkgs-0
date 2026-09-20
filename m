From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] brygada-1918: fix homepage
Date: Sun, 20 Sep 2026 03:08:55 +0000
Message-ID: <565116.patch.5d2d3b6721e4@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/5d2d3b6721e45de0f8a2f994aff68f7e64c0addc
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brygada-1918/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brygada-1918/package.nix b/pkgs/by-name/br/brygada-1918/package.nix
index 8ca7ca8f5069..78950a9a4812 100644
--- a/pkgs/by-name/br/brygada-1918/package.nix
+++ b/pkgs/by-name/br/brygada-1918/package.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Digital revival of the Brygada serif typeface";
-    homepage = "https://brygada1918.eu/";
+    homepage = "https://github.com/kosmynkab/Brygada-1918";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ oidro ];
