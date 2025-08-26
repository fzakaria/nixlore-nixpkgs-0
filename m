From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopeed,localsend: use flutter327
Date: Tue, 26 Aug 2025 05:02:48 +0000
Message-ID: <437013.patch.e4246b85ecc6@nixpkgs.nixlore.dev>
In-Reply-To: <437013@nixpkgs.nixlore.dev>
References: <437013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437013/commits/e4246b85ecc6fcd82f4be4fc249b1522d403a33b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopeed/package.nix    | 4 ++--
 pkgs/by-name/lo/localsend/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gopeed/package.nix b/pkgs/by-name/go/gopeed/package.nix
index febaff39719f..594a849b14eb 100644
--- a/pkgs/by-name/go/gopeed/package.nix
+++ b/pkgs/by-name/go/gopeed/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  flutter324,
+  flutter327,
   autoPatchelfHook,
   buildGoModule,
   libayatana-appindicator,
@@ -44,7 +44,7 @@ let
     meta = metaCommon;
   };
 in
-flutter324.buildFlutterApplication {
+flutter327.buildFlutterApplication {
   inherit version src;
   pname = "gopeed";
 
diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index dd13d61ac6b9..f07e589d9f37 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
-  flutter324,
+  flutter327,
   makeDesktopItem,
   copyDesktopItems,
   nixosTests,
@@ -16,7 +16,7 @@ let
   pname = "localsend";
   version = "1.17.0";
 
-  linux = flutter324.buildFlutterApplication rec {
+  linux = flutter327.buildFlutterApplication rec {
     inherit pname version;
 
     src = fetchFromGitHub {
