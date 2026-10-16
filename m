From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coiled: 1.135.4 -> 1.135.6
Date: Fri, 16 Oct 2026 11:17:44 +0000
Message-ID: <574803.patch.ee7c160c700a@nixpkgs.nixlore.dev>
In-Reply-To: <574803@nixpkgs.nixlore.dev>
References: <574803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574803/commits/ee7c160c700adcd91d7a2ec50d9390801b3876c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coiled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coiled/default.nix b/pkgs/development/python-modules/coiled/default.nix
index 9a0d1852f8b0..80a9abcaa41b 100644
--- a/pkgs/development/python-modules/coiled/default.nix
+++ b/pkgs/development/python-modules/coiled/default.nix
@@ -39,13 +39,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "coiled";
-  version = "1.135.4";
+  version = "1.135.6";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-o9u/qVECGK/E0AnBwSYv2BYmmejk+zUHnTL+FCJOU/A=";
+    hash = "sha256-wnD0wa0PVOiuS9LfFtWcfOSjUMnmyy485lc7P3PoGsg=";
   };
 
   build-system = [
