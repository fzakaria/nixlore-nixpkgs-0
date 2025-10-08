From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paraview: 6.0.0 -> 6.0.1
Date: Wed, 08 Oct 2025 19:02:54 +0000
Message-ID: <450029.patch.c8996fc1e6ef@nixpkgs.nixlore.dev>
In-Reply-To: <450029@nixpkgs.nixlore.dev>
References: <450029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450029/commits/c8996fc1e6ef04c4049136c0363a8a4243f37c32
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.kitware.com/paraview/paraview/-/compare/v6.0.0...v6.0.1
ChangeLog: https://www.kitware.com/paraview-6-0-1-release-notes
---
 pkgs/by-name/pa/paraview/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paraview/package.nix b/pkgs/by-name/pa/paraview/package.nix
index 1c45ad96b1a3..d63ab290d7b5 100644
--- a/pkgs/by-name/pa/paraview/package.nix
+++ b/pkgs/by-name/pa/paraview/package.nix
@@ -12,7 +12,7 @@
 let
   paraviewFilesUrl = "https://www.paraview.org/files";
   doc = fetchurl {
-    url = "${paraviewFilesUrl}/v6.0/ParaViewGettingStarted-6.0.0.pdf";
+    url = "${paraviewFilesUrl}/v6.0/ParaViewGettingStarted-6.0.1.pdf";
     name = "GettingStarted.pdf";
     hash = "sha256-2ghvb0UXa0Z/YGWzCchB1NKowRdlC/ZQCI3y0tZUdbo=";
   };
@@ -24,11 +24,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "paraview";
-  version = "6.0.0";
+  version = "6.0.1";
 
   src = fetchurl {
     url = "${paraviewFilesUrl}/v${lib.versions.majorMinor finalAttrs.version}/ParaView-v${finalAttrs.version}.tar.xz";
-    hash = "sha256-DuB65jd+Xpd2auv4WOuXWGaKUt8EHzGefJdQN6Y78Yk=";
+    hash = "sha256-XlasevXpJbPP0/q4JHCTPLq8fo/ah+FK9k+ZXWBk6wY=";
   };
 
   # When building paraview with external vtk, we can not infer resource_dir
