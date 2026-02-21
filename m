From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qsynth: 1.0.3 -> 1.0.4
Date: Sat, 21 Feb 2026 00:38:12 +0000
Message-ID: <492630.patch.887dc645f3a5@nixpkgs.nixlore.dev>
In-Reply-To: <492630@nixpkgs.nixlore.dev>
References: <492630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492630/commits/887dc645f3a5184bd4c5694c1feffc11a7f6213f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qs/qsynth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qs/qsynth/package.nix b/pkgs/by-name/qs/qsynth/package.nix
index 310ce39a4550..e5a8641791ce 100644
--- a/pkgs/by-name/qs/qsynth/package.nix
+++ b/pkgs/by-name/qs/qsynth/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qsynth";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/qsynth/qsynth-${finalAttrs.version}.tar.gz";
-    hash = "sha256-z4l+Ku3oEQV3NunkogyxzaSKhFJuYhIxlExJsACcumY=";
+    hash = "sha256-nP08/Vzlf0WVSaPhCRgGqy/rsFRKH0OJfinvnx7tbww=";
   };
 
   nativeBuildInputs = [
