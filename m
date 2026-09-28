From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecopcr: fix source URL to forge.metabarcoding.org
Date: Mon, 28 Sep 2026 17:58:47 +0000
Message-ID: <567966.patch.73e633c3eaa1@nixpkgs.nixlore.dev>
In-Reply-To: <567966@nixpkgs.nixlore.dev>
References: <567966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567966/commits/73e633c3eaa1aa5676462f88df6a57cdff7c837e
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecopcr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/ecopcr/package.nix b/pkgs/by-name/ec/ecopcr/package.nix
index a6f86ca72d6c..6ddb7ffa7768 100644
--- a/pkgs/by-name/ec/ecopcr/package.nix
+++ b/pkgs/by-name/ec/ecopcr/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.1";
 
   src = fetchurl {
-    url = "https://git.metabarcoding.org/obitools/ecopcr/-/archive/ecopcr_v${finalAttrs.version}/ecopcr-ecopcr_v${finalAttrs.version}.tar.gz";
-    hash = "sha256-ssvWpi7HuuRRAkpqqrX3ijLuBqM3QsrmrG+t7/m6fZA=";
+    url = "https://forge.metabarcoding.org/obitools/ecopcr/archive/ecopcr_v${finalAttrs.version}.tar.gz";
+    hash = "sha256-05jtOMt6Y7T1JUmImNFblkaZn2Ju7T1dioTeRMYfTrc=";
   };
 
   patches = [
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       coverage and barcode specificity. New barcode primers can be
       developed using the ecoPrimers software.
     '';
-    homepage = "https://git.metabarcoding.org/obitools/ecopcr/wikis/home";
+    homepage = "https://forge.metabarcoding.org/obitools/ecopcr";
     license = lib.licenses.cecill20;
     maintainers = [ ];
   };
