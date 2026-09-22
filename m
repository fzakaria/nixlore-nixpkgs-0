From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron-mail: 5.3.8 -> 5.3.9
Date: Tue, 22 Sep 2026 17:45:36 +0000
Message-ID: <565949.patch.ba0e31e174bf@nixpkgs.nixlore.dev>
In-Reply-To: <565949@nixpkgs.nixlore.dev>
References: <565949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565949/commits/ba0e31e174bf7c078c84e18a4fc7a88e34af2ede
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80053abd47c71b574d33f7bbfebf73a0dc864d75)
---
 pkgs/by-name/el/electron-mail/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index 335241bfcf75..f58ea2f3c6ba 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -5,21 +5,21 @@
   nix-update-script,
   stdenvNoCC,
   makeWrapper,
-  undmg,
+  _7zz,
 }:
 
 let
   pname = "electron-mail";
-  version = "5.3.8";
+  version = "5.3.9";
 
   sources = {
     x86_64-linux = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-linux-x86_64.AppImage";
-      hash = "sha256-twqB1D3zLlZJuxQWD4dGF70w57yYv6i3abGBidERsss=";
+      hash = "sha256-hZxcodnfQ4iyLaXE04QgIjOJs+3NJ7Ukckk71DqnRy0=";
     };
     aarch64-darwin = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-mac-arm64.dmg";
-      hash = "sha256-V32Wi0oCU9dLfzqxg3OdseiILX7wPiBGNz7KuG0vlZY=";
+      hash = "sha256-2CRUEif7UMsZgDWw3HiUEip68wXd0AUPPHdo712ZnYc=";
     };
     x86_64-darwin = fetchurl {
       url = "https://github.com/vladimiry/ElectronMail/releases/download/v${version}/electron-mail-${version}-mac-x64.dmg";
@@ -83,7 +83,7 @@ let
 
     sourceRoot = ".";
     nativeBuildInputs = [
-      undmg
+      _7zz
       makeWrapper
     ];
 
