From: "Patrick Vickery" <pvickery@paramountcommerce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: 1.11.10 -> 1.13.0
Date: Wed, 20 Aug 2025 20:41:34 +0000
Message-ID: <435389.patch.206a9f5ac397@nixpkgs.nixlore.dev>
In-Reply-To: <435389@nixpkgs.nixlore.dev>
References: <435389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435389/commits/206a9f5ac397eb9e625b78bb0e52b64d1ed08941
X-GitHub-Login: pvickery-ParamountCommerce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/darwin.nix  | 2 +-
 pkgs/by-name/ap/aptakube/linux.nix   | 2 +-
 pkgs/by-name/ap/aptakube/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/aptakube/darwin.nix b/pkgs/by-name/ap/aptakube/darwin.nix
index a01e8798cddc..0ce9e3b29047 100644
--- a/pkgs/by-name/ap/aptakube/darwin.nix
+++ b/pkgs/by-name/ap/aptakube/darwin.nix
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/aptakube/aptakube/releases/download/${version}/Aptakube_${version}_universal.dmg";
-    sha256 = "sha256-ljVl490cZuIcRSP8RKmf8Eq5D4OibLfuA8SugUlf1Yw=";
+    sha256 = "89828e1ac030f9532ba24afdd91d357280b32fcc475830b6667d5066e7a576ac";
   };
 
   nativeBuildInputs = [ undmg ];
diff --git a/pkgs/by-name/ap/aptakube/linux.nix b/pkgs/by-name/ap/aptakube/linux.nix
index ce14bce74e35..52f0f164a813 100644
--- a/pkgs/by-name/ap/aptakube/linux.nix
+++ b/pkgs/by-name/ap/aptakube/linux.nix
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/aptakube/aptakube/releases/download/${version}/aptakube_${version}_amd64.deb";
-    sha256 = "sha256-lT8v2nXVfZb5W/FP/ymWjGypQLz7ONlp9+GblMKKXuw=";
+    sha256 = "9660c87da400dad1451f685defff774c6f5af9b3f713ad1cbd48284e965457dd";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index 2ff007fed528..20fe4738c6a6 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -6,7 +6,7 @@
 }:
 let
   pname = "aptakube";
-  version = "1.11.10";
+  version = "1.13.0";
   meta = {
     homepage = "https://aptakube.com/";
     description = "Modern, lightweight and multi-cluster Kubernetes GUI";
