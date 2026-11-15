From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/35] lxqt.libdbusmenu-lxqt: 0.4.0 -> 0.5.0
Date: Sun, 15 Nov 2026 19:55:45 +0000
Message-ID: <588718.patch.73cef8bc7fd7@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/73cef8bc7fd72a29dab225a4168ecccbec028e16
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/libdbusmenu-lxqt/compare/0.4.0...0.5.0
---
 pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix b/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
index 8d016f8ba767..e569a923ef9f 100644
--- a/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
+++ b/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
@@ -4,23 +4,25 @@
   fetchFromGitHub,
   cmake,
   qtbase,
+  lxqt-build-tools,
   wrapQtAppsHook,
   gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libdbusmenu-lxqt";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "libdbusmenu-lxqt";
     rev = version;
-    hash = "sha256-5X73kRUtOYeqBEIw2ctUnwXnWKPHDaoT489yT5nugZw=";
+    hash = "sha256-2e/mARad8VeRPr8juJNtETDyOB9ftHAh0oX4rv0Bf5o=";
   };
 
   nativeBuildInputs = [
     cmake
+    lxqt-build-tools
     wrapQtAppsHook
   ];
 
