From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vermouth: move kdePackages.extra-cmake-modules from buildInputs into nativeBuildInputs
Date: Mon, 02 Nov 2026 16:07:43 +0000
Message-ID: <582296.patch.c89d5c95d219@nixpkgs.nixlore.dev>
In-Reply-To: <582296@nixpkgs.nixlore.dev>
References: <582296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582296/commits/c89d5c95d219865d5835174ec40d9b5715fdbe83
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vermouth/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vermouth/package.nix b/pkgs/by-name/ve/vermouth/package.nix
index 3d3cf765b351..aa58ae27b7d3 100644
--- a/pkgs/by-name/ve/vermouth/package.nix
+++ b/pkgs/by-name/ve/vermouth/package.nix
@@ -29,13 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     qt6.qtbase
     qt6.wrapQtAppsHook
+    kdePackages.extra-cmake-modules
   ];
 
   buildInputs = [
     qt6.qtbase
     qt6.qtdeclarative
 
-    kdePackages.extra-cmake-modules
     kdePackages.kcoreaddons
     kdePackages.ki18n
     kdePackages.kirigami
