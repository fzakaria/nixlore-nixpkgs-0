From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] emmet-language-server: switch to nodejs-slim
Date: Tue, 14 Jul 2026 17:08:20 +0000
Message-ID: <541878.patch.9e72436441fe@nixpkgs.nixlore.dev>
In-Reply-To: <541878@nixpkgs.nixlore.dev>
References: <541878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541878/commits/9e72436441fe352903ffb8808b927abfc4cef4fd
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa91e7ca72f9570a08b1217ce56f96ef966a9096)
---
 pkgs/by-name/em/emmet-language-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/em/emmet-language-server/package.nix b/pkgs/by-name/em/emmet-language-server/package.nix
index 57b57c82ee7b..cb4eb5393f93 100644
--- a/pkgs/by-name/em/emmet-language-server/package.nix
+++ b/pkgs/by-name/em/emmet-language-server/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  nodejs,
+  nodejs-slim,
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs
+    nodejs-slim
     pnpmConfigHook
     pnpmBuildHook
     pnpm
