From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maintainers: drop berdario
Date: Thu, 06 Nov 2025 10:09:36 +0000
Message-ID: <459104.patch.faddd8caf0f8@nixpkgs.nixlore.dev>
In-Reply-To: <459104@nixpkgs.nixlore.dev>
References: <459104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459104/commits/faddd8caf0f8e6a870688cacd6f064a1e95f04db
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2021.
---
 maintainers/maintainer-list.nix    | 6 ------
 pkgs/by-name/pe/pew/package.nix    | 1 -
 pkgs/by-name/pi/pipenv/package.nix | 1 -
 pkgs/by-name/re/redis/package.nix  | 1 -
 4 files changed, 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 65ee2b78f81f..1bee93dbf9d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3218,12 +3218,6 @@
     githubId = 10439709;
     name = "Bert Moens";
   };
-  berdario = {
-    email = "berdario@gmail.com";
-    github = "berdario";
-    githubId = 752835;
-    name = "Dario Bertini";
-  };
   bergey = {
     email = "bergey@teallabs.org";
     github = "bergey";
diff --git a/pkgs/by-name/pe/pew/package.nix b/pkgs/by-name/pe/pew/package.nix
index a1fb12191648..4935c4d230bd 100644
--- a/pkgs/by-name/pe/pew/package.nix
+++ b/pkgs/by-name/pe/pew/package.nix
@@ -37,6 +37,5 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "pew";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ berdario ];
   };
 }
diff --git a/pkgs/by-name/pi/pipenv/package.nix b/pkgs/by-name/pi/pipenv/package.nix
index d0a3d14a90bd..5f93b3d9f897 100644
--- a/pkgs/by-name/pi/pipenv/package.nix
+++ b/pkgs/by-name/pi/pipenv/package.nix
@@ -111,7 +111,6 @@ buildPythonApplication rec {
     description = "Python Development Workflow for Humans";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ berdario ];
     mainProgram = "pipenv";
   };
 }
diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 48eccfc821eb..4d0e9013e7fe 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -131,7 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     changelog = "https://github.com/redis/redis/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [
-      berdario
       globin
     ];
     mainProgram = "redis-cli";
