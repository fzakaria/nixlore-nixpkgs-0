From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dlpack: 1.3 -> 1.4
Date: Wed, 04 Nov 2026 21:56:15 +0000
Message-ID: <583337.patch.fb4665e74e26@nixpkgs.nixlore.dev>
In-Reply-To: <583337@nixpkgs.nixlore.dev>
References: <583337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583337/commits/fb4665e74e26935f47dff9fe14ea429f67a088eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlpack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dl/dlpack/package.nix b/pkgs/by-name/dl/dlpack/package.nix
index 8f06b36e9b9f..708417a7769c 100644
--- a/pkgs/by-name/dl/dlpack/package.nix
+++ b/pkgs/by-name/dl/dlpack/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "dlpack";
-  version = "1.3";
+  version = "1.4";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dmlc";
     repo = "dlpack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kIHBgTYaHEmweRBFtRl1pXhOyQ5TEwU8dLUssTMEnpc=";
+    hash = "sha256-CCFSmJTuDduzZo7NgOvo7bqqzfyPm+sGY8TG8z2GE5c=";
   };
 
   postPatch =
