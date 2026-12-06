From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] numworks-epsilon: correct license
Date: Sun, 06 Dec 2026 19:10:05 +0000
Message-ID: <598420.patch.3bc64bb918db@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/3bc64bb918dbb554b6289594894e37dffd8aa73f
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index da305f008028..4a73d5affb6b 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Simulator for Epsilon, a High-performance graphing calculator operating system";
     homepage = "https://numworks.com/";
-    license = lib.licenses.cc-by-nc-sa-40;
+    license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       erikbackman
       nyan
