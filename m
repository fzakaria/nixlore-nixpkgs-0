From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enlightenment.evisum: 2.0.12 -> 2.0.13
Date: Sat, 07 Nov 2026 06:06:28 +0000
Message-ID: <584297.patch.fa7f92104126@nixpkgs.nixlore.dev>
In-Reply-To: <584297@nixpkgs.nixlore.dev>
References: <584297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584297/commits/fa7f9210412600c90cb62fd19eb0aa2fa86e4801
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/evisum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/evisum/default.nix b/pkgs/desktops/enlightenment/evisum/default.nix
index 8c3442211d63..9371a85d6477 100644
--- a/pkgs/desktops/enlightenment/evisum/default.nix
+++ b/pkgs/desktops/enlightenment/evisum/default.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evisum";
-  version = "2.0.12";
+  version = "2.0.13";
 
   src = fetchurl {
     url = "https://download.enlightenment.org/rel/apps/evisum/evisum-${finalAttrs.version}.tar.xz";
-    hash = "sha256-I0h2g8+y5MrYfkgbL5iI+CegvU2UgF0KoArOHu611lQ=";
+    hash = "sha256-ntih3sFIbogai4tlG6YPla1nlgzxDbhGIkk0sYg5LD4=";
   };
 
   nativeBuildInputs = [
