From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filecheck: 1.0.2 -> 1.0.3
Date: Thu, 21 Aug 2025 16:13:28 +0000
Message-ID: <435605.patch.56c38669fd4e@nixpkgs.nixlore.dev>
In-Reply-To: <435605@nixpkgs.nixlore.dev>
References: <435605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435605/commits/56c38669fd4e8a6f0093486ab3617b5f1ec6b181
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filecheck/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/filecheck/default.nix b/pkgs/development/python-modules/filecheck/default.nix
index c815fc4e6243..f579cb0bf89f 100644
--- a/pkgs/development/python-modules/filecheck/default.nix
+++ b/pkgs/development/python-modules/filecheck/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "filecheck";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AntonLydike";
     repo = "filecheck";
     tag = "v${version}";
-    hash = "sha256-73HQ8dGp52+SyuwacthCjSQsA5v3LU49sabI066wuwU=";
+    hash = "sha256-oOGQIEPIHL4xQRVKOw+8Z8QSowXlavVnck+IOWA9qd8=";
   };
 
   build-system = [ poetry-core ];
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "filecheck" ];
 
   meta = with lib; {
-    changelog = "https://github.com/antonlydike/filecheck/releases/tag/v${version}";
+    changelog = "https://github.com/antonlydike/filecheck/releases/tag/${src.tag}";
     homepage = "https://github.com/antonlydike/filecheck";
     license = licenses.asl20;
     description = "Python-native clone of LLVMs FileCheck tool";
