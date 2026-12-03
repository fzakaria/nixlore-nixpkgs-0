From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vencord: change to pnpm 12
Date: Thu, 03 Dec 2026 17:28:16 +0000
Message-ID: <597126.patch.468cd7d4c745@nixpkgs.nixlore.dev>
In-Reply-To: <597126@nixpkgs.nixlore.dev>
References: <597126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597126/commits/468cd7d4c745e8de1a43a826e4b1c747ef03ac43
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdc81bd370f9a27c692aa12d52f94bbea3264623)
---
 pkgs/by-name/ve/vencord/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index e8e8702928ca..896e36aebae8 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -6,7 +6,7 @@
   lib,
   nix-update,
   nodejs,
-  pnpm_11,
+  pnpm_12,
   fetchPnpmDeps,
   pnpmConfigHook,
   stdenv,
@@ -18,7 +18,7 @@
   buildWebExtension ? false,
 }:
 let
-  pnpm = pnpm_11;
+  pnpm = pnpm_12;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
       src
       ;
     inherit pnpm;
-    fetcherVersion = 4;
-    hash = "sha256-HS8uZNepvDefjrsG3buVLFCVv7sHvazcwdpcT3EQ/78=";
+    fetcherVersion = 5;
+    hash = "sha256-A+Lzd7LSCkC7Ia7uvxcXG1NsfjlXWIi8FqQ+DeCZafU=";
   };
 
   nativeBuildInputs = [
