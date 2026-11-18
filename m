From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-duo: 10.1.0 -> 10.4.0
Date: Wed, 18 Nov 2026 16:17:46 +0000
Message-ID: <589981.patch.7236a6a9f896@nixpkgs.nixlore.dev>
In-Reply-To: <589981@nixpkgs.nixlore.dev>
References: <589981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589981/commits/7236a6a9f896466d1bde80883efd24205ce406aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-duo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index 272f9b9366f0..68505e9ab185 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gitlab-duo";
-  version = "10.1.0";
+  version = "10.4.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "editor-extensions";
     repo = "gitlab-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ufVc46/cWLmK4UDReXF33JirWh9jIlkCzzjNhoqqGG0=";
+    hash = "sha256-7K2TxFszc/FiWkSP1cdknO8SUos7wkxggGVPNMI0iP4=";
   };
 
   # Upstream migrated from npm to bun (bun.lock) in v8.90.0. Vendor the fully
@@ -68,7 +68,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Required: keeping store paths out of the FOD output keeps the hash stable.
     dontFixup = true;
 
-    outputHash = "sha256-RsU6zUeXtadjn2T1BS9qVUQJHO8OhsiasFQTGOJ6FUo=";
+    outputHash = "sha256-6ZKPnnAqfCcAwm29GOWGvk2QNOqPXf5F1sKyW0/bTgM=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
