From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] appium-inspector: bump to electron_38
Date: Sat, 15 Nov 2025 19:35:40 +0000
Message-ID: <462020.patch.727f526a43a3@nixpkgs.nixlore.dev>
In-Reply-To: <462020@nixpkgs.nixlore.dev>
References: <462020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462020/commits/727f526a43a3a2524f1f9cea2d6cc2105e6cfdf3
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ac30023ea1926d93d7fa3969c8b55dec44fbdfe)
---
 pkgs/by-name/ap/appium-inspector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index e3353ebd71b8..473216d965f1 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_36,
+  electron_38,
   fetchFromGitHub,
   makeDesktopItem,
   makeWrapper,
@@ -10,7 +10,7 @@
 }:
 
 let
-  electron = electron_36;
+  electron = electron_38;
   version = "2025.8.2";
 in
 
