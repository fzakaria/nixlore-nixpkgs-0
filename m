From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mistralai: 3.6.0 -> 3.7.0
Date: Tue, 03 Nov 2026 11:56:13 +0000
Message-ID: <582655.patch.dfba2fa96e2f@nixpkgs.nixlore.dev>
In-Reply-To: <582655@nixpkgs.nixlore.dev>
References: <582655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582655/commits/dfba2fa96e2f45b673c0cdd8717b67219500e0bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistralai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 0e32469df6c2..2c151f65afe1 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mistralai";
-  version = "3.6.0";
+  version = "3.7.0";
   pyproject = true;
   __structuredAttrs = true;
 
   # Upstream stopped tagging releases on GitHub after v3.2.0
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-HNEw2gGXnY7Nw3Soi7eogFJLMYor40tuaQE8ozHenXA=";
+    hash = "sha256-l8xSW43clvuLW7CPRm3T0i+QTyHd/kUQPadsJf5gG/I=";
   };
 
   build-system = [
