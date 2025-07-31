From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] qt5.qtwebengine: drop unused git dependency
Date: Thu, 31 Jul 2025 00:43:57 +0000
Message-ID: <429719.patch.8b47e3268a22@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/8b47e3268a220bbc12583337d4de7f57fe5ae450
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 6fb7d833470b..2f37cfd89e83 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -9,7 +9,6 @@
 
   bison,
   flex,
-  git,
   gperf,
   ninja,
   pkg-config,
@@ -96,7 +95,6 @@ qtModule (
       [
         bison
         flex
-        git
         gperf
         ninja
         pkg-config
