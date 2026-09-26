From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] guake: fix homepage
Date: Sat, 26 Sep 2026 10:25:11 +0000
Message-ID: <567137.patch.31adb9a5d237@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/31adb9a5d23797369b15768c3d042c3171861ea8
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/guake/package.nix b/pkgs/by-name/gu/guake/package.nix
index ce7051d62286..f28064b16066 100644
--- a/pkgs/by-name/gu/guake/package.nix
+++ b/pkgs/by-name/gu/guake/package.nix
@@ -101,7 +101,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Drop-down terminal for GNOME";
-    homepage = "http://guake-project.org";
+    homepage = "https://guake.github.io/";
     license = lib.licenses.gpl2Plus;
     maintainers = [
       lib.maintainers.msteen
