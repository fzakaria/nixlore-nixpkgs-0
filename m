From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.4.1 -> 2.4.4
Date: Wed, 02 Dec 2026 19:49:26 +0000
Message-ID: <596779.patch.bcd47c2a306b@nixpkgs.nixlore.dev>
In-Reply-To: <596779@nixpkgs.nixlore.dev>
References: <596779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596779/commits/bcd47c2a306ba19d8234b8afc9b264ff9cdd4797
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.4.4
Diff: https://github.com/anomalyco/opencode/compare/v2.4.1...v2.4.4
---
 pkgs/by-name/op/opencode/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 4035d8dd9882..a14eaff444f6 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -92,9 +92,9 @@ let
 
       outputHash =
         if stdenv.hostPlatform.isLinux then
-          "sha256-6YbmA85jk5ag43cukmb+XNTEmxijyXZQ6SA8fFNa9Ks="
+          "sha256-q3pemJYjyP+n7zkOZt7jPHy5or7G4uutAvBjjD3lKw8="
         else if stdenv.hostPlatform.isDarwin then
-          "sha256-mQv7N7CZvutyXspDj1pfQi2PDFb0Shq4veRDyr34orA="
+          "sha256-o6JmQHo0vPUBdTmC4Fg/VdF+ao+J6Y85ynQQjxYF0a8="
         else
           throw "Unsupported platform";
       outputHashMode = "recursive";
@@ -102,7 +102,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.4.1";
+  version = "2.4.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0bgTMqKMooQZ2MO8O64uvp/XI0NluBvmxR+wKXMUScI=";
+    hash = "sha256-EmFXHFviCxOLNTcOCof6dlLUsSCjni2cu1Ecf21TR5g=";
   };
 
   postPatch =
