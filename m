From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/gaming: init
Date: Mon, 21 Sep 2026 07:34:22 +0000
Message-ID: <565441.patch.8c653bfa429c@nixpkgs.nixlore.dev>
In-Reply-To: <565441@nixpkgs.nixlore.dev>
References: <565441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565441/commits/8c653bfa429c34cf1afecc36f08c7a8e1d537d71
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix            | 4 ++++
 pkgs/by-name/fr/freedink/package.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 68a3af855eb1..47b3b8f6ae60 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -291,6 +291,10 @@ with lib.maintainers;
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
