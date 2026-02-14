From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.templateflow: 25.0.4 -> 25.1.1
Date: Sat, 14 Feb 2026 19:06:09 +0000
Message-ID: <490474.patch.dd895dc2768f@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/dd895dc2768fc55e2b11afbdb651176681b12251
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/templateflow/python-client/releases/tag/25.1.1

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/templateflow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/templateflow/default.nix b/pkgs/development/python-modules/templateflow/default.nix
index 63bacf94a65b..46f042389249 100644
--- a/pkgs/development/python-modules/templateflow/default.nix
+++ b/pkgs/development/python-modules/templateflow/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "templateflow";
-  version = "25.0.4";
+  version = "25.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "templateflow";
     repo = "python-client";
     tag = version;
-    hash = "sha256-7N8JJAJwnmesQIoZttcphmUW5HLEi8Rxv70MGNjOO98=";
+    hash = "sha256-QkscrnSURUnZp+42dtVK++EHbHklmWRixpDRhNhHM50=";
   };
 
   build-system = [
