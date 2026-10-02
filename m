From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-cli: 0.12.0 -> 0.13.0
Date: Fri, 02 Oct 2026 14:43:01 +0000
Message-ID: <569472.patch.10352eb0fd98@nixpkgs.nixlore.dev>
In-Reply-To: <569472@nixpkgs.nixlore.dev>
References: <569472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569472/commits/10352eb0fd98365385ad03a86a7d99692187df32
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add SubhrajyotiSen as a maintainer
---
 pkgs/by-name/ko/kotlin-cli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
index 203541a40c2a..5b8f8b344f5a 100644
--- a/pkgs/by-name/ko/kotlin-cli/package.nix
+++ b/pkgs/by-name/ko/kotlin-cli/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kotlin-cli";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchurl {
     url = "https://packages.jetbrains.team/maven/p/amper/amper/org/jetbrains/kotlin/kotlin-cli/${finalAttrs.version}/kotlin-cli-${finalAttrs.version}-dist.tgz";
-    hash = "sha256-YmstbodTrXW0sCFE5ZfS9EHdlAeUvlEDNSry6ADk4T4=";
+    hash = "sha256-+oK5hy3PoE0myPgA8z1ZfJn7/9dHoOm7zjqeRCSzpYg=";
   };
   sourceRoot = ".";
   dontBuild = true;
@@ -54,7 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Kotlin Toolchain CLI";
     homepage = "https://github.com/JetBrains/kotlin-toolchain";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.dshatz ];
+    maintainers = with lib.maintainers; [
+      dshatz
+      SubhrajyotiSen
+    ];
     platforms = jre.meta.platforms;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
     mainProgram = "kotlin";
