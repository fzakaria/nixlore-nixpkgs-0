From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove mboes
Date: Sun, 21 Jun 2026 14:12:38 +0000
Message-ID: <533928.patch.221e403c14da@nixpkgs.nixlore.dev>
In-Reply-To: <533928@nixpkgs.nixlore.dev>
References: <533928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533928/commits/221e403c14dae90c803e4a8461b12edacf370638
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 234e6b37ea4fa555183073fa60cbdc26b05994fa)
---
 maintainers/maintainer-list.nix     | 6 ------
 maintainers/team-list.nix           | 1 -
 pkgs/by-name/ke/keyfuzz/package.nix | 2 +-
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ff085e25165..5191d9ae4a90 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17442,12 +17442,6 @@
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
index e20e007c8511..9f802275e117 100644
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
