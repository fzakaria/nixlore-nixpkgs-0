From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove mboes
Date: Sat, 13 Jun 2026 11:56:05 +0000
Message-ID: <531339.patch.234e6b37ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <531339@nixpkgs.nixlore.dev>
References: <531339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531339/commits/234e6b37ea4fa555183073fa60cbdc26b05994fa
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ------
 maintainers/team-list.nix           | 1 -
 pkgs/by-name/ke/keyfuzz/package.nix | 2 +-
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 98a3cbacd816..df1cd257fbda 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17497,12 +17497,6 @@
     githubId = 9051309;
     name = "Maximilian Bode";
   };
-  mboes = {
-    email = "mboes@tweag.net";
-    github = "mboes";
-    githubId = 51356;
-    name = "Mathieu Boespflug";
-  };
   mBornand = {
     email = "dev.mbornand@systemb.ch";
     github = "mBornand";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d48fc406b57a..8bb4735631d1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -68,7 +68,6 @@ with lib.maintainers;
 
   bazel = {
     members = [
-      mboes
       cbley
       olebedev
       groodt
diff --git a/pkgs/by-name/ke/keyfuzz/package.nix b/pkgs/by-name/ke/keyfuzz/package.nix
index 0f4c29bee4d4..d54d7a125d4b 100644
--- a/pkgs/by-name/ke/keyfuzz/package.nix
+++ b/pkgs/by-name/ke/keyfuzz/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
     homepage = "http://0pointer.de/lennart/projects/keyfuzz/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ mboes ];
+    maintainers = [ ];
   };
 
   src = fetchurl {
