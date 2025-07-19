From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt5.qtwebengine: drop unused git dependency
Date: Sat, 19 Jul 2025 13:33:26 +0000
Message-ID: <426668.patch.8b47e3268a22@nixpkgs.nixlore.dev>
In-Reply-To: <426668@nixpkgs.nixlore.dev>
References: <426668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426668/commits/8b47e3268a220bbc12583337d4de7f57fe5ae450
X-GitHub-Login: K900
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
