From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] guake: fix homepage
Date: Sun, 20 Sep 2026 03:08:48 +0000
Message-ID: <565116.patch.81303f98f706@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/81303f98f70639e2d5dafd5e60605b5725d0b718
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guake/package.nix b/pkgs/by-name/gu/guake/package.nix
index ce7051d62286..b8bc55eb261b 100644
--- a/pkgs/by-name/gu/guake/package.nix
+++ b/pkgs/by-name/gu/guake/package.nix
@@ -101,7 +101,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Drop-down terminal for GNOME";
-    homepage = "http://guake-project.org";
+    homepage = "https://github.com/Guake/guake";
     license = lib.licenses.gpl2Plus;
     maintainers = [
       lib.maintainers.msteen
