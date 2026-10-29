From: "bernelius" <bob@bernelius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] decent-sampler: 1.38.0 -> 1.40.1
Date: Thu, 29 Oct 2026 12:32:06 +0000
Message-ID: <580492.patch.bcb7b99c56bc@nixpkgs.nixlore.dev>
In-Reply-To: <580492@nixpkgs.nixlore.dev>
References: <580492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580492/commits/bcb7b99c56bc54ecc8ae4cdc647c2d09d6ed1655
X-GitHub-Login: bernelius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- version bump + add meta.changelog pointing to the versions page.
- adds myself as maintainer

features, bugfixes, improvements.
changelog can be found here:
https://store.decentsamples.com/downloads/decent-sampler/versions
---
 pkgs/by-name/de/decent-sampler/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index 2b48cce99618..8d98e49a7abb 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -17,7 +17,7 @@
 
 let
   pname = "decent-sampler";
-  version = "1.38.0";
+  version = "1.40.1";
 
   icon = fetchurl {
     url = "https://www.decentsamples.com/wp-content/uploads/2018/09/cropped-Favicon_512x512.png";
@@ -30,7 +30,7 @@ let
     src = fetchzip {
       # Download page: https://store.decentsamples.com/downloads/decent-sampler/versions
       url = "https://cdn.decentsamples.com/production/builds/ds/${version}/Decent_Sampler-${version}-Linux-Static-x86_64.tar.gz";
-      hash = "sha256-96VFC4ulD7auvX8vC202HrmZ5evXI7oOpJOG0ERUcXI=";
+      hash = "sha256-9cN5J9HXycZjyr+CNf5aeJu0iwPtxpIS4MAgvznWdVE=";
     };
 
     nativeBuildInputs = [
@@ -101,12 +101,14 @@ buildFHSEnv {
     homepage = "https://www.decentsamples.com/product/decent-sampler-plugin/";
     # It claims to be free but we currently cannot find any license
     # that it is released under.
+    changelog = "https://store.decentsamples.com/downloads/decent-sampler/versions";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       adam248
       kaptcha0
+      bernelius
     ];
   };
 }
