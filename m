From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmtpd: 7.8.0p0 -> 7.8.0p1
Date: Fri, 27 Mar 2026 01:03:26 +0000
Message-ID: <503912.patch.fcccdb2e43dc@nixpkgs.nixlore.dev>
In-Reply-To: <503912@nixpkgs.nixlore.dev>
References: <503912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503912/commits/fcccdb2e43dc8a4561064f59bfff264ab9f5c045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensmtpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
index 6bb0ea028df0..78a300b446f6 100644
--- a/pkgs/by-name/op/opensmtpd/package.nix
+++ b/pkgs/by-name/op/opensmtpd/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opensmtpd";
-  version = "7.8.0p0";
+  version = "7.8.0p1";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.opensmtpd.org/archives/opensmtpd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-QDTeLpLGH6g+7a2x2Ni9/mXlfrUM6WeeAUCVDjTKSrc=";
+    hash = "sha256-9HOxsy40QPKGaUGUZtHm/wN89rIodpl5E1pPs5Bg48M=";
   };
 
   patches = [
