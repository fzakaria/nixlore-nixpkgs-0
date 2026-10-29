From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-whiteboard-server: 2.1.0 -> 2.1.2
Date: Thu, 29 Oct 2026 14:56:21 +0000
Message-ID: <580548.patch.eb78b856e6e3@nixpkgs.nixlore.dev>
In-Reply-To: <580548@nixpkgs.nixlore.dev>
References: <580548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580548/commits/eb78b856e6e314402f253383d492f96a175dff0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
index 0a0af58b3822..72b6844f8aab 100644
--- a/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
+++ b/pkgs/by-name/ne/nextcloud-whiteboard-server/package.nix
@@ -10,7 +10,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "nextcloud-whiteboard-server";
-  version = "2.1.0";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "nextcloud";
@@ -20,10 +20,10 @@ buildNpmPackage (finalAttrs: {
       # Requested upstream: https://github.com/nextcloud/whiteboard/pull/1421
       ${lib.getExe npm-lockfile-fix} $out/package-lock.json
     '';
-    hash = "sha256-MlJHLiql2gGmUjNNPehkRTW4iQqTW5DL43+t1Wis6ys=";
+    hash = "sha256-bik/Ek/F8n+6E0IxTOO0e7q0rx6TRLKV9NAyGRB0q38=";
   };
 
-  npmDepsHash = "sha256-4zallneSkRAiJqyWhkkzHkQ55wi4Uf5RdHS8tc1KbLc=";
+  npmDepsHash = "sha256-OK19edJMOLmnq4ZN+r5oyCJhi6TXfYMNuPj2tNOYu4s=";
 
   npmFlags = [ "--legacy-peer-deps" ];
 
