From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hunspellDictsChromium: 145.0.7632.45 -> 156.0.8078.84
Date: Fri, 30 Oct 2026 01:25:25 +0000
Message-ID: <580768.patch.6edc3281075e@nixpkgs.nixlore.dev>
In-Reply-To: <580768@nixpkgs.nixlore.dev>
References: <580768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580768/commits/6edc3281075ea4ee0354ffebb6d85986914ae14c
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/dictionaries-chromium.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
index d2bc1e74082c..8ecb74433451 100644
--- a/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
+++ b/pkgs/by-name/hu/hunspell/dictionaries-chromium.nix
@@ -13,12 +13,12 @@ let
     }:
     stdenv.mkDerivation {
       pname = "hunspell-dict-${shortName}-chromium";
-      version = "145.0.7632.45";
+      version = "156.0.8078.84";
 
       src = fetchgit {
         url = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries";
-        rev = "cccf64a8acc951afe3f47fee023908e55699bc58";
-        hash = "sha256-mYDPXa64IOKLMNiBiMqDrQMR7gDPI+vdyVc+M7E+ddc=";
+        rev = "cee14e319bb7603a1157bb4d1e216be64ee82b77";
+        hash = "sha256-9ySOaTS70biP/2tnlby6+L755TRuPIM4lL64aE2E/l4=";
       };
 
       dontBuild = true;
@@ -64,14 +64,14 @@ rec {
   en_US = en-us;
   en-us = mkDictFromChromium {
     shortName = "en-us";
-    dictFileName = "en-US-10-1.bdic";
+    dictFileName = "en-US-10-2.bdic";
     shortDescription = "English (United States)";
   };
 
   en_GB = en-gb;
   en-gb = mkDictFromChromium {
     shortName = "en-gb";
-    dictFileName = "en-GB-10-1.bdic";
+    dictFileName = "en-GB-10-2.bdic";
     shortDescription = "English (United Kingdom)";
   };
 
