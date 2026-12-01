From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coiled: 1.135.6 -> 1.135.7
Date: Tue, 01 Dec 2026 21:49:52 +0000
Message-ID: <596298.patch.4e00e5db9d38@nixpkgs.nixlore.dev>
In-Reply-To: <596298@nixpkgs.nixlore.dev>
References: <596298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596298/commits/4e00e5db9d38900a5fa85b5ba09fe66d4154813a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coiled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
index 06f8b5ebc03a..b308356df457 100644
--- a/pkgs/development/python-modules/coiled/default.nix
+++ b/pkgs/development/python-modules/coiled/default.nix
@@ -39,12 +39,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coiled";
-  version = "1.135.6";
+  version = "1.135.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-wnD0wa0PVOiuS9LfFtWcfOSjUMnmyy485lc7P3PoGsg=";
+    hash = "sha256-wCLY3ZsmSZ09of4gAyqqBJ0T5/fwFEY9eAIhI5molJg=";
   };
 
   build-system = [
