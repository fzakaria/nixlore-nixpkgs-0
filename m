From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] lklug-sinhala: fix homepage
Date: Sat, 26 Sep 2026 10:22:15 +0000
Message-ID: <567134.patch.9f66be416a96@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/9f66be416a96af0a9ebb77ec42fc07d377189565
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lk/lklug-sinhala/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lk/lklug-sinhala/package.nix b/pkgs/by-name/lk/lklug-sinhala/package.nix
index e290d0dca176..ee9e2cf9981a 100644
--- a/pkgs/by-name/lk/lklug-sinhala/package.nix
+++ b/pkgs/by-name/lk/lklug-sinhala/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Unicode Sinhala font by Lanka Linux User Group";
-    homepage = "http://www.lug.lk/fonts/lklug";
+    homepage = "https://sinhala.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ serge ];
     platforms = lib.platforms.all;
