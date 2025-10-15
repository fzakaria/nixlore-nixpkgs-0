From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop savannidgerinel
Date: Wed, 15 Oct 2025 10:20:57 +0000
Message-ID: <452207.patch.a3e3285ba8bd@nixpkgs.nixlore.dev>
In-Reply-To: <452207@nixpkgs.nixlore.dev>
References: <452207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452207/commits/a3e3285ba8bd6cb9f2b1faa2b3e10cdc12410b9c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/_1/_1password-gui/package.nix | 1 -
 pkgs/by-name/cg/cgoban/package.nix         | 2 +-
 pkgs/by-name/ze/zenstates/package.nix      | 2 +-
 4 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f15582a8b47c..5ef9f29d09ed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23039,12 +23039,6 @@
     githubId = 73446695;
     name = "Savinien Petitjean";
   };
-  savannidgerinel = {
-    email = "savanni@luminescent-dreams.com";
-    github = "savannidgerinel";
-    githubId = 8534888;
-    name = "Savanni D'Gerinel";
-  };
   savedra1 = {
     email = "michaelsavedra@gmail.com";
     github = "savedra1";
diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
index b1f68bf68035..f942a934d246 100644
--- a/pkgs/by-name/_1/_1password-gui/package.nix
+++ b/pkgs/by-name/_1/_1password-gui/package.nix
@@ -33,7 +33,6 @@ let
     maintainers = with lib.maintainers; [
       khaneliman
       timstott
-      savannidgerinel
       sebtm
       bdd
     ];
diff --git a/pkgs/by-name/cg/cgoban/package.nix b/pkgs/by-name/cg/cgoban/package.nix
index be71bec127e6..cddcbf93d391 100644
--- a/pkgs/by-name/cg/cgoban/package.nix
+++ b/pkgs/by-name/cg/cgoban/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     homepage = "https://www.gokgs.com/";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.free;
-    maintainers = with maintainers; [ savannidgerinel ];
+    maintainers = [ ];
     platforms = temurin-jre-bin-17.meta.platforms;
   };
 }
diff --git a/pkgs/by-name/ze/zenstates/package.nix b/pkgs/by-name/ze/zenstates/package.nix
index ea07fc018122..58e63ce31b87 100644
--- a/pkgs/by-name/ze/zenstates/package.nix
+++ b/pkgs/by-name/ze/zenstates/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation {
     mainProgram = "zenstates";
     homepage = "https://github.com/r4m0n/ZenStates-Linux";
     license = licenses.mit;
-    maintainers = with maintainers; [ savannidgerinel ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
