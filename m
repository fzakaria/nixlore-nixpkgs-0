From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.siphashc: 2.8 -> 2.9.1
Date: Sun, 25 Oct 2026 11:45:37 +0000
Message-ID: <578763.patch.8d64d9c53477@nixpkgs.nixlore.dev>
In-Reply-To: <578763@nixpkgs.nixlore.dev>
References: <578763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578763/commits/8d64d9c53477027c96e4ee4df6f754670cfbe2e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/siphashc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/siphashc/default.nix b/pkgs/development/python-modules/siphashc/default.nix
index 55ef3e92672e..fdd96d5b732b 100644
--- a/pkgs/development/python-modules/siphashc/default.nix
+++ b/pkgs/development/python-modules/siphashc/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "siphashc";
-  version = "2.8";
+  version = "2.9.1";
   pyproject = true;
   build-system = [ setuptools ];
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "siphashc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZlTBDsb8g04PJe7vQ5AJ0Ndp1CJsN+/R8kM6xA+EtFM=";
+    hash = "sha256-z0tLAo1mcbC4A/hPBcN6SyvzTpHiigMeqHSaOhSjqbY=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
