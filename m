From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] art: update mainProgram
Date: Mon, 06 Oct 2025 09:31:30 +0000
Message-ID: <449064.patch.712ec1f76f3b@nixpkgs.nixlore.dev>
In-Reply-To: <449064@nixpkgs.nixlore.dev>
References: <449064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449064/commits/712ec1f76f3b511b9b292ad806378ad9f8103330
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/art/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 327665ec8503..7f0c4dd6bed3 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
     homepage = "https://art.pixls.us";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ paperdigits ];
-    mainProgram = "art";
+    mainProgram = "ART";
     platforms = lib.platforms.linux;
   };
 }
