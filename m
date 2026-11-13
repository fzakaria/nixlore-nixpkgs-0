From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: 6.140.0-rc -> 6.140.0
Date: Fri, 13 Nov 2026 13:11:49 +0000
Message-ID: <587672.patch.b513612b1e0b@nixpkgs.nixlore.dev>
In-Reply-To: <587672@nixpkgs.nixlore.dev>
References: <587672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587672/commits/b513612b1e0b34dd88f67fd375639a1337e1394c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FINALLY. IT IS HERE.
---
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 386238f746c1..c7225706272f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -75,10 +75,10 @@
 qtModule {
   pname = "qtwebengine";
 
-  version = "6.140.0-rc";
+  version = "6.140.0";
   src = fetchzip {
-    url = "https://download.qt.io/development_releases/qtwebengine/6.140.0-rc/qtwebengine-everywhere-src-6.140.0-rc.tar.xz";
-    hash = "sha256-ij7oWNkbzf98FwKjhub3lyvDb32G4qFtUiYJvdlw01Y=";
+    url = "https://download.qt.io/official_releases/qtwebengine/6.140/6.140.0/src/qtwebengine-everywhere-src-6.140.0.tar.xz";
+    hash = "sha256-t8n34Ica4VIfe026Ubk4hvdJvIPMWrm6eKMITd6evJs=";
   };
 
   nativeBuildInputs = [
