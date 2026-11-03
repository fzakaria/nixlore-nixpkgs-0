From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ouman-eh-800-api: 1.1.0 -> 2.0.0
Date: Tue, 03 Nov 2026 22:53:14 +0000
Message-ID: <582867.patch.418ac3023b5a@nixpkgs.nixlore.dev>
In-Reply-To: <582867@nixpkgs.nixlore.dev>
References: <582867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582867/commits/418ac3023b5ac05c35c7ced6c478924fe9c688c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ouman-eh-800-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ouman-eh-800-api/default.nix b/pkgs/development/python-modules/ouman-eh-800-api/default.nix
index 95f65236398a..1da8fdc5a15c 100644
--- a/pkgs/development/python-modules/ouman-eh-800-api/default.nix
+++ b/pkgs/development/python-modules/ouman-eh-800-api/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ouman-eh-800-api";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Markus98";
     repo = "ouman-eh-800-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NJvUNEhMreUNbeLhaYwSaAzCR9Ryj3vrZc838nRZoCs=";
+    hash = "sha256-LISpFmIm0xuFO3FH5nRfGpg0YonAiRHE5YlNLQ+A7TU=";
   };
 
   postPatch = ''
