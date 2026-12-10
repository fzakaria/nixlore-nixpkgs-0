From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-vnc: 1.6.0 -> 1.6.1
Date: Thu, 10 Dec 2026 12:08:28 +0000
Message-ID: <600318.patch.77edecb1ef8a@nixpkgs.nixlore.dev>
In-Reply-To: <600318@nixpkgs.nixlore.dev>
References: <600318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600318/commits/77edecb1ef8aeda60add5d49459ab07d4ab1e241
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk-vnc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gt/gtk-vnc/package.nix b/pkgs/by-name/gt/gtk-vnc/package.nix
index 1225758ddcdb..c348810ffe45 100644
--- a/pkgs/by-name/gt/gtk-vnc/package.nix
+++ b/pkgs/by-name/gt/gtk-vnc/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk-vnc";
-  version = "1.6.0";
+  version = "1.6.1";
 
   outputs = [
     "out"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/gtk-vnc/${lib.versions.majorMinor finalAttrs.version}/gtk-vnc-${finalAttrs.version}.tar.xz";
-    sha256 = "DhoQI/GRqELplOXRAFO74OdtX1+57C61JeL4/epXNH8=";
+    sha256 = "qevHjm1mLHGs4Ky5ULC/oJbi03Qn99f4GqwtLOlvjaQ=";
   };
 
   nativeBuildInputs = [
