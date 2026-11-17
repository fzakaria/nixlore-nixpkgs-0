From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-jsonschema: 0.38.0 -> 0.39.0
Date: Tue, 17 Nov 2026 21:20:09 +0000
Message-ID: <589641.patch.03025886ff42@nixpkgs.nixlore.dev>
In-Reply-To: <589641@nixpkgs.nixlore.dev>
References: <589641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589641/commits/03025886ff42336e3386b9cf0ba67da9542b5f7f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build on current staging-next.
Changelog: https://github.com/python-jsonschema/check-jsonschema/releases/tag/0.39.0
---
 pkgs/by-name/ch/check-jsonschema/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/check-jsonschema/package.nix b/pkgs/by-name/ch/check-jsonschema/package.nix
index 7b6c7c15de36..1a983b5e18d3 100644
--- a/pkgs/by-name/ch/check-jsonschema/package.nix
+++ b/pkgs/by-name/ch/check-jsonschema/package.nix
@@ -6,17 +6,17 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "check-jsonschema";
-  version = "0.38.0";
+  version = "0.39.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-jsonschema";
     repo = "check-jsonschema";
     tag = finalAttrs.version;
-    hash = "sha256-VmvcMHAROeIeGtUQhjxq/rdIzKOnjgXejbstHoA6Y14=";
+    hash = "sha256-sm/VOMLnlwUrHeil6FxWuU+aNLwxZGZ45FCp0e4/hHU=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ flit-core ];
 
   dependencies = with python3Packages; [
     ruamel-yaml
