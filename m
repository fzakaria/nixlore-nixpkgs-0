From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-alertmanager: 0.8.0 -> 0.9.0
Date: Thu, 14 Aug 2025 10:23:46 +0000
Message-ID: <433623.patch.71509b203f2e@nixpkgs.nixlore.dev>
In-Reply-To: <433623@nixpkgs.nixlore.dev>
References: <433623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433623/commits/71509b203f2eb847953eaa8b74e27a289ca1497b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaywink/matrix-alertmanager/compare/v0.8.0...v0.9.0
Changelog: https://github.com/jaywink/matrix-alertmanager/releases/tag/v0.9.0
(cherry picked from commit d687cdb8697097b99d209d5c7f361d7350d1680c)
---
 pkgs/by-name/ma/matrix-alertmanager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-alertmanager/package.nix b/pkgs/by-name/ma/matrix-alertmanager/package.nix
index f528d8539862..945257620cff 100644
--- a/pkgs/by-name/ma/matrix-alertmanager/package.nix
+++ b/pkgs/by-name/ma/matrix-alertmanager/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage rec {
   pname = "matrix-alertmanager";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "jaywink";
     repo = "matrix-alertmanager";
     rev = "v${version}";
-    hash = "sha256-GwASazYgZTYrMn696VL+JKEjECoCKxr2VWj2zae8U/E=";
+    hash = "sha256-t5e9UfRtt1OzxEXuMkPLW352BbAVSLEt26fo5YppQQc=";
   };
 
   postPatch = ''
@@ -21,7 +21,7 @@ buildNpmPackage rec {
     mv package.json.tmp package.json
   '';
 
-  npmDepsHash = "sha256-LCbImn0EGbTtB30IjLU+tjP38BQdk5Wozsl3EgOrcs8=";
+  npmDepsHash = "sha256-4UYX9ndqecr06/gZeouzrDss6568jBXY1ypcVX7DEVk=";
 
   dontNpmBuild = true;
 
