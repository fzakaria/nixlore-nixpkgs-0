From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.b2sdk: 2.12.0 -> 2.13.6
Date: Thu, 17 Sep 2026 08:22:17 +0000
Message-ID: <564142.patch.b0442b96cc64@nixpkgs.nixlore.dev>
In-Reply-To: <564142@nixpkgs.nixlore.dev>
References: <564142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564142/commits/b0442b96cc6437026aa65a4be8e9351873ae97f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/b2sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index a4ce5729d8a7..f033526582c3 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "b2sdk";
-  version = "2.12.0";
+  version = "2.13.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Backblaze";
     repo = "b2-sdk-python";
     tag = "v${version}";
-    hash = "sha256-JzJ83+W9k5ys8dj0Q3X4MY+GH4m8/crvKmeQKOttspM=";
+    hash = "sha256-32jIdikavjQQ3jjzOOWSWUyNcZz2LJ02zAZwvhzmQH4=";
   };
 
   build-system = [
