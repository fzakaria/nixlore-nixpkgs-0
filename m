From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-duo: 10.4.0 -> 10.5.0
Date: Sun, 29 Nov 2026 23:59:16 +0000
Message-ID: <595302.patch.63af44f97a99@nixpkgs.nixlore.dev>
In-Reply-To: <595302@nixpkgs.nixlore.dev>
References: <595302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595302/commits/63af44f97a994dc5ef615fa6c4e178eb7bae762a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-duo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index 68505e9ab185..9451a4a7b348 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gitlab-duo";
-  version = "10.4.0";
+  version = "10.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "editor-extensions";
     repo = "gitlab-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7K2TxFszc/FiWkSP1cdknO8SUos7wkxggGVPNMI0iP4=";
+    hash = "sha256-4kgJkgIYiF1+yav53A1LJuwrujj6ywHzbdy0Z1z2iKk=";
   };
 
   # Upstream migrated from npm to bun (bun.lock) in v8.90.0. Vendor the fully
@@ -68,7 +68,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Required: keeping store paths out of the FOD output keeps the hash stable.
     dontFixup = true;
 
-    outputHash = "sha256-6ZKPnnAqfCcAwm29GOWGvk2QNOqPXf5F1sKyW0/bTgM=";
+    outputHash = "sha256-9elO1/102Uf4hTQfoxgiNdFukHD2YnRdFMWvw+7KOws=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
