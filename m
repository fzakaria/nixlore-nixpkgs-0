From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirimod: 0-unstable-2026-08-02 -> 0-unstable-2026-09-19
Date: Tue, 22 Sep 2026 04:56:34 +0000
Message-ID: <565724.patch.0d24c428ec4a@nixpkgs.nixlore.dev>
In-Reply-To: <565724@nixpkgs.nixlore.dev>
References: <565724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565724/commits/0d24c428ec4a8e87623523ad86e91e842ddea9e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirimod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
index 18c69ab2ea1c..333c8660bf8a 100644
--- a/pkgs/by-name/ni/nirimod/package.nix
+++ b/pkgs/by-name/ni/nirimod/package.nix
@@ -13,7 +13,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "nirimod";
-  version = "0-unstable-2026-08-02";
+  version = "0-unstable-2026-09-19";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -21,8 +21,8 @@ python3Packages.buildPythonApplication {
   src = fetchFromGitHub {
     owner = "srinivasr";
     repo = "nirimod";
-    rev = "7a449c8451bd171d3c1d4281afc61f9d9f3ed86d";
-    hash = "sha256-taHvAqDjemBHzFYCXjAVD2xZbIdsQxcXXlPq6Ebbio4=";
+    rev = "e8517343f801e109817f43d34734bb50a91e9639";
+    hash = "sha256-BLjCRusVbxF/ZEnn2SkHSREjQnYWW9SP5kt1ZJLl4LU=";
   };
 
   build-system = [ python3Packages.hatchling ];
