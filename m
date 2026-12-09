From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zensical: 0.1.4 -> 0.1.6
Date: Wed, 09 Dec 2026 03:40:25 +0000
Message-ID: <599684.patch.395f6e5ef55f@nixpkgs.nixlore.dev>
In-Reply-To: <599684@nixpkgs.nixlore.dev>
References: <599684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599684/commits/395f6e5ef55f5c127feb841510dcf78fd47a544f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zensical/zensical/compare/v0.1.4...v0.1.6

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.6
---
 pkgs/development/python-modules/zensical/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 42aaff83221f..270d2c0218af 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -24,19 +24,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.1.4";
+  version = "0.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zensical";
     repo = "zensical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qic5pSbs3sJrf/xtyuM6hCtgXUyY0BSBWXLFyZNW4sA=";
+    hash = "sha256-o3MYMbEvVhm4vLBA776RTEErVqBO5CRXSk/+a9dE29M=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ct3uJpuPwESgOCDVKHI+OKlVMGf9U9TZRClhBFOHHls=";
+    hash = "sha256-5QUr/cJe02Avi42gX+kWM7T8zkE/ZyGiL0Jn1yHQVJA=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -46,13 +46,13 @@ buildPythonPackage (finalAttrs: {
 
   ui = buildPythonPackage (finalAttrs: {
     pname = "zensical-ui";
-    version = "0.0.44";
+    version = "0.0.45";
     pyproject = true;
     src = fetchFromGitHub {
       owner = "zensical";
       repo = "ui";
       rev = "v${finalAttrs.version}";
-      hash = "sha256-Enls7Pd00isYrIHamJUpY4R40ZKpmQlD5C0qLJtqWwI=";
+      hash = "sha256-gOtf3vmgMizODby7fw6rbzdJ3ZutvNOaQP4vhEFDJF8=";
     };
     build-system = [ hatchling ];
   });
