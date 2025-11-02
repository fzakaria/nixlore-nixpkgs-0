From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] piped: add SchweGELBin as maintainer
Date: Sun, 02 Nov 2025 22:51:31 +0000
Message-ID: <457929.patch.906e8e6fee91@nixpkgs.nixlore.dev>
In-Reply-To: <457929@nixpkgs.nixlore.dev>
References: <457929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457929/commits/906e8e6fee9197008fc2ab5292cc5202b19d539a
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index ac7d62d68ffe..02ccb21a11cd 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/TeamPiped/Piped";
     description = "Efficient and privacy-friendly YouTube frontend";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.SchweGELBin ];
     license = lib.licenses.agpl3Plus;
   };
 
