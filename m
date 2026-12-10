From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] gitlab-duo: 10.4.0 -> 10.9.0
Date: Thu, 10 Dec 2026 17:36:03 +0000
Message-ID: <600436.patch.af945956dec7@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/af945956dec78592063c5ee5db7f844b738a6e63
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitlab-duo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitlab-duo/package.nix b/pkgs/by-name/gi/gitlab-duo/package.nix
index f8567a398b10..cc90c0c66de8 100644
--- a/pkgs/by-name/gi/gitlab-duo/package.nix
+++ b/pkgs/by-name/gi/gitlab-duo/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "gitlab-duo";
-  version = "10.4.0";
+  version = "10.9.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "editor-extensions";
     repo = "gitlab-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7K2TxFszc/FiWkSP1cdknO8SUos7wkxggGVPNMI0iP4=";
+    hash = "sha256-fWqB8TfW+jbSRrkH4VqQv2eG0i7wMCHXdYCYRqixtbA=";
   };
 
   # Upstream migrated from npm to bun (bun.lock) in v8.90.0. Vendor the fully
@@ -69,7 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Required: keeping store paths out of the FOD output keeps the hash stable.
     dontFixup = true;
 
-    outputHash = "sha256-4hrmXZNKq/G9OVeWIuTLiDIw8Hf5G4LWTa+QNnQ3TfU=";
+    outputHash = "sha256-qWEKRLUlhXeZjA6AoEIyBL3bV42lNtiv+FE5Iykqb1Y=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
