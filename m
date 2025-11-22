From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop andrewchambers
Date: Sat, 22 Nov 2025 18:40:43 +0000
Message-ID: <464065.patch.5b5c611d9d42@nixpkgs.nixlore.dev>
In-Reply-To: <464065@nixpkgs.nixlore.dev>
References: <464065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464065/commits/5b5c611d9d42d41336ec4cdf02094923384ae089
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 6 ------
 pkgs/by-name/bu/bupstash/package.nix            | 2 +-
 pkgs/by-name/re/redo-apenwarr/package.nix       | 1 -
 pkgs/development/interpreters/janet/default.nix | 1 -
 4 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 50d9d827d21c..4ad9d852e3ab 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1646,12 +1646,6 @@
     githubId = 9131943;
     name = "Andrew Bastin";
   };
-  andrewchambers = {
-    email = "ac@acha.ninja";
-    github = "andrewchambers";
-    githubId = 962885;
-    name = "Andrew Chambers";
-  };
   andrewfield = {
     email = "andrew_field@hotmail.co.uk";
     github = "andrew-field";
diff --git a/pkgs/by-name/bu/bupstash/package.nix b/pkgs/by-name/bu/bupstash/package.nix
index b8c204237b3c..7b62844dbfe9 100644
--- a/pkgs/by-name/bu/bupstash/package.nix
+++ b/pkgs/by-name/bu/bupstash/package.nix
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://bupstash.io";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ andrewchambers ];
+    maintainers = [ ];
     mainProgram = "bupstash";
   };
 }
diff --git a/pkgs/by-name/re/redo-apenwarr/package.nix b/pkgs/by-name/re/redo-apenwarr/package.nix
index cffdff90ba64..ac8ff3f8c097 100644
--- a/pkgs/by-name/re/redo-apenwarr/package.nix
+++ b/pkgs/by-name/re/redo-apenwarr/package.nix
@@ -83,7 +83,6 @@ stdenv.mkDerivation rec {
     description = "Smaller, easier, more powerful, and more reliable than make. An implementation of djb's redo";
     homepage = "https://github.com/apenwarr/redo";
     maintainers = with maintainers; [
-      andrewchambers
       ck3d
     ];
     license = licenses.asl20;
diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index c20a3617751f..1fbd68a17c87 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://janet-lang.org/";
     license = licenses.mit;
     maintainers = with maintainers; [
-      andrewchambers
       peterhoeg
     ];
     platforms = platforms.all;
