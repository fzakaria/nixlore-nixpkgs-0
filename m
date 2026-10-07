From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] python3Packages.internetarchive: 5.10.1 -> 5.11.1
Date: Wed, 07 Oct 2026 18:12:52 +0000
Message-ID: <571450.patch.d4315bfa22f0@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/d4315bfa22f0c4570979bb2486809f1d170c75ff
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jjjake/internetarchive/blob/v5.11.1/HISTORY.rst
---
 pkgs/development/python-modules/internetarchive/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/internetarchive/default.nix b/pkgs/development/python-modules/internetarchive/default.nix
index 2db98133d285..0eb3574e6c96 100644
--- a/pkgs/development/python-modules/internetarchive/default.nix
+++ b/pkgs/development/python-modules/internetarchive/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "internetarchive";
-  version = "5.10.1";
+  version = "5.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jjjake";
     repo = "internetarchive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OVjvx7Ne2NLXl5eA1HP89HyoTttR9XAx2AJdXiWMkqY=";
+    hash = "sha256-K7QTpC8DwRYLzGYu6LPNamleUCFv5os/WZ47WKHH4dA=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +42,7 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Tests require network access
     "test_get_item_with_kwargs"
+    "test_get_item_request_kwargs_timeout"
     "test_upload"
     "test_upload_metadata"
     "test_upload_queue_derive"
