From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwjs: 0.117.0 -> 0.119.0
Date: Tue, 20 Oct 2026 23:19:05 +0000
Message-ID: <576591.patch.f130ee024319@nixpkgs.nixlore.dev>
In-Reply-To: <576591@nixpkgs.nixlore.dev>
References: <576591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576591/commits/f130ee0243193d42de750fab0e0c5b7e6bd24bd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 848f22d8e041..4006bac6275c 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -114,7 +114,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwjs";
-  version = "0.117.0";
+  version = "0.119.0";
 
   src =
     let
@@ -183,19 +183,19 @@ stdenv.mkDerivation (finalAttrs: {
       {
         normal-arm64 = fetchurl {
           url = mkUrl "normal" "arm64";
-          hash = "sha256-fYzBiRradqodDhIeI3rXYnGC/W/VrpKsLiuvtwiWL5w=";
+          hash = "sha256-h/fvo2OcptCLcC3uQOZqW9N7EtVqQ/90HvVlHsFDBpA=";
         };
         normal-x64 = fetchurl {
           url = mkUrl "normal" "x64";
-          hash = "sha256-KIHtHzqQMdWNj6DwcU0L2se0XVK97Alc1yqk8x4I3r8=";
+          hash = "sha256-WXL8p2jEYDyL406iebK/LckkgcwGkwtBVf0R5oXqafo=";
         };
         sdk-arm64 = fetchurl {
           url = mkUrl "sdk" "arm64";
-          hash = "sha256-2BHtclshr1mEovMTbyW0g0BNPgpsO2PcGSlpHxncvKQ=";
+          hash = "sha256-4dUEGO5scBB1V9WU4fWCZbT4pAStQcFJdKE0kkEKkCM=";
         };
         sdk-x64 = fetchurl {
           url = mkUrl "sdk" "x64";
-          hash = "sha256-ZkQ7WgnrtDpW8xHpX8F4wBhTUG17cgM2BeqmsaFwTuw=";
+          hash = "sha256-/CnSNfg3XqGIiVoRbxIuNAFXAejPkbaB9kjq1NTGXFI=";
         };
       };
 
