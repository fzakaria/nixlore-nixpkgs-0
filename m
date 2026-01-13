From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/4]_flood-for-transmission:_2025-07-19T10-51-22_?= =?utf-8?q?=E2=86=92_1.0.1?=
Date: Tue, 13 Jan 2026 04:27:14 +0000
Message-ID: <479566.patch.005b3d5dd7fd@nixpkgs.nixlore.dev>
In-Reply-To: <479566@nixpkgs.nixlore.dev>
References: <479566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479566/commits/005b3d5dd7fd3f1d0e92d8e775f887cb978dbe60
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/johman10/flood-for-transmission/releases/tag/v1.0.1
- https://github.com/johman10/flood-for-transmission/releases/tag/v1.0.0
---
 pkgs/by-name/fl/flood-for-transmission/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flood-for-transmission/package.nix b/pkgs/by-name/fl/flood-for-transmission/package.nix
index ab366845f429..a58982ca8f5d 100644
--- a/pkgs/by-name/fl/flood-for-transmission/package.nix
+++ b/pkgs/by-name/fl/flood-for-transmission/package.nix
@@ -8,16 +8,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "flood-for-transmission";
-  version = "2025-07-19T10-51-22";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "johman10";
     repo = "flood-for-transmission";
-    tag = finalAttrs.version;
-    hash = "sha256-2oHEVvZZcxH9RBKreaiwFKp7Iu5ijYdpXdgVknCxwKw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-c1K7ldraw9lzVtABz39B9569jHEuo6N3Iy8aCCfBOXE=";
   };
 
-  npmDepsHash = "sha256-IUdsUGsm6yAbXqf4UGkz1VPa366TnWsTakkbywbLeTU=";
+  npmDepsHash = "sha256-yD9VwnAqE+k2/Z60YdJD6F1f4Cn3fcROCTopDq+DUWU=";
 
   strictDeps = true;
 
