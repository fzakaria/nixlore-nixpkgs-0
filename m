From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] immich-kiosk: update pnpm to 10
Date: Mon, 08 Jun 2026 14:31:04 +0000
Message-ID: <529548.patch.414d49b59dc2@nixpkgs.nixlore.dev>
In-Reply-To: <529548@nixpkgs.nixlore.dev>
References: <529548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529548/commits/414d49b59dc2222b48f1ad2aa86264410f694613
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-kiosk/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/im/immich-kiosk/package.nix b/pkgs/by-name/im/immich-kiosk/package.nix
index 4ef4132a37af..07f998454ceb 100644
--- a/pkgs/by-name/im/immich-kiosk/package.nix
+++ b/pkgs/by-name/im/immich-kiosk/package.nix
@@ -3,7 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nodejs,
-  pnpm_9,
+  pnpm_10,
   fetchPnpmDeps,
   pnpmConfigHook,
 }:
@@ -31,10 +31,10 @@ buildGoModule rec {
       version
       src
       ;
-    pnpm = pnpm_9;
+    pnpm = pnpm_10;
     sourceRoot = "${src.name}/frontend";
-    hash = "sha256-8iKug4zsX3u0vS68osKRW6iOP+A3OdjI3yxNPIJaQqM=";
-    fetcherVersion = 3;
+    fetcherVersion = 4;
+    hash = "sha256-51mjYuRNAnyxFAeO2+S+r54XuK5AfG4bpYs4WBkpvrk=";
   };
 
   # Frontend is in a subdirectory
@@ -43,7 +43,7 @@ buildGoModule rec {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
-    pnpm_9
+    pnpm_10
   ];
 
   # Generate templ templates during vendor hash calculation
