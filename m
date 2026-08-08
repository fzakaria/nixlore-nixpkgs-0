From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] din: 64.2 -> 65
Date: Sat, 08 Aug 2026 00:49:08 +0000
Message-ID: <550352.patch.bcc1d7ba6184@nixpkgs.nixlore.dev>
In-Reply-To: <550352@nixpkgs.nixlore.dev>
References: <550352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550352/commits/bcc1d7ba61844f347d358d92862c2f67ec9eb32f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/din/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/din/package.nix b/pkgs/by-name/di/din/package.nix
index 826d3ac9935a..8006b438cb53 100644
--- a/pkgs/by-name/di/din/package.nix
+++ b/pkgs/by-name/di/din/package.nix
@@ -29,7 +29,7 @@ assert lib.assertMsg (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "din";
-  version = "64.2";
+  version = "65";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://dinisnoise.org/files/din-${finalAttrs.version}.tar.gz";
-    hash = "sha256-YpaGOAVJmUMDkqvu9+fzW1RbNNSRO2Id8zg8DIblGXE=";
+    hash = "sha256-Iij8GGbeNVHCkrHc/on5pV5TU20+pQbI+oAnAXFsSmQ=";
   };
 
   nativeBuildInputs = [
