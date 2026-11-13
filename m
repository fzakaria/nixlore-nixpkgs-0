From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kazumi, nordvpn: pin flutter to flutter347
Date: Fri, 13 Nov 2026 00:28:27 +0000
Message-ID: <587442.patch.e2e3f058c373@nixpkgs.nixlore.dev>
In-Reply-To: <587442@nixpkgs.nixlore.dev>
References: <587442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587442/commits/e2e3f058c373703ce1375f81ffb87fe86acd48f7
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/package.nix | 4 ++--
 pkgs/by-name/no/nordvpn/gui.nix    | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 2f876aab76b0..5a7cd24ac35c 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  flutter,
+  flutter347,
   fetchurl,
   fetchFromGitHub,
   autoPatchelfHook,
@@ -46,7 +46,7 @@ let
   };
 in
 
-flutter.buildFlutterApplication {
+flutter347.buildFlutterApplication {
   pname = "kazumi";
   inherit version src;
 
diff --git a/pkgs/by-name/no/nordvpn/gui.nix b/pkgs/by-name/no/nordvpn/gui.nix
index 52f5bd9fae0f..abb01e2b3d22 100644
--- a/pkgs/by-name/no/nordvpn/gui.nix
+++ b/pkgs/by-name/no/nordvpn/gui.nix
@@ -5,14 +5,14 @@
   version,
 
   copyDesktopItems,
-  flutter,
+  flutter347,
   lib,
   makeDesktopItem,
   libx11,
   runCommand,
   yq-go,
 }:
-flutter.buildFlutterApplication {
+flutter347.buildFlutterApplication {
   pname = "nordvpn-gui";
   inherit src version;
 
