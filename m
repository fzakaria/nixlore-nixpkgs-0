From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bakoma_ttf: add license
Date: Tue, 08 Sep 2026 17:49:59 +0000
Message-ID: <561345.patch.26ece5532247@nixpkgs.nixlore.dev>
In-Reply-To: <561345@nixpkgs.nixlore.dev>
References: <561345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561345/commits/26ece5532247cc4620f437cddd0207b91485bcf0
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bakoma_ttf/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ba/bakoma_ttf/package.nix b/pkgs/by-name/ba/bakoma_ttf/package.nix
index f941343fb170..58b86cacb26d 100644
--- a/pkgs/by-name/ba/bakoma_ttf/package.nix
+++ b/pkgs/by-name/ba/bakoma_ttf/package.nix
@@ -22,5 +22,11 @@ stdenvNoCC.mkDerivation rec {
   meta = {
     description = "TrueType versions of the Computer Modern and AMS TeX Fonts";
     homepage = "https://www.ctan.org/tex-archive/fonts/cm/ps-type1/bakoma/ttf/";
+    license = {
+      shortName = "bakoma-fonts";
+      fullName = "BaKoMa Fonts Licence";
+      free = true;
+      redistributable = true;
+    };
   };
 }
