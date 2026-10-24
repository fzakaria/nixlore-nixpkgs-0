From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove theoparis
Date: Sat, 24 Oct 2026 15:00:27 +0000
Message-ID: <578346.patch.c138c2a71203@nixpkgs.nixlore.dev>
In-Reply-To: <578346@nixpkgs.nixlore.dev>
References: <578346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578346/commits/c138c2a7120333aad06289a9b71911796c65d12e
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

theoparis has left the NixOS org on GitHub a few months ago and thus
can't be requested for review on packages he maintains anymore.
---
 maintainers/maintainer-list.nix       | 6 ------
 pkgs/by-name/aw/aws-lc/package.nix    | 1 -
 pkgs/by-name/bo/boringssl/package.nix | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e86bbd41c992..41cd8c4ee538 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29490,12 +29490,6 @@
     github = "TheOnlyMrCat";
     githubId = 23222857;
   };
-  theoparis = {
-    email = "theo@tinted.dev";
-    github = "theoparis";
-    githubId = 11761863;
-    name = "Theo Paris";
-  };
   therealansh = {
     email = "tyagiansh23@gmail.com";
     github = "therealansh";
diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 5af6b593c15e..2c6e22c4c1b5 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     mainProgram = "bssl";
     maintainers = with lib.maintainers; [
-      theoparis
       whispersofthedawn
     ];
     pkgConfigModules = [
diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 60991e04bfaa..cc8fc10938dc 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://boringssl.googlesource.com";
     maintainers = with lib.maintainers; [
       thoughtpolice
-      theoparis
       niklaskorz
     ];
     license = with lib.licenses; [
