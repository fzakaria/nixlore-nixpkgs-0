From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] maintainers: drop ngiger
Date: Tue, 25 Nov 2025 18:48:12 +0000
Message-ID: <465018.patch.dc9fd51af08f@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/dc9fd51af08fd4a2824b4d618f5f9726cad6c5ba
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023.
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/uh/uhk-agent/package.nix      | 1 -
 pkgs/by-name/uh/uhk-udev-rules/package.nix | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 717c7b974a1c..31b5dffb51b9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18537,12 +18537,6 @@
     github = "ngerstle";
     githubId = 1023752;
   };
-  ngiger = {
-    email = "niklaus.giger@member.fsf.org";
-    github = "ngiger";
-    githubId = 265800;
-    name = "Niklaus Giger";
-  };
   nh2 = {
     email = "mail@nh2.me";
     matrix = "@nh2:matrix.org";
diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index 9f60a186c07e..9299511a3be3 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -74,7 +74,6 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/UltimateHackingKeyboard/agent";
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [
-      ngiger
       nickcao
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/uh/uhk-udev-rules/package.nix b/pkgs/by-name/uh/uhk-udev-rules/package.nix
index a1cd47327542..e0654a69831e 100644
--- a/pkgs/by-name/uh/uhk-udev-rules/package.nix
+++ b/pkgs/by-name/uh/uhk-udev-rules/package.nix
@@ -26,6 +26,5 @@ stdenv.mkDerivation {
   meta = {
     description = "udev rules for UHK keyboards from https://ultimatehackingkeyboard.com";
     inherit (uhk-agent.meta) license;
-    maintainers = [ lib.maintainers.ngiger ];
   };
 }
