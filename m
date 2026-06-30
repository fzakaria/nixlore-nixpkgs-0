From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.discid: 1.4.0 -> 1.4.2
Date: Tue, 30 Jun 2026 11:40:14 +0000
Message-ID: <537018.patch.0be63e5872aa@nixpkgs.nixlore.dev>
In-Reply-To: <537018@nixpkgs.nixlore.dev>
References: <537018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537018/commits/0be63e5872aaadd1d3a2efc50a7eddea940afd38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/discid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
index 622d45e84f73..711d67bdcd92 100644
--- a/pkgs/development/python-modules/discid/default.nix
+++ b/pkgs/development/python-modules/discid/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "discid";
-  version = "1.4.0";
+  version = "1.4.2";
   pyproject = true;
 
   outputs = [
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-UP09tEXK60S593Y3d+1JaIw89GM9qZ00DCW5GUlrqLU=";
+    sha256 = "sha256-DLtLlpScaMvGPJ/EWF75t+wrnTniO84LTbXWHG97geY=";
   };
 
   build-system = [
