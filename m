From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cldr-annotations: 48.2 -> 49
Date: Fri, 23 Oct 2026 18:53:48 +0000
Message-ID: <577988.patch.bd4d17c6ba6f@nixpkgs.nixlore.dev>
In-Reply-To: <577988@nixpkgs.nixlore.dev>
References: <577988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577988/commits/bd4d17c6ba6f549e631001f01fb7729c1be2be5c
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://cldr.unicode.org/downloads/cldr-49
---
 pkgs/by-name/cl/cldr-annotations/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cldr-annotations/package.nix b/pkgs/by-name/cl/cldr-annotations/package.nix
index 44c702591f30..8a23f0b581ec 100644
--- a/pkgs/by-name/cl/cldr-annotations/package.nix
+++ b/pkgs/by-name/cl/cldr-annotations/package.nix
@@ -6,12 +6,12 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cldr-annotations";
-  version = "48.2";
+  version = "49";
 
   src = fetchzip {
     url = "https://unicode.org/Public/cldr/${version}/cldr-common-${version}.zip";
     stripRoot = false;
-    hash = "sha256-fFSLvhND8lg9gQFsrP3XScpSsGwCWWjuLhN22gQSVNs=";
+    hash = "sha256-s0nDPUMwP/DgeL7PdeKyFASAU8hTHw644qPWrl+F6zw=";
   };
 
   installPhase = ''
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    description = "Names and keywords for Unicode characters from the Common Locale Data Repository";
+    description = "Names and keywords for Unicode characters from the Common Locale Data & Rules";
     homepage = "https://cldr.unicode.org";
     license = lib.licenses.unicode-30;
     platforms = lib.platforms.all;
