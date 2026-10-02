From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treefmt: sha256 -> hash for fetchFromSourcehut
Date: Fri, 02 Oct 2026 17:03:23 +0000
Message-ID: <569511.patch.cd966fe10909@nixpkgs.nixlore.dev>
In-Reply-To: <569511@nixpkgs.nixlore.dev>
References: <569511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569511/commits/cd966fe10909e672d55a1a92f810a6039f371f7f
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ref: nixos/nixpkgs#325892
---
 pkgs/by-name/am/among-sus/package.nix              | 2 +-
 pkgs/by-name/bf/bfcal/package.nix                  | 2 +-
 pkgs/by-name/br/brutalmaze/package.nix             | 2 +-
 pkgs/by-name/ca/caerbannog/package.nix             | 2 +-
 pkgs/by-name/ca/castor/package.nix                 | 2 +-
 pkgs/by-name/ge/gen-oath-safe/package.nix          | 2 +-
 pkgs/by-name/mn/mnc/package.nix                    | 2 +-
 pkgs/by-name/my/mymcplus/package.nix               | 2 +-
 pkgs/by-name/op/openring/package.nix               | 2 +-
 pkgs/by-name/ph/photon-rss/package.nix             | 2 +-
 pkgs/by-name/pr/proycon-wayout/package.nix         | 2 +-
 pkgs/by-name/se/senpai/package.nix                 | 2 +-
 pkgs/by-name/so/somebar/package.nix                | 2 +-
 pkgs/by-name/sw/swayrbar/package.nix               | 2 +-
 pkgs/by-name/te/tessen/package.nix                 | 2 +-
 pkgs/by-name/un/unflac/package.nix                 | 2 +-
 pkgs/by-name/wa/wayout/package.nix                 | 2 +-
 pkgs/by-name/wl/wlclock/package.nix                | 2 +-
 pkgs/by-name/wl/wlsunset/package.nix               | 2 +-
 pkgs/by-name/ww/wwcd/package.nix                   | 2 +-
 pkgs/development/python-modules/loca/default.nix   | 2 +-
 pkgs/development/python-modules/palace/default.nix | 2 +-
 22 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/am/among-sus/package.nix b/pkgs/by-name/am/among-sus/package.nix
index ef7f22e9f977..fc87034dca13 100644
--- a/pkgs/by-name/am/among-sus/package.nix
+++ b/pkgs/by-name/am/among-sus/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
     owner = "~martijnbraam";
     repo = "among-sus";
     rev = "554e60bf52e3fa931661b9414189a92bb8f69d78";
-    sha256 = "0j1158nczhvy5i1ykvzvhlv4ndhibgng0dq1lw2bmi8q6k1q1s0w";
+    hash = "sha256-HOiAwzQYxboEpwE38OxbETZLNoX77+lDLH7DzywqIUg=";
   };
 
   patchPhase = ''
diff --git a/pkgs/by-name/bf/bfcal/package.nix b/pkgs/by-name/bf/bfcal/package.nix
index bf76c67e0f7f..ccc5be59bcef 100644
--- a/pkgs/by-name/bf/bfcal/package.nix
+++ b/pkgs/by-name/bf/bfcal/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~bitfehler";
     repo = "bfcal";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-5xyBU+0XUNFUGgvw7U8YE64zncw6SvPmbJhc1LY2u/g=";
+    hash = "sha256-5xyBU+0XUNFUGgvw7U8YE64zncw6SvPmbJhc1LY2u/g=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/br/brutalmaze/package.nix b/pkgs/by-name/br/brutalmaze/package.nix
index bd83f5ce34be..f956a4444624 100644
--- a/pkgs/by-name/br/brutalmaze/package.nix
+++ b/pkgs/by-name/br/brutalmaze/package.nix
@@ -13,7 +13,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
     owner = "~cnx";
     repo = "brutalmaze";
     tag = finalAttrs.version;
-    sha256 = "1m105iq378mypj64syw59aldbm6bj4ma4ynhc50gafl656fabg4y";
+    hash = "sha256-nrylnCmGOvVAYdB6oiqRy9TVqEqFe02MvL6iM3AsINQ=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/ca/caerbannog/package.nix b/pkgs/by-name/ca/caerbannog/package.nix
index 48b662b2fba8..52aa3db34a84 100644
--- a/pkgs/by-name/ca/caerbannog/package.nix
+++ b/pkgs/by-name/ca/caerbannog/package.nix
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "~craftyguy";
     repo = "caerbannog";
     tag = finalAttrs.version;
-    sha256 = "0wqkb9zcllxm3fdsr5lphknkzy8r1cr80f84q200hbi99qql1dxh";
+    hash = "sha256-sLdAMU4pLgiAwAQ5gDILGfk/7YSXlqybG7VTyn5aE3M=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ca/castor/package.nix b/pkgs/by-name/ca/castor/package.nix
index 2cc25bd8c4d5..4cd1bc016a7d 100644
--- a/pkgs/by-name/ca/castor/package.nix
+++ b/pkgs/by-name/ca/castor/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "~julienxx";
     repo = "castor";
     rev = finalAttrs.version;
-    sha256 = "sha256-yYLDbxmUR86fdpbHQQTiHVUbicnOD75cl3Vhofw5qr0=";
+    hash = "sha256-yYLDbxmUR86fdpbHQQTiHVUbicnOD75cl3Vhofw5qr0=";
   };
 
   cargoHash = "sha256-6X3qZZ1iKXYtl59aGAnd4RzY/kBI4Q8zmX+JYMlKwJU=";
diff --git a/pkgs/by-name/ge/gen-oath-safe/package.nix b/pkgs/by-name/ge/gen-oath-safe/package.nix
index 15b2f0d8a136..a3ad53cebc06 100644
--- a/pkgs/by-name/ge/gen-oath-safe/package.nix
+++ b/pkgs/by-name/ge/gen-oath-safe/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~mcepl";
     repo = "gen-oath-safe";
     tag = finalAttrs.version;
-    sha256 = "1914z0jgj7lni0nf3hslkjgkv87mhxdr92cmhmbzhpjgjgr23ydp";
+    hash = "sha256-t/kh8pNPXvhXhZWJlFuH9aA9n5xUw+EsiJYe+ST4JKQ=";
   };
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/mn/mnc/package.nix b/pkgs/by-name/mn/mnc/package.nix
index 9c2e1e80d2fb..8ecb80e72e40 100644
--- a/pkgs/by-name/mn/mnc/package.nix
+++ b/pkgs/by-name/mn/mnc/package.nix
@@ -14,7 +14,7 @@ buildGoModule (finalAttrs: {
     owner = "~anjan";
     repo = "mnc";
     rev = finalAttrs.version;
-    sha256 = "sha256-eCj7wmHxPF2j2x4yHKN7TE122TCv1++azgdoQArabBM=";
+    hash = "sha256-eCj7wmHxPF2j2x4yHKN7TE122TCv1++azgdoQArabBM=";
   };
 
   meta = {
diff --git a/pkgs/by-name/my/mymcplus/package.nix b/pkgs/by-name/my/mymcplus/package.nix
index 4e7ccc721b44..3ac0470f92c7 100644
--- a/pkgs/by-name/my/mymcplus/package.nix
+++ b/pkgs/by-name/my/mymcplus/package.nix
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "~thestr4ng3r";
     repo = "mymcplus";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-GFReOgM8zi5oyePpJm5HxtizUVqqUUINTRwyG/LGWB8=";
+    hash = "sha256-GFReOgM8zi5oyePpJm5HxtizUVqqUUINTRwyG/LGWB8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/op/openring/package.nix b/pkgs/by-name/op/openring/package.nix
index 6fa4c0f4e2a2..23de0f066af4 100644
--- a/pkgs/by-name/op/openring/package.nix
+++ b/pkgs/by-name/op/openring/package.nix
@@ -12,7 +12,7 @@ buildGoModule (finalAttrs: {
     owner = "~sircmpwn";
     repo = "openring";
     rev = finalAttrs.version;
-    sha256 = "sha256-BY2AtgZXzPLqHk3hd6D+XXbrwvWS9DNTKwLqsua/3uw=";
+    hash = "sha256-BY2AtgZXzPLqHk3hd6D+XXbrwvWS9DNTKwLqsua/3uw=";
   };
 
   vendorHash = "sha256-BbBTmkGyLrIWphXC+dBaHaVzHuXRZ+4N/Jt2k3nF7Z4=";
diff --git a/pkgs/by-name/ph/photon-rss/package.nix b/pkgs/by-name/ph/photon-rss/package.nix
index 1313c537a328..49876918d013 100644
--- a/pkgs/by-name/ph/photon-rss/package.nix
+++ b/pkgs/by-name/ph/photon-rss/package.nix
@@ -13,7 +13,7 @@ buildGoModule {
     owner = "~ghost08";
     repo = "photon";
     rev = "5d1f7dd8d0d526096886b03c7bc0ef56cbdd6d79";
-    sha256 = "sha256-2RSGLWfthcChd5YhDSBfLSch6wuTUv1Sh1f7flgzQwc=";
+    hash = "sha256-2RSGLWfthcChd5YhDSBfLSch6wuTUv1Sh1f7flgzQwc=";
   };
 
   buildInputs = [ libx11 ];
diff --git a/pkgs/by-name/pr/proycon-wayout/package.nix b/pkgs/by-name/pr/proycon-wayout/package.nix
index b71c13c8b768..a63395e60005 100644
--- a/pkgs/by-name/pr/proycon-wayout/package.nix
+++ b/pkgs/by-name/pr/proycon-wayout/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~proycon";
     repo = "wayout";
     rev = finalAttrs.version;
-    sha256 = "sha256-pxHz8y63xX9I425OG0jPvQVx4mAbTYHxVMMkfjZpURo=";
+    hash = "sha256-pxHz8y63xX9I425OG0jPvQVx4mAbTYHxVMMkfjZpURo=";
   };
 
   postPatch = ''
diff --git a/pkgs/by-name/se/senpai/package.nix b/pkgs/by-name/se/senpai/package.nix
index 9b93926a43f1..f40e75497cd9 100644
--- a/pkgs/by-name/se/senpai/package.nix
+++ b/pkgs/by-name/se/senpai/package.nix
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "~delthas";
     repo = "senpai";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-VjXgKdy4IpBhAP6uw/NtlexPki7nJzQi/HuY/+5lE/o=";
+    hash = "sha256-VjXgKdy4IpBhAP6uw/NtlexPki7nJzQi/HuY/+5lE/o=";
   };
 
   vendorHash = "sha256-4Ax9YVa9z1Unk3Z2iy9ZEqKjNmdgK0aF4GrD9ucXtjk=";
diff --git a/pkgs/by-name/so/somebar/package.nix b/pkgs/by-name/so/somebar/package.nix
index 97f314bb7ddc..4f90019fa8f1 100644
--- a/pkgs/by-name/so/somebar/package.nix
+++ b/pkgs/by-name/so/somebar/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~raphi";
     repo = "somebar";
     rev = finalAttrs.version;
-    sha256 = "sha256-PBxCy1dZrOL1nmhVDQozvF0XL79uKMhhERGNpPPzaRU=";
+    hash = "sha256-PBxCy1dZrOL1nmhVDQozvF0XL79uKMhhERGNpPPzaRU=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/sw/swayrbar/package.nix b/pkgs/by-name/sw/swayrbar/package.nix
index 20e86ec27e91..c8debb5954ba 100644
--- a/pkgs/by-name/sw/swayrbar/package.nix
+++ b/pkgs/by-name/sw/swayrbar/package.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "~tsdh";
     repo = "swayr";
     tag = "swayrbar-${finalAttrs.version}";
-    sha256 = "sha256-uT8MYgH9kANQ0t+7jqjOOvQIZf5ImdQruZLLlCejwcc=";
+    hash = "sha256-uT8MYgH9kANQ0t+7jqjOOvQIZf5ImdQruZLLlCejwcc=";
   };
 
   cargoHash = "sha256-Aj4U2xyfNhf3HDSEd1SQ5TyO2MXn2/hrfnG0ZayzMtU=";
diff --git a/pkgs/by-name/te/tessen/package.nix b/pkgs/by-name/te/tessen/package.nix
index ad6f72fa5d89..3aeabcab4117 100644
--- a/pkgs/by-name/te/tessen/package.nix
+++ b/pkgs/by-name/te/tessen/package.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation rec {
     owner = "~ayushnix";
     repo = "tessen";
     rev = "v${version}";
-    sha256 = "sha256-mVGsI1JBG7X8J7gqocdfxWuTVSZpxS23QPGHCUofvV8=";
+    hash = "sha256-mVGsI1JBG7X8J7gqocdfxWuTVSZpxS23QPGHCUofvV8=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/un/unflac/package.nix b/pkgs/by-name/un/unflac/package.nix
index 09e892a59b66..4f5ed0311940 100644
--- a/pkgs/by-name/un/unflac/package.nix
+++ b/pkgs/by-name/un/unflac/package.nix
@@ -14,7 +14,7 @@ buildGoModule (finalAttrs: {
     owner = "~ft";
     repo = "unflac";
     rev = finalAttrs.version;
-    sha256 = "sha256-1Mpo1eBjfAudl7Lc6DUstEnWlY6G4ZFT9jm9JoWxPlk=";
+    hash = "sha256-1Mpo1eBjfAudl7Lc6DUstEnWlY6G4ZFT9jm9JoWxPlk=";
   };
 
   vendorHash = "sha256-rq+qfUiR8WJRyoLH/UQVKAorDmrbhHfNYRz6bL4uub4=";
diff --git a/pkgs/by-name/wa/wayout/package.nix b/pkgs/by-name/wa/wayout/package.nix
index 58309d30badd..6591b3538aba 100644
--- a/pkgs/by-name/wa/wayout/package.nix
+++ b/pkgs/by-name/wa/wayout/package.nix
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "~shinyzenith";
     repo = "wayout";
     rev = finalAttrs.version;
-    sha256 = "sha256-EzRetxx0NojhBlBPwhQ7p9rGXDUBlocVqxcEVGIF3+0=";
+    hash = "sha256-EzRetxx0NojhBlBPwhQ7p9rGXDUBlocVqxcEVGIF3+0=";
   };
 
   cargoHash = "sha256-RiM9d/aOCnV0t13QQO1fdw+QPGMoF/EjIDA2uttjXcQ=";
diff --git a/pkgs/by-name/wl/wlclock/package.nix b/pkgs/by-name/wl/wlclock/package.nix
index cb4ac7f81de6..01155ff8177f 100644
--- a/pkgs/by-name/wl/wlclock/package.nix
+++ b/pkgs/by-name/wl/wlclock/package.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~leon_plickat";
     repo = "wlclock";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-aHA4kXHYH+KvAJSep5X3DqsiK6WFpXr3rGQl/KNiUcY=";
+    hash = "sha256-aHA4kXHYH+KvAJSep5X3DqsiK6WFpXr3rGQl/KNiUcY=";
   };
 
   depsBuildBuild = [
diff --git a/pkgs/by-name/wl/wlsunset/package.nix b/pkgs/by-name/wl/wlsunset/package.nix
index d2c35be33e9d..8e331b9a97b6 100644
--- a/pkgs/by-name/wl/wlsunset/package.nix
+++ b/pkgs/by-name/wl/wlsunset/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~kennylevinsen";
     repo = "wlsunset";
     rev = finalAttrs.version;
-    sha256 = "sha256-U/yROKkU9pOBLIIIsmkltF64tt5ZR97EAxxGgrFYwNg=";
+    hash = "sha256-U/yROKkU9pOBLIIIsmkltF64tt5ZR97EAxxGgrFYwNg=";
   };
 
   strictDeps = true;
diff --git a/pkgs/by-name/ww/wwcd/package.nix b/pkgs/by-name/ww/wwcd/package.nix
index f2350f8b2853..e84453e2793b 100644
--- a/pkgs/by-name/ww/wwcd/package.nix
+++ b/pkgs/by-name/ww/wwcd/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
     owner = "~bitfehler";
     repo = "wwcd";
     rev = "cdf70bb18dc60c66c074d4810cb37b9e697811e5";
-    sha256 = "sha256-laf1DEtdEs7q+rtp5Y5rb+7AGsKUv5T413CFWJiURWw=";
+    hash = "sha256-laf1DEtdEs7q+rtp5Y5rb+7AGsKUv5T413CFWJiURWw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
index d334afcb82f8..4eacdc712f03 100644
--- a/pkgs/development/python-modules/loca/default.nix
+++ b/pkgs/development/python-modules/loca/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     owner = "~cnx";
     repo = "loca";
     rev = version;
-    sha256 = "1l6jimw3wd81nz1jrzsfw1zzsdm0jm998xlddcqaq0h38sx69w8g";
+    hash = "sha256-D/FkukYDAqwwa412lFKVoDb9f+BO/yzDtwE1PniN0tA=";
   };
 
   nativeBuildInputs = [ flit-core ];
diff --git a/pkgs/development/python-modules/palace/default.nix b/pkgs/development/python-modules/palace/default.nix
index 55598a83ed44..94b1f228d953 100644
--- a/pkgs/development/python-modules/palace/default.nix
+++ b/pkgs/development/python-modules/palace/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "~cnx";
     repo = "palace";
     rev = version;
-    sha256 = "1z0m35y4v1bg6vz680pwdicm9ssryl0q6dm9hfpb8hnifmridpcj";
+    hash = "sha256-kt0Wc3XRQrSug6k2gwH1WetUWWz8AmT+Nm+FTXwZFfw=";
   };
 
   # Nix uses Release CMake configuration instead of what is assumed by palace.
