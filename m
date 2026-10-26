From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vtherm-api: 0.5.0 -> 0.6.2
Date: Mon, 26 Oct 2026 16:32:57 +0000
Message-ID: <579295.patch.7c6a63a2db0c@nixpkgs.nixlore.dev>
In-Reply-To: <579295@nixpkgs.nixlore.dev>
References: <579295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579295/commits/7c6a63a2db0cd1bdcdabde2c967c15a838b6150b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vtherm-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vtherm-api/default.nix b/pkgs/development/python-modules/vtherm-api/default.nix
index e06be649cc40..5bbf2a1c125d 100644
--- a/pkgs/development/python-modules/vtherm-api/default.nix
+++ b/pkgs/development/python-modules/vtherm-api/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vtherm-api";
-  version = "0.5.0";
+  version = "0.6.2";
   pyproject = true;
 
   disabled = python.version != home-assistant.python3Packages.python.version;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "jmcollin78";
     repo = "vtherm_api";
     tag = finalAttrs.version;
-    hash = "sha256-lhESu3rAvlbTYV2O3d3oTZiiwbzXzumqUvNNptpgsT8=";
+    hash = "sha256-XiomlTJz7+9yjdfc/1BszMmBWizD5ZzGxBNcPnUDFkA=";
   };
 
   build-system = [ setuptools ];
