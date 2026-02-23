From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sphinx-tabs: 3.4.7 -> 3.4.7-unstable-2026-01-24
Date: Mon, 23 Feb 2026 18:42:40 +0000
Message-ID: <493406.patch.0ab28d2981c5@nixpkgs.nixlore.dev>
In-Reply-To: <493406@nixpkgs.nixlore.dev>
References: <493406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493406/commits/0ab28d2981c5c3ca69b55cf3bd2ece02cc4e1020
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/executablebooks/sphinx-tabs/compare/v3.4.7...d613cb7b6bff083227e35e9b3a4c56b24f6c6ad4
---
 pkgs/development/python-modules/sphinx-tabs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-tabs/default.nix b/pkgs/development/python-modules/sphinx-tabs/default.nix
index 6360e943dd6b..dc2677f13bf1 100644
--- a/pkgs/development/python-modules/sphinx-tabs/default.nix
+++ b/pkgs/development/python-modules/sphinx-tabs/default.nix
@@ -17,9 +17,9 @@
   beautifulsoup4,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "sphinx-tabs";
-  version = "3.4.7";
+  version = "3.4.7-unstable-2026-01-24";
   pyproject = true;
 
   outputs = [
@@ -30,8 +30,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "sphinx-tabs";
-    tag = "v${version}";
-    hash = "sha256-bJXm3qMT1y7NqUA0iiEUA+USTWHxdV8tbEEiDrQKk1U=";
+    rev = "d613cb7b6bff083227e35e9b3a4c56b24f6c6ad4";
+    hash = "sha256-aYlc9bs37Mu4Beuggx0dgVdoRa+X65oDNnYg3Wa4dgc=";
   };
 
   nativeBuildInputs = [
