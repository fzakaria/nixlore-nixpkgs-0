From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove ma27 from a few packages
Date: Sat, 24 Jan 2026 11:31:40 +0000
Message-ID: <483339.patch.87eb10ceb160@nixpkgs.nixlore.dev>
In-Reply-To: <483339@nixpkgs.nixlore.dev>
References: <483339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483339/commits/87eb10ceb160181e3a7a8e9b5fc1bb0bc1a09fc2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bunch of stuff accumulated again that I stopped using. Removing myself
as maintainer since it doesn't make sense to keep that status.
---
 nixos/tests/grocy.nix                               | 1 -
 pkgs/by-name/em/empty-epsilon/package.nix           | 1 -
 pkgs/development/python-modules/mautrix/default.nix | 1 -
 pkgs/os-specific/linux/wpa_supplicant/default.nix   | 1 -
 pkgs/servers/mautrix-telegram/default.nix           | 1 -
 pkgs/tools/security/pass/default.nix                | 1 -
 6 files changed, 6 deletions(-)

diff --git a/nixos/tests/grocy.nix b/nixos/tests/grocy.nix
index f31c9d6a7c7c..1df958fb9f44 100644
--- a/nixos/tests/grocy.nix
+++ b/nixos/tests/grocy.nix
@@ -4,7 +4,6 @@
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       diogotcorreia
-      ma27
     ];
   };
 
diff --git a/pkgs/by-name/em/empty-epsilon/package.nix b/pkgs/by-name/em/empty-epsilon/package.nix
index ab4902cf1d3d..5fa0663d91e3 100644
--- a/pkgs/by-name/em/empty-epsilon/package.nix
+++ b/pkgs/by-name/em/empty-epsilon/package.nix
@@ -106,7 +106,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       fpletz
-      ma27
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
index 4ffd4be78993..7763f318c4c3 100644
--- a/pkgs/development/python-modules/mautrix/default.nix
+++ b/pkgs/development/python-modules/mautrix/default.nix
@@ -79,7 +79,6 @@ buildPythonPackage rec {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       nyanloutre
-      ma27
       sumnerevans
       nickcao
     ];
diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
index 91377303c229..a5805a6404dc 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ b/pkgs/os-specific/linux/wpa_supplicant/default.nix
@@ -177,7 +177,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       marcweber
-      ma27
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 3d641de72490..4528136f0fc0 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -86,7 +86,6 @@ python.pkgs.buildPythonPackage rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       nyanloutre
-      ma27
       nickcao
     ];
     mainProgram = "mautrix-telegram";
diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 4d098e50050f..f38a0445daf9 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -198,7 +198,6 @@ stdenv.mkDerivation rec {
       fpletz
       tadfisher
       globin
-      ma27
       ryan4yin
     ];
     platforms = lib.platforms.unix;
