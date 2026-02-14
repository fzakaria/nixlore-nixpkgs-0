From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.tinyio: 0.2.0 -> 0.3.0
Date: Sat, 14 Feb 2026 19:06:22 +0000
Message-ID: <490474.patch.ad02bab8933a@nixpkgs.nixlore.dev>
In-Reply-To: <490474@nixpkgs.nixlore.dev>
References: <490474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490474/commits/ad02bab8933a46053f4089fa107ab48bf9a4ab34
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/patrick-kidger/tinyio/releases/tag/v0.3.0

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/tinyio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tinyio/default.nix b/pkgs/development/python-modules/tinyio/default.nix
index eff689b2d5ea..d969137dc5f0 100644
--- a/pkgs/development/python-modules/tinyio/default.nix
+++ b/pkgs/development/python-modules/tinyio/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "tinyio";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "tinyio";
     tag = "v${version}";
-    hash = "sha256-5Fk+/tT6mkyIosRKTFG5XuFtAM5wy3v0npiJjN47WV8=";
+    hash = "sha256-zAmsUe1fQeTxv0U++lU6abaP8YQMLlF3rkI7eyhTK0I=";
   };
 
   build-system = [
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Dead-simple event loop for Python";
     homepage = "https://github.com/patrick-kidger/tinyio";
-    changelog = "https://github.com/patrick-kidger/tinyio/releases/tag/v${version}";
+    changelog = "https://github.com/patrick-kidger/tinyio/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
