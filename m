From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmqtt: 1.0.3 -> 1.0.4
Date: Sun, 18 Jan 2026 19:16:33 +0000
Message-ID: <481395.patch.51949b092c43@nixpkgs.nixlore.dev>
In-Reply-To: <481395@nixpkgs.nixlore.dev>
References: <481395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481395/commits/51949b092c4339814586da3787c54223370ae680
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emqx/qmqtt/releases/tag/v1.0.4
---
 pkgs/by-name/qm/qmqtt/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qm/qmqtt/package.nix b/pkgs/by-name/qm/qmqtt/package.nix
index f9e2c138e6a5..6be416d7470e 100644
--- a/pkgs/by-name/qm/qmqtt/package.nix
+++ b/pkgs/by-name/qm/qmqtt/package.nix
@@ -3,18 +3,18 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  qt5,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
   pname = "qmqtt";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "emqx";
     repo = "qmqtt";
     rev = "v${version}";
-    hash = "sha256-JLGwEF5e/IKzPzCQBzB710REGWbc/MW+r5AHmyYUkUI=";
+    hash = "sha256-cIzBnJdMFY25cWf1rBoRQx1G0/5S32igF8vcte+nyHI=";
   };
 
   outputs = [
@@ -24,11 +24,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   buildInputs = [
-    qt5.qtbase
+    qt6.qtbase
   ];
 
   meta = {
