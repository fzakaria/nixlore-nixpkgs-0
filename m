From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] quattrocento-sans: fix homepage
Date: Sun, 20 Sep 2026 03:08:28 +0000
Message-ID: <565116.patch.50c9474ca70a@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/50c9474ca70a47e7d56603798152cbd9f5157bc3
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quattrocento-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quattrocento-sans/package.nix b/pkgs/by-name/qu/quattrocento-sans/package.nix
index 41fe9a6964c9..edba30e3df14 100644
--- a/pkgs/by-name/qu/quattrocento-sans/package.nix
+++ b/pkgs/by-name/qu/quattrocento-sans/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "http://www.impallari.com/quattrocentosans/";
+    homepage = "https://fonts.google.com/specimen/Quattrocento+Sans";
     description = "Classic, elegant and sober sans-serif typeface";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
