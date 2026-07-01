From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gftools: 0.9.995 -> 0.9.996
Date: Wed, 01 Jul 2026 16:45:47 +0000
Message-ID: <537494.patch.796c8261f4ad@nixpkgs.nixlore.dev>
In-Reply-To: <537494@nixpkgs.nixlore.dev>
References: <537494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537494/commits/796c8261f4ad2efdbd48064e424279b62d83728a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/gftools/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index 72bbfd772b87..faa24be9b3d7 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -8,15 +8,12 @@
   absl-py,
   afdko,
   axisregistry,
-  babelfont,
   beautifulsoup4,
   black,
   brotli,
-  bumpfontversion,
   coreutils,
   diffenator2,
   ffmpeg-python,
-  font-v,
   fontbakery,
   fontfeatures,
   fontmake,
@@ -44,8 +41,6 @@
   requests,
   rich,
   ruamel-yaml,
-  skia-pathops,
-  statmake,
   strictyaml,
   tabulate,
   ttfautohint-py,
@@ -62,14 +57,14 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.9.995";
+  version = "0.9.996";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-XnlA5u6GP8K+xxazfxMrh16Utxs9uhfxoZFV81yFOfA=";
+    hash = "sha256-8tz6xsDtjJMa5Vnpv69BbcmGtDHp6eFlryAtO1zKyDs=";
   };
 
   postPatch = ''
@@ -131,12 +126,9 @@ buildPythonPackage rec {
     absl-py
     afdko
     axisregistry
-    babelfont
     beautifulsoup4
     brotli
-    bumpfontversion
     ffmpeg-python
-    font-v
     fontfeatures
     fontmake
     fonttools
@@ -158,8 +150,6 @@ buildPythonPackage rec {
     requests
     rich
     ruamel-yaml
-    skia-pathops
-    statmake
     strictyaml
     tabulate
     ttfautohint-py
