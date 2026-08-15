From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.knowit: 0.5.11 -> 0.6.1
Date: Sat, 15 Aug 2026 11:32:24 +0000
Message-ID: <552953.patch.e3128c8fcefd@nixpkgs.nixlore.dev>
In-Reply-To: <552953@nixpkgs.nixlore.dev>
References: <552953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552953/commits/e3128c8fcefd43f3246f1e05d0bffbd01ac938f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/knowit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
index c4c49ebddf0f..d253f9b7fc25 100644
--- a/pkgs/development/python-modules/knowit/default.nix
+++ b/pkgs/development/python-modules/knowit/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "knowit";
-  version = "0.5.11";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "knowit";
     tag = version;
-    hash = "sha256-JqzCLdXEWZyvqXpeTJRW0zhY+wVcHLuBYrJbuSqfgkg=";
+    hash = "sha256-krrAeroM1eQZXi2onV4FdrKIQdPLkZS+/ypyY0Kc+Pw=";
   };
 
   matroska_test_zip = fetchzip {
