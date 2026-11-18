From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: 9.14.2 -> 9.14.3
Date: Wed, 18 Nov 2026 01:56:39 +0000
Message-ID: <589725.patch.e102ba542613@nixpkgs.nixlore.dev>
In-Reply-To: <589725@nixpkgs.nixlore.dev>
References: <589725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589725/commits/e102ba542613daa0b9dd892974d7ca874dc8a9ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 8531a724ee4c..194b8f76138a 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saga";
-  version = "9.14.2";
+  version = "9.14.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-X1hbALa7en3DXj26MQ/i2jKXeFAS++NoicAyaVhr02E=";
+    hash = "sha256-4skrHG9sKLdDJLqhKbXCy90zv3Khr/VTuyLM+YkEs/8=";
   };
 
   sourceRoot = "saga-${finalAttrs.version}/saga-gis";
