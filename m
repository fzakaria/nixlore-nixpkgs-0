From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] quattrocento: fix homepage
Date: Sun, 20 Sep 2026 03:08:27 +0000
Message-ID: <565116.patch.cfab6e5c9d2f@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/cfab6e5c9d2f2a04076529a4123053b44f95b48a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quattrocento/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quattrocento/package.nix b/pkgs/by-name/qu/quattrocento/package.nix
index 6963945f65eb..4a9b70eadc52 100644
--- a/pkgs/by-name/qu/quattrocento/package.nix
+++ b/pkgs/by-name/qu/quattrocento/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "http://www.impallari.com/quattrocento/";
+    homepage = "https://fonts.google.com/specimen/Quattrocento";
     description = "Classic, elegant, sober and strong serif typeface";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
