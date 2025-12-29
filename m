From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ausaxs: 1.1.2 -> 1.1.7
Date: Mon, 29 Dec 2025 06:16:15 +0000
Message-ID: <474977.patch.826ae9b2af28@nixpkgs.nixlore.dev>
In-Reply-To: <474977@nixpkgs.nixlore.dev>
References: <474977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474977/commits/826ae9b2af280c5b3aa3f95a3ccf671e821eb6ce
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AUSAXS/AUSAXS/compare/v1.1.2...v1.1.7
---
 pkgs/by-name/au/ausaxs/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/ausaxs/package.nix b/pkgs/by-name/au/ausaxs/package.nix
index f3a9fe107bce..6b6cd5e0ec75 100644
--- a/pkgs/by-name/au/ausaxs/package.nix
+++ b/pkgs/by-name/au/ausaxs/package.nix
@@ -80,13 +80,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausaxs";
-  version = "1.1.2";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "AUSAXS";
     repo = "AUSAXS";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-83ZgplSZmY/2DZXG1t+/4+gzlv/YusRFeDRqNuie0JA=";
+    hash = "sha256-/d6EXDn60ap7dluJZtVP5vGiJTn4ggF7XYZ6ONGipDs=";
   };
 
   patches = [ ./cmake-no-fetchcontent.patch ];
@@ -134,7 +134,6 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     cp --recursive lib/* $out/lib/
     cp --recursive bin $out/bin
-    rm $out/bin/scripts
     cp --recursive ../scripts $out/bin/scripts
   '';
 
