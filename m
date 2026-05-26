From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copywrite: 0.25.1 -> 0.25.3
Date: Tue, 26 May 2026 10:10:41 +0000
Message-ID: <524399.patch.f8c7f671aeb3@nixpkgs.nixlore.dev>
In-Reply-To: <524399@nixpkgs.nixlore.dev>
References: <524399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524399/commits/f8c7f671aeb3ea672afcd88d33b3522de477872f
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copywrite/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/copywrite/package.nix b/pkgs/by-name/co/copywrite/package.nix
index e032c9fbbd80..bcd1310142f6 100644
--- a/pkgs/by-name/co/copywrite/package.nix
+++ b/pkgs/by-name/co/copywrite/package.nix
@@ -9,21 +9,21 @@
 }:
 
 let
-  commitHash = "1ebda7ab9c9796369af484fccf4d3c54e7c97f5d"; # matches tag release
+  commitHash = "b3e6599f43beff698f471c6f46888045453fa030"; # matches tag release
   shortCommitHash = builtins.substring 0 7 commitHash;
 in
 buildGoModule (finalAttrs: {
   pname = "copywrite";
-  version = "0.25.1";
+  version = "0.25.3";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "copywrite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IRmcR2wQFoI7jDNY64ioRpTFNpyVKJlDq++DTeMNkMI=";
+    hash = "sha256-/ltP6ySkmeRQSmgTtF2Fa1RFbhFqiK9iI6ttKirweBk=";
   };
 
-  vendorHash = "sha256-+wgUT72LzGrn+rnEfRtJ9J0oLodhR52zbQ8sAd2BQvg=";
+  vendorHash = "sha256-tMKJGEAry9eL87y+yyEEQD4ZaDM573srNvAmAd59VwY=";
 
   ldflags = [
     "-s"
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
   env.CGO_ENABLED = 0;
 
   checkFlags = [
-    "-skip=Test_FormatCopyrightYears_AutoDetect" # depends on git metadata
+    "-skip=Test_FormatCopyrightYears_AutoDetect|Test_FormatCopyrightYearsForNewHeaders_AutoDetect" # depends on git metadata
   ];
 
   nativeBuildInputs = [ installShellFiles ];
