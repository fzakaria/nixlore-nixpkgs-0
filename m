From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libass: 0.17.4 -> 0.17.5
Date: Wed, 24 Jun 2026 07:46:59 +0000
Message-ID: <534841.patch.09079d2c9050@nixpkgs.nixlore.dev>
In-Reply-To: <534841@nixpkgs.nixlore.dev>
References: <534841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534841/commits/09079d2c90500c01198c4f9e98fb46a5ed84f8bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index 61b8611327f0..8aed3b8c3823 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -17,11 +17,11 @@ assert fontconfigSupport -> fontconfig != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libass";
-  version = "0.17.4";
+  version = "0.17.5";
 
   src = fetchurl {
     url = "https://github.com/libass/libass/releases/download/${finalAttrs.version}/libass-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ePEXm4ONAl6cJuj+8z+AkvZWEURP+hv8DPrGozURoFo=";
+    hash = "sha256-LcolwODIN93wC1IBGz+CysHk3dOtAYIngGsMIoiGSsw=";
   };
 
   outputs = [
