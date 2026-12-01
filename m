From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblouis: 3.39.0 -> 3.40.0
Date: Tue, 01 Dec 2026 11:29:58 +0000
Message-ID: <596067.patch.eaea24dbd33f@nixpkgs.nixlore.dev>
In-Reply-To: <596067@nixpkgs.nixlore.dev>
References: <596067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596067/commits/eaea24dbd33f4fee45f699a8d07acb1c64d357fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblouis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liblouis/package.nix b/pkgs/by-name/li/liblouis/package.nix
index d2f9a7a98d6e..7389558f7329 100644
--- a/pkgs/by-name/li/liblouis/package.nix
+++ b/pkgs/by-name/li/liblouis/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liblouis";
-  version = "3.39.0";
+  version = "3.40.0";
 
   outputs = [
     "out"
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "liblouis";
     repo = "liblouis";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ovDQ8wGOr2vw87DcVCI/RqA7jbZOhFB6Uc9IM2IKPDk=";
+    hash = "sha256-1TH4Pi8gwzk43a3ry1I2WQwUWGLdTKtIEwm0jRXWC5U=";
   };
 
   strictDeps = true;
