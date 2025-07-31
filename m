From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] qt6.qtwebengine: drop unused git dependency
Date: Thu, 31 Jul 2025 00:43:55 +0000
Message-ID: <429719.patch.ce3414c7a60b@nixpkgs.nixlore.dev>
In-Reply-To: <429719@nixpkgs.nixlore.dev>
References: <429719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429719/commits/ce3414c7a60b474db0e6cb3eba8773e89337814e
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More git reverse closure reduction.
---
 pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 4d484a5e7692..5b4b4d8185ef 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -9,7 +9,6 @@
   coreutils,
   fetchpatch2,
   flex,
-  git,
   gperf,
   ninja,
   pkg-config,
@@ -75,7 +74,6 @@ qtModule {
       bison
       coreutils
       flex
-      git
       gperf
       ninja
       pkg-config
