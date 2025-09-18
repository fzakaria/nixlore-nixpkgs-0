From: "bemeritus" <bemerituss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e-imzo-manager: updated repository name
Date: Thu, 18 Sep 2025 12:05:18 +0000
Message-ID: <444010.patch.41e8b1fb6c49@nixpkgs.nixlore.dev>
In-Reply-To: <444010@nixpkgs.nixlore.dev>
References: <444010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444010/commits/41e8b1fb6c49b3974f526d7fe82d3dd407137ab1
X-GitHub-Login: bemeritus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
index 12468eda42dc..98b565dabda9 100644
--- a/pkgs/by-name/e-/e-imzo-manager/package.nix
+++ b/pkgs/by-name/e-/e-imzo-manager/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitHub {
     owner = "xinux-org";
-    repo = "e-imzo";
+    repo = "e-imzo-manager";
     tag = finalAttrs.version;
     hash = "sha256-JXALTSgxIULDHdw90RjxlNQiLT+GKrzpkqPlMY0h+8c=";
   };
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    homepage = "https://github.com/xinux-org/e-imzo";
+    homepage = "https://github.com/xinux-org/e-imzo-manager";
     mainProgram = "E-IMZO-Manager";
     description = "GTK application for managing E-IMZO keys";
     license = with lib.licenses; [ agpl3Plus ];
