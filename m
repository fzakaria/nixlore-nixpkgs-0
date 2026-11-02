From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corteza: use node 26
Date: Mon, 02 Nov 2026 08:22:28 +0000
Message-ID: <582134.patch.36fd75e83fd8@nixpkgs.nixlore.dev>
In-Reply-To: <582134@nixpkgs.nixlore.dev>
References: <582134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582134/commits/36fd75e83fd8b40b36c53482c39908ee78c37e80
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corteza/buildYarnDistOnly.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corteza/buildYarnDistOnly.nix b/pkgs/by-name/co/corteza/buildYarnDistOnly.nix
index 5a7820afbaf5..2d5c0aedf63e 100644
--- a/pkgs/by-name/co/corteza/buildYarnDistOnly.nix
+++ b/pkgs/by-name/co/corteza/buildYarnDistOnly.nix
@@ -10,7 +10,7 @@
 
   fetchYarnDeps,
   lib,
-  nodejs_22,
+  nodejs_26,
   stdenvNoCC,
   yarnBuildHook,
   yarnConfigHook,
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    nodejs_22
+    nodejs_26
     yarnBuildHook
     yarnConfigHook
   ];
