From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/12]_nexusmods-app.gameHashes:_ved4b249e2c35952c_?= =?utf-8?q?=E2=86=92_v1a75cea1c1f2efc6?=
Date: Tue, 30 Sep 2025 15:20:11 +0000
Message-ID: <447498.patch.c69492dcb26e@nixpkgs.nixlore.dev>
In-Reply-To: <447498@nixpkgs.nixlore.dev>
References: <447498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447498/commits/c69492dcb26ea04c8c106d4d3c942b716ee2fbc1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ef04dbd2d3a39cb89471e2d8a69efeefe372698a)
---
 pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
index 6d1cf342d0c1..eee12f0aff09 100644
--- a/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
+++ b/pkgs/by-name/ne/nexusmods-app/game-hashes/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 let
-  release = "ved4b249e2c35952c";
+  release = "v1a75cea1c1f2efc6";
   owner = "Nexus-Mods";
   repo = "game-hashes";
   repoURL = "https://github.com/${owner}/${repo}";
@@ -8,7 +8,7 @@ let
   # Define a binding so that `update-source-version` can find it
   src = fetchurl {
     url = "${repoURL}/releases/download/${release}/game_hashes_db.zip";
-    hash = "sha256-9xJ8yfLRkIV0o++NHK2igd2l83/tsgWc5cuwZO2zseY=";
+    hash = "sha256-LvVOp4vbLwae0CM0CukFoXeNRn0FKXjIhHgbxYwnGnI=";
     passthru = {
       inherit
         src # Also for `update-source-version` support
