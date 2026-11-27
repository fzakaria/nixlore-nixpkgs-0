From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.3 -> 0.1.4
Date: Fri, 27 Nov 2026 23:04:19 +0000
Message-ID: <594373.patch.8a86b384f93b@nixpkgs.nixlore.dev>
In-Reply-To: <594373@nixpkgs.nixlore.dev>
References: <594373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594373/commits/8a86b384f93b9853968efb7e39b06d64a59a5887
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zensical/zensical/compare/v0.1.3...v0.1.4

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.4
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 6a5a818d9f15..42aaff83221f 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-NcUV63x+rzzhsryIPBUfHNcJiSADCuNC9K0ANV+UxXs=";
+    hash = "sha256-qic5pSbs3sJrf/xtyuM6hCtgXUyY0BSBWXLFyZNW4sA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-eFFNd/jJ8l4a6sxisiunGZp+6wLh8VhPT31jO0btgts=";
+    hash = "sha256-ct3uJpuPwESgOCDVKHI+OKlVMGf9U9TZRClhBFOHHls=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -46,13 +46,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.43";
+    version = "0.0.44";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-T5ZrxjD1A8gbUMReIzKgobH1ZtiXOK6ytBMILWuvduo=";
+      hash = "sha256-Enls7Pd00isYrIHamJUpY4R40ZKpmQlD5C0qLJtqWwI=";
     };
     build-system = [ hatchling ];
   });
