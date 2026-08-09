From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] qt6.qtquick3d: add optional dependency
Date: Sun, 09 Aug 2026 12:12:28 +0000
Message-ID: <550761.patch.86c155151851@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/86c155151851265213200fb67be61667acf769ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtquick3d.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
index 1f98f3ffd349..ded89168aa41 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3d.nix
@@ -4,6 +4,7 @@
   lib,
   qtbase,
   qtdeclarative,
+  qtquicktimeline,
   openssl,
   pkgsBuildBuild,
 }:
@@ -13,6 +14,7 @@ qtModule {
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
+    qtquicktimeline
   ];
   buildInputs = [ openssl ];
 
