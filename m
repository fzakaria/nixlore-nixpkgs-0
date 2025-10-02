From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] gaphor: 3.1.0 -> 3.2.0
Date: Thu, 02 Oct 2025 04:26:55 +0000
Message-ID: <447898.patch.aa506faf6cda@nixpkgs.nixlore.dev>
In-Reply-To: <447898@nixpkgs.nixlore.dev>
References: <447898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447898/commits/aa506faf6cda2eafda028427672dd1bc9b80fccf
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gaphor/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gaphor/package.nix b/pkgs/by-name/ga/gaphor/package.nix
index 31d78a408a48..22db18b93e29 100644
--- a/pkgs/by-name/ga/gaphor/package.nix
+++ b/pkgs/by-name/ga/gaphor/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "gaphor";
-  version = "3.1.0";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gaphor";
     repo = "gaphor";
     tag = version;
-    hash = "sha256-0xivimpYM1gwOO2QrovYiJPNUfuGclr+F/WyHLNl+jw=";
+    hash = "sha256-0Z0RFQrN2g0beV2konZBfMroeNtbT+sPRsWlRvQFYBk=";
   };
 
   pythonRelaxDeps = [
@@ -106,7 +106,6 @@ python3Packages.buildPythonApplication rec {
     "gaphor/diagram/tools/tests"
     "gaphor/plugins/console/tests"
     "gaphor/ui/tests"
-    "gaphor/plugins/errorreports/tests" # Removed in next version
     "gaphor/tests/test_application.py"
     "tests/*"
   ];
