From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] qt6.qtremoteobjects: add optional dependencies
Date: Sun, 09 Aug 2026 12:12:34 +0000
Message-ID: <550761.patch.43c65832c9ac@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/43c65832c9ac71ba79e17622bfe704da55362ba9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
index f9c9e11aac24..c2604d9aa18c 100644
--- a/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtremoteobjects.nix
@@ -3,7 +3,9 @@
   stdenv,
   qtModule,
   qtbase,
+  qtconnectivity,
   qtdeclarative,
+  qtwebsockets,
   pkgsBuildBuild,
 }:
 
@@ -11,7 +13,9 @@ qtModule {
   pname = "qtremoteobjects";
   propagatedBuildInputs = [
     qtbase
+    qtconnectivity
     qtdeclarative
+    qtwebsockets
   ];
 
   cmakeFlags = [
