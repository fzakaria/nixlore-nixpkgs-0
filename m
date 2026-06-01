From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cantools: 41.4.3 -> 45.1.0
Date: Mon, 01 Jun 2026 19:40:32 +0000
Message-ID: <526845.patch.1a5a84f504aa@nixpkgs.nixlore.dev>
In-Reply-To: <526845@nixpkgs.nixlore.dev>
References: <526845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526845/commits/1a5a84f504aa8b1ceb79feddb6206c09769e506b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cantools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
index c1fec10c3dd6..899ae98ddb8e 100644
--- a/pkgs/development/python-modules/cantools/default.nix
+++ b/pkgs/development/python-modules/cantools/default.nix
@@ -18,12 +18,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cantools";
-  version = "41.4.3";
+  version = "45.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-pGYo2pWo13KyNcaEhwyzLVNLl9LQ68erB5+E1N9aKeU=";
+    hash = "sha256-6hYZ89YQihw+zQ+ByVL/Lf/QI7JEcE9vehfE9NynX3M=";
   };
 
   build-system = [
