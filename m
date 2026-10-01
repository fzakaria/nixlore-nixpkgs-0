From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams/gaming: init
Date: Thu, 01 Oct 2026 23:51:08 +0000
Message-ID: <569236.patch.49c193d94b2d@nixpkgs.nixlore.dev>
In-Reply-To: <569236@nixpkgs.nixlore.dev>
References: <569236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569236/commits/49c193d94b2d8292c7ce43afdb32f614f383b874
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c653bfa429c34cf1afecc36f08c7a8e1d537d71)
---
 maintainers/team-list.nix            | 4 ++++
 pkgs/by-name/fr/freedink/package.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6b3f023d8d3a..781afa57f317 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -289,6 +289,10 @@ with lib.maintainers;
     github = "freedesktop";
   };
 
+  gaming = {
+    github = "gaming";
+  };
+
   gcc = {
     members = [
       vcunat
diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
index 403987aa189c..dcaaffc535d3 100644
--- a/pkgs/by-name/fr/freedink/package.nix
+++ b/pkgs/by-name/fr/freedink/package.nix
@@ -122,5 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.all;
     mainProgram = "freedink";
+    teams = [ lib.teams.gaming ];
   };
 })
